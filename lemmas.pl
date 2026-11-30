% Machine-checked lemmas for qbitreverse: each lemma(Name, In, Out) must hold
% for every io(In, Out) pair (see PROOF.md).

lemma_name(involution).
lemma_name(is_permutation).
lemma_name(endpoints_fixed).

lemma(involution, L, R) :- run(R, L2), L2 == L.
lemma(is_permutation, L, R) :- msort(L, S), msort(R, S2), S == S2.
lemma(endpoints_fixed, L, R) :- L = [A|_], R = [A|_], last(L, Z), last(R, Z).
