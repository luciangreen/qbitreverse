%% qbitreverse - Bit-reversal permutation (QFT / FFT output ordering)
%% Based on: iq (quantum algorithms from first principles), pl2q
%% Author: Lucian Green, with Claude (Opus 5.5)

run(L, R) :-
    length(L, N), log2(N, K),
    N1 is N - 1,
    findall(X, (between(0, N1, I), rev_bits(I, K, J), nth0(J, L, X)), R).

log2(1, 0) :- !.
log2(N, K) :- N > 1, N2 is N // 2, log2(N2, K0), K is K0 + 1.

rev_bits(I, K, J) :- rev_bits(K, I, 0, J).
rev_bits(0, _, J, J) :- !.
rev_bits(K, I, A, J) :- B is I /\ 1, A1 is A*2 + B, I1 is I >> 1, K1 is K - 1, rev_bits(K1, I1, A1, J).
