% MATHEMATICAL MODEL: 
% nChooseK(l1, l2, ..., ln, K) ___ [], k = 0
% 							   \__ l1 Reunion nChooseK(l2, ..., ln, K-1), branch 1
%								\_ nChooseK(l2, ..., ln, K-1), branch 2
% *finding all branches: either pressing next in swish or findall in driver function

% FLOW MODEL:
% (i, i, i), (i, i, o)
nChooseK(_, 0, []).
nChooseK([H|T], K, Res) :-
    K > 0,
    NK is K - 1,  % choosing this element
    nChooseK(T, NK, NewRes),
	Res=[H|NewRes].
nChooseK([_|T], K, R) :-
    K > 0,  % not choosing this element
    nChooseK(T, K, R).


main(Input, K, Outs):-
    nChooseK(Input, K, OneOut),
    permutation(OneOut, Outs).