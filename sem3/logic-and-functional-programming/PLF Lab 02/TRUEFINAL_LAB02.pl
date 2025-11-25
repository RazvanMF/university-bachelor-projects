%-%-%-%-%-%-% PROBLEM 11a %-%-%-%-%-%-%
% substitution(L-list, Fnd-number, Repl-number, Res-list)
% flow model (i, i, i, o) or (i, i, i, i)
% math model:	| empty set, L is empty list
%				| l1 Reunion substitution(l2, l3, ..., ln, Fnd, Repl); Fnd != l1
%				| Repl Reunion substitution(l2, l3, ..., ln, Fnd, Repl); Fnd == l1


substitution([], _, _, []).
substitution([H|T], Found, Replace, Result):-
    H =\= Found,
    substitution(T, Found, Replace, Result2),
	Result=[H|Result2].
substitution([H|T], Found, Replace, Result):-
    H =:=Found,
    substitution(T, Found, Replace, Result2),
    Result=[Replace|Result2].


%-%-%-%-%-%-% PROBLEM 11b %-%-%-%-%-%-%
% sublistgen(L-list, left-Number, right-Number, arrow-Number, Res-result list)
% flow model(i, i, i, i, o), (i, i, i, i, i)
% math model: 	| empty set, L is an empty set
%				| sublistgen(L, left, right, arrow + 1, Res), left > arrow or right < arrow
%				| l1 Reunion sublistgen(l2, l3, ..., ln, left, right, arrow + 1, Res), otherwise


sublistgen([], _, _, _, []).
sublistgen([H|T], Left, Right, Arrow, Res):-
    Arrow < Right,
    Arrow > Left,
    sublistgen(T, Left, Right, Arrow + 1, Res2),
    Res=[H|Res2].
sublistgen([_|T], Left, Right, Arrow, Res):-
    Arrow >= Right, 
    sublistgen(T, Left, Right, Arrow + 1, Res2),
	Res=Res2.
sublistgen([_|T], Left, Right, Arrow, Res):-
    Arrow =< Left,
    sublistgen(T, Left, Right, Arrow + 1, Res2),
	Res=Res2.
