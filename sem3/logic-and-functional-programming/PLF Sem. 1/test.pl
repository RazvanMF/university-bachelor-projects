% mulk(L-list, K-number, R-return list)
% flow model (i, i, o) (i - input, o - output, type of parameter)
% math model: 	|[], list is empty
		|k * l1 Reunion mulk(l2, l3, ..., ln, k), otherwise

mulk([], _, []).
mulk([H|T], K, R):-
	mulk(T, K, Res2),
	NewH is H*K,
	R=[NewH|Res2].



% insertE(L-list, E-elem, R-result list)
% flow model (i, i, o) -> (i, i, i)
% math model: 	|[E], n = 0
		|l1 Reunion insertE(l2, l3, ..., ln), otherwise

insertE([], E, [E]).
insertE([H|T], E, R):-
	insertE(T, E, TR),
	R=[H|TR].



% listsum(L-list, S-sum)
% flow model: (i, o) -> (i, i)
% math model:	| 0, n = 0
		| l1 + listsum(l2, l3, ..., ln), otherwise
suma([], 0)
suma([H|T], S):-
	suma(T, TS),
	S is H+TS



% insertAtN(L-list, E-elem,)
% MM:	|[elem] Reunion [l1] Reunion insertAtN(l2, ..., ln, elem, index), index == n
	|[elem], index = 1 and L = []
	|[], index > 1 and L = []
	|[l1] Reunion insertAtN(l2, l3, ..., ln, elem, index) otherwise


