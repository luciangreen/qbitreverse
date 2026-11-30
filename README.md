# qbitreverse

Bit-reversal permutation (QFT / FFT output ordering)

Applies the bit-reversal permutation to a list whose length is 2^k. The quantum Fourier transform leaves its outputs in this order, and iq derives the QFT circuit from it.

Based on: iq (quantum algorithms from first principles), pl2q

## Usage

```prolog
?- consult('qbitreverse.pl').

?- run([7], Out).
Out = [7].

?- run([1,2], Out).
Out = [1,2].

?- run([0,1,2,3], Out).
Out = [0,2,1,3].

```

## Tests and proof

```
swipl run_tests.pl
```

Runs the 200 input/output pairs in `io.pl`, checking that each answer is correct and is the only answer, then checks the lemmas in `lemmas.pl` on every pair. See `PROOF.md` for the correctness and termination proof.

## Files

- `qbitreverse.pl` — the program (`run/2` is the entry point)
- `io.pl` — 200 input/output pairs
- `lemmas.pl` — machine-checked lemmas
- `run_tests.pl` — test and lemma runner
- `PROOF.md` — proof of correctness and termination
