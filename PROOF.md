# Proof: qbitreverse

## Specification

`run(L, R)` where |L| = 2^k: `R[i] = L[rev_k(i)]`, and rev_k reverses the k-bit binary representation of i.

## Proof

**Termination.** `log2/2` halves N, which is ≥ 1, at each step. `rev_bits/4` decrements K. `between/3` is finite.

**Correctness.** `rev_bits(K, I, 0, J)` shifts the bits of I, low bit first, into the accumulator. By induction on K, after K steps the accumulator holds I's K bits in reverse order. findall builds R by reading `L[rev(i)]` for i = 0..N-1.

**Involution theorem.** rev_k∘rev_k = id, so applying the permutation twice gives back L. The `involution` lemma checks this. Since rev_k is a bijection on 0..N-1, R is a permutation of L.

**Determinism.** The result comes from findall, and log2/rev_bits are cut at their base cases.

## Lemmas (machine-checked on all 200 pairs)

- `involution`
- `is_permutation`
- `endpoints_fixed`

## Mechanical evidence

1. `run_tests.pl` checks that `run/2` gives exactly one answer for each of the 200 inputs, and that it equals the expected output. The expected outputs were computed from an independent reference specification, not from this code.
2. Every lemma above holds on all 200 pairs.
3. The runner prints `PROVED` only if both checks pass.
