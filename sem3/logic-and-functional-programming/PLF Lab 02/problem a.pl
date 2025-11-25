% substitution(L-list, Fnd-number, Repl-number, Res-list)
% math model:	| empty set, L is empty set
		| l1 Reunion l2, l3, ..., ln; Fnd != l1
		| Repl Reunion l2, l3, ..., ln; Fnd == l1
% flow model (i, i, i, o) or (i, i, i, i)


substitution([], _, _, []).
substitution([H|T], Found, Replace, Result):-
    H =\= Found,
    substitution(T, Found, Replace, Result2),
	Result=[H|Result2].
substitution([H|T], Found, Replace, Result):-
    H =:=Found,
    substitution(T, Found, Replace, Result2),
    Result=[Replace|Result2].
