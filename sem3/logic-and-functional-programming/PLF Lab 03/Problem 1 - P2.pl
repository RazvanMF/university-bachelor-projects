%1. 
% a. Sort a list with removing the double values. E.g.: [4 2 6 2 3 4] --> [2 3 4 6]
% b. For a heterogeneous list, formed from integer numbers and list of numbers, write a predicate to sort every 
%		sublist with removing the doubles.
% Eg.: [1, 2, [4, 1, 4], 3, 6, [7, 10, 1, 3, 9], 5, [1, 1, 1], 7] =>
% 	   [1, 2, [1, 4], 3, 6, [1, 3, 7, 9, 10], 5, [1], 7].


% findExtrema - function meant to find the minimum of a list
% math model: findExtrema(l1, l2, ..., ln, tempMin) ___ findExtrema(l2, l3, ..., ln, l1), if l1 < tempMin
%													\__ findExtrema(l2, l3, ..., ln, tempMin), if l1 >= tempMin
%													 \_ tempMin, n = 0
% flow model: (i, i, i) / (i, i, o)
findExtrema([], MidVal, Result):-
    Result=MidVal.  % MidVal is an intermediary atom, used to carry the result until the end, then store it in the (yet)
					% uninitialized atom Result, thus keeping the value upon returning from the recursive calls
findExtrema([H|T], MidVal, Result):-
    H < MidVal,
    findExtrema(T, H, Result).
findExtrema([H|T], MidVal, Result):-
    H >= MidVal,
    findExtrema(T, MidVal, Result).


% deleteOcc - function meant to delete ALL appearances of an element Elem from the given list
% math model: deleteOcc(l1, l2, ..., ln, e) ___ l1 Reunion deleteOcc(l2, l3, ..., ln, e), if e != l1
%											\__ deleteOcc(l2, l3, ..., ln, e), if e == l1
%											 \_ [], n = 0
% flow model: (i, i, i) / (i, i, o)
deleteOcc([], _, []).
deleteOcc([H|T], Elem, Out):-
    H =:= Elem,
    deleteOcc(T, Elem, Out).
deleteOcc([H|T], Elem, Out):-
    H =\= Elem,
    deleteOcc(T, Elem, NewOut),
    Out=[H|NewOut].


% sortFunction - function meant to sort elements of a list, and make the list contain only unique elements (problem a)
% math model: sortFunction(l1, l2, ..., ln) ___ findExtrema(l1, l2, ..., ln, min) Reunion
% 											\		 sortFunction(deleteOcc(l1, l2, ... ln, findExtrema(l1, l2, ..., ln, min)))
%                                            \_ [], when the given list is empty (e.g. after deleteOcc(...) outputs [])
% flow model: (i, i) / (i, o)
sortFunction([], []).
sortFunction([H|T], Out):-
    findExtrema([H|T], H, Min),
    % min_list([H|T], Min),
    deleteOcc([H|T], Min, Res),
    sortFunction(Res, NewOut),
    Out=[Min|NewOut].


% heterListModifier - function meant to solve problem b
% math model: heterListModifier(l1, l2, ..., ln) ___ l1 Reunion heterListModifier(l2, l3, ..., ln), l1 is atomic
%												 \__ sortFunction(l1) Reunion heterListModifier(l2, l3, ..., ln), l1 is a list
%												  \_ [], n = 0
% flow model: (i, i) / (i, o)
heterListModifier([], []).
heterListModifier([H|T], Out):-
    is_list(H),
    sortFunction(H, Res),
    heterListModifier(T, NewOut),
    Out=[Res|NewOut].
heterListModifier([H|T], Out):-
    atomic(H),
    heterListModifier(T, NewOut),
    Out=[H|NewOut].

% problemB([1, 2, [4, 1, 4], 3, 6, [7, 10, 1, 3, 9], 5, [1, 1, 1], 7], O)
