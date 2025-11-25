% 6. Generate the list of all arrangements of K elements of a given list.
% e.g: [2, 3, 4] K=2 => [[2,3], [3,2], [2,4], [4,2], [3,4], [4,3]] (not necessary in this order)


% arrangements(L - input list, K - number of elements in output list, Out - output list)
% flow model: arrangements(i, i, i), (i, i, o)
% arrangements([l1,l2,…,ln], K) = ___ insert(arrangements([l2,l3,…,ln], K - 1), l1), K > 1,
%						 		  \__ arrangements([l2,l3,…,ln], K), if l1 is skipped, K ≥ 1
%								   \_ [l1], K = 1

arrangements([H|_], 1, [H]).
arrangements([H|T], K, Out):-
    NewK is K - 1,
    arrangements(T, NewK, NewOut),
    insert(NewOut, H, Out).
arrangements([_|T], K, Out):-
    arrangements(T, K, Out).

% insert(L - list, Elem - element to insert, Out - output)
% flow model: insert(i, i, i), (i, i, o)
% insert([l1,l2,…,ln], elem) = ___ [elem] Reunion [l2, l3, ..., ln], elem on the first position
%							   \__ l1 U insert([l2,l3,…,ln], elem),  second, third, … position

insert(L, Elem, [Elem|L]).
insert([H|T], Elem, [H|Out]):-
    insert(T, Elem, Out).

driver(List, K, Outs):-
    findall(TempOut, arrangements(List, K, TempOut), Outs).
