import 'dart:async';

import '../hoosat/hoosat.dart';
import '../settings_advanced/compound_runner.dart' show CompoundPacer;
import '../utxos/utxos_providers.dart'
    show kMinUtxoMaturityDaaScore, kDefaultDaaPerSecond;
import '../util/friendly_error.dart';
import 'upgrade_plan.dart';

/// Everything the upgrade needs from the outside world. The real wallet and a
/// test's pretend node both implement this, so the rules can be tested without
/// waiting minutes.
abstract class QuantumUpgradeEnv {
  /// Every coin the wallet really has (just-spent coins already removed).
  List<Utxo> allCoins();

  /// The coins old enough to spend right now.
  List<Utxo> spendableCoins();

  BigInt score();
  double daaPerSecond();
  bool get walletLocked;

  /// Is [address] one of this wallet's quantum-safe pool addresses?
  bool isOwnQuantumAddress(String address);

  /// Builds, signs and submits ONE transaction moving [chunk] (classic coins)
  /// to [destination]. Throws on failure.
  Future<void> sendChunk(String destination, List<Utxo> chunk);

  /// Asks the node for the current coin list.
  Future<void> refreshCoins();

  /// False while the wallet's coin list still shows coins this job has spent.
  bool coinListIsFresh();

  DateTime now();
  Future<void> pause(Duration d);
}

enum UpgradePhase { moving, waiting, done, paused, stopped, failed }

class UpgradeProgress {
  final UpgradePhase phase;
  final int round;
  final int coinsAtStart;
  final int coinsLeft;
  final int sent;
  final int total;
  final int waitSeconds;
  final String message;

  const UpgradeProgress({
    required this.phase,
    required this.round,
    required this.coinsAtStart,
    required this.coinsLeft,
    required this.sent,
    required this.total,
    this.waitSeconds = 0,
    required this.message,
  });

  bool get finished =>
      phase == UpgradePhase.done ||
      phase == UpgradePhase.paused ||
      phase == UpgradePhase.stopped ||
      phase == UpgradePhase.failed;

  /// 0..1: how many of the chosen coins have been moved.
  double get fraction => coinsAtStart <= 0
      ? 1
      : ((coinsAtStart - coinsLeft) / coinsAtStart).clamp(0.0, 1.0);
}

enum _Outcome { ok, locked, tooNew, unknown, failed, stopped }

/// Moves the chosen classic coins to the wallet's quantum-safe address in as
/// many rounds as it takes: paced under the node's limit, waiting for each
/// round's coins to be old enough, retrying a dropped connection, pausing (not
/// crashing) if the wallet locks. Pressing the button again simply carries on:
/// it always works from the live coin list, and the set of coins to move was
/// fixed when it started.
class QuantumUpgradeRunner {
  final QuantumUpgradeEnv env;

  /// The chosen coins (by coin key), each with the wallet's own quantum-safe
  /// address it moves to. Fixed when the upgrade starts.
  final Map<String, String> destinations;
  Set<String> get targetKeys => destinations.keys.toSet();
  final CompoundPacer pacer;
  final Duration rateLimitWait;
  final Duration settleWait;
  final Duration maturityMargin;
  final int maxRounds;

  /// Coins per transaction (the real wallet uses [kUpgradeChunk]).
  final int chunkSize;

  QuantumUpgradeRunner(
    this.env, {
    required this.destinations,
    CompoundPacer? pacer,
    this.rateLimitWait = const Duration(seconds: 30),
    this.settleWait = const Duration(seconds: 12),
    this.maturityMargin = const Duration(seconds: 8),
    this.maxRounds = 60,
    this.chunkSize = kUpgradeChunk,
  }) : pacer = pacer ?? CompoundPacer();

  bool _stopped = false;
  Object? lastError;
  bool _refreshFailed = false;
  int _tooNewInARow = 0;
  int _unknownInARow = 0;
  int _round = 0;
  int _coinsAtStart = 0;
  int _coinsLeft = 0;

  static const _nodeStoppedAnswering =
      'The node stopped answering. Your coins are safe. Check your '
      'connection, then press Continue.';
  static const _notCaughtUp =
      'The wallet is still waiting for the node to show the moved coins. '
      'Your coins are safe. Please try again in a few minutes.';

  void stop() => _stopped = true;

  UpgradeProgress _p(UpgradePhase phase, String message,
          {int sent = 0, int total = 0, int waitSeconds = 0}) =>
      UpgradeProgress(
        phase: phase,
        round: _round,
        coinsAtStart: _coinsAtStart,
        coinsLeft: _coinsLeft,
        sent: sent,
        total: total,
        waitSeconds: waitSeconds,
        message: message,
      );

  /// The chosen coins that still sit on a classic address.
  List<Utxo> _remaining() => [
        for (final u in env.allCoins())
          if (destinations.containsKey(coinKey(u)) && isClassicCoin(u)) u,
      ];

  Stream<UpgradeProgress> run() {
    final controller = StreamController<UpgradeProgress>(onCancel: stop);
    _run(controller).catchError((Object e) {
      lastError = e;
      if (!controller.isClosed) {
        controller.add(_p(UpgradePhase.failed, friendlyError(e)));
      }
    }).whenComplete(controller.close);
    return controller.stream;
  }

  Future<bool> _refreshFresh() async {
    _refreshFailed = false;
    for (var tries = 0; tries < 12; tries++) {
      try {
        await env.refreshCoins();
        _refreshFailed = false;
      } catch (e) {
        lastError = e;
        _refreshFailed = true;
        if (_stopped) return true;
        await env.pause(const Duration(seconds: 5));
        continue;
      }
      if (env.coinListIsFresh()) return true;
      if (_stopped) return true;
      await env.pause(const Duration(seconds: 5));
    }
    return false;
  }

  int _maturitySeconds() {
    final rate =
        env.daaPerSecond() <= 0 ? kDefaultDaaPerSecond : env.daaPerSecond();
    return (kMinUtxoMaturityDaaScore / rate).ceil() + maturityMargin.inSeconds;
  }

  Future<void> _run(StreamController<UpgradeProgress> out) async {
    // The one thing that must never go wrong: the coins go to THIS wallet's own
    // quantum-safe addresses, and nowhere else.
    if (destinations.values.any((d) => !env.isOwnQuantumAddress(d))) {
      out.add(_p(UpgradePhase.failed,
          'The quantum-safe addresses are not ready yet. Your coins are safe. Please try again in a moment.'));
      return;
    }
    _coinsAtStart = _remaining().length;
    _coinsLeft = _coinsAtStart;
    if (_coinsAtStart == 0) {
      out.add(_p(UpgradePhase.done, 'There is nothing left to upgrade.'));
      return;
    }
    var stuck = 0;
    var staleWaits = 0;

    while (true) {
      if (_stopped) {
        out.add(_p(UpgradePhase.stopped, 'Stopped. Your coins are safe.'));
        return;
      }
      if (_round >= maxRounds) {
        out.add(_p(UpgradePhase.failed,
            'Stopped after many rounds. Your coins are safe. Try again later.'));
        return;
      }
      if (env.walletLocked) {
        out.add(_p(UpgradePhase.paused,
            friendlyError(Exception('Wallet is locked'))));
        return;
      }

      final remaining = _remaining();
      _coinsLeft = remaining.length;
      if (remaining.isEmpty) {
        out.add(_p(UpgradePhase.done,
            'Done. Your coins now have the extra layer of security.'));
        return;
      }

      final chunks = planUpgradeRound(
        spendable: env.spendableCoins(),
        destinations: destinations,
        chunkSize: chunkSize,
      );

      if (chunks.isNotEmpty) {
        staleWaits = 0;
        _round++;
        final before = _coinsLeft;
        var sent = 0;
        var moved = 0;
        out.add(_p(UpgradePhase.moving, 'Moved 0 of ${chunks.length} batches',
            sent: 0, total: chunks.length));
        var settleNow = false;
        for (final (destination, chunk) in chunks) {
          final outcome =
              await _sendWithRetry(destination, chunk, out, sent, chunks.length);
          if (outcome == _Outcome.ok) {
            _unknownInARow = 0;
            _tooNewInARow = 0;
            sent++;
            moved += chunk.length;
            _coinsLeft = before - moved;
            out.add(_p(UpgradePhase.moving,
                'Moved $sent of ${chunks.length} batches',
                sent: sent, total: chunks.length));
          } else if (outcome == _Outcome.locked) {
            out.add(_p(UpgradePhase.paused,
                friendlyError(Exception('Wallet is locked'))));
            return;
          } else if (outcome == _Outcome.stopped) {
            out.add(_p(UpgradePhase.stopped, 'Stopped. Your coins are safe.'));
            return;
          } else if (outcome == _Outcome.tooNew) {
            if (++_tooNewInARow > 6) {
              out.add(_p(UpgradePhase.failed,
                  friendlyError(lastError ?? 'every input must be older'),
                  sent: sent, total: chunks.length));
              return;
            }
            settleNow = true;
            break;
          } else if (outcome == _Outcome.unknown) {
            // The node may have taken that send. Never send the same coins
            // blindly again: look at the real coin list and plan again.
            if (++_unknownInARow >= 3) {
              out.add(_p(UpgradePhase.failed, _nodeStoppedAnswering,
                  sent: sent, total: chunks.length));
              return;
            }
            out.add(_p(UpgradePhase.waiting,
                'No answer from the node. Checking what went through…',
                sent: sent, total: chunks.length, waitSeconds: 12));
            settleNow = true;
            break;
          } else {
            out.add(_p(UpgradePhase.failed, friendlyError(lastError ?? 'error'),
                sent: sent, total: chunks.length));
            return;
          }
        }

        await env.pause(settleWait);
        if (!await _refreshFresh()) {
          out.add(_p(UpgradePhase.failed,
              _refreshFailed ? _nodeStoppedAnswering : _notCaughtUp));
          return;
        }
        final after = _remaining().length;
        _coinsLeft = after;
        if (after >= before && !settleNow) {
          if (++stuck >= 2) {
            out.add(_p(UpgradePhase.failed,
                'Nothing changed after moving. Your coins are safe. Please try again in a few minutes.'));
            return;
          }
        } else {
          stuck = 0;
        }
        continue;
      }

      // Nothing is old enough to spend yet: wait for the newest coins to age.
      if (++staleWaits > 12) {
        out.add(_p(UpgradePhase.failed,
            'The coins are taking longer than expected to become spendable. Your coins are safe. Please try again in a few minutes.'));
        return;
      }
      var remainingWait = _maturitySeconds();
      while (remainingWait > 0) {
        if (_stopped) {
          out.add(_p(UpgradePhase.stopped, 'Stopped. Your coins are safe.'));
          return;
        }
        out.add(_p(UpgradePhase.waiting,
            'Waiting for the newest coins to age enough to be moved…',
            waitSeconds: remainingWait));
        final step = remainingWait > 5 ? 5 : remainingWait;
        await env.pause(Duration(seconds: step));
        remainingWait -= step;
      }
      if (!await _refreshFresh()) {
        out.add(_p(UpgradePhase.failed, _notCaughtUp));
        return;
      }
    }
  }

  Future<_Outcome> _sendWithRetry(
    String destination,
    List<Utxo> chunk,
    StreamController<UpgradeProgress> out,
    int sent,
    int total,
  ) async {
    var connectionTries = 0;
    var rateTries = 0;
    while (true) {
      if (_stopped) return _Outcome.stopped;
      if (env.walletLocked) return _Outcome.locked;

      final wait = pacer.waitFor(destination, env.now());
      if (wait > Duration.zero) {
        out.add(_p(UpgradePhase.waiting,
            'Pausing briefly so the network keeps up…',
            sent: sent, total: total, waitSeconds: wait.inSeconds + 1));
        await env.pause(wait);
        continue;
      }

      try {
        await env.sendChunk(destination, chunk);
        pacer.record(destination, env.now());
        return _Outcome.ok;
      } catch (e) {
        lastError = e;
        if (isWalletLockedError(e)) return _Outcome.locked;
        if (isRateLimitError(e)) {
          if (++rateTries > 6) return _Outcome.failed;
          out.add(_p(UpgradePhase.waiting,
              'The network asked us to slow down. Waiting a moment…',
              sent: sent, total: total, waitSeconds: rateLimitWait.inSeconds));
          await env.pause(rateLimitWait);
          continue;
        }
        if (isTimeoutError(e) || isAlreadyHandledError(e)) {
          pacer.record(destination, env.now());
          return _Outcome.unknown;
        }
        if (isConnectionError(e)) {
          if (++connectionTries > 3) return _Outcome.failed;
          out.add(_p(UpgradePhase.waiting,
              'Lost contact with the node. Trying again…',
              sent: sent, total: total, waitSeconds: 5 * connectionTries));
          await env.pause(Duration(seconds: 5 * connectionTries));
          continue;
        }
        if (isTooNewError(e) || isNotEnoughFundsError(e)) return _Outcome.tooNew;
        return _Outcome.failed;
      }
    }
  }
}
