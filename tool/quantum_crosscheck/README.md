# Quantum-safe cross-check against the real HTND script engine

Proves that a transaction signed by this wallet's Dart code is accepted by HTND's own script engine.

1. `QW_DUMP=/tmp/tx.json flutter test test/hoosat/quantum/go_crosscheck_dump_test.dart` signs a transaction with the public "abandon ... about" test phrase and writes it as JSON.
2. Copy `qwverify.go.txt` to `cmd/qwverify/main.go` inside an HTND clone (v2.19.x) and run `go run ./cmd/qwverify /tmp/tx.json`.

Every input must print "accepted by the HTND script engine". Change one byte of the JSON (for example an output value) and it must be rejected. Uses only the public, worthless test phrase.
