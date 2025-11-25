% arrangements(L - input list, K - number of elements in L, Out - output list)
% arrangements(i, i, i), (i, i, o)

arrangements([H|_], 1, [H]).
arrangements([H|T], K, Out):-
    NewK is K - 1,
    arrangements(T, NewK, NewOut),
    insert(NewOut, H, Out).
arrangements([_|T], K, Out):-
    arrangements(T, K, Out).

% insert(L - list, Elem - element to insert, Out - output)
% insert(i, i, i), (i, i, o)

insert(L, Elem, [Elem|L]).
insert([H|T], Elem, [H|Out]):-
    insert(T, Elem, Out).

% sum(L - list, Out - output)
% sum(i, i)

sum([], 0).
sum([H|T], Out):-
    sum(T, NewOut),
    Out is NewOut + H.

% product(L - list, Out - output)
% product(i, i)

product([], 1).
product([H|T], Out):-
    product(T, NewOut),
    Out is NewOut * H.

% solve(L - list, K - number of elements in L, P - product, S - sum, Out - output)

solve(L, K, P, S, A):-
    arrangements(L, K, A),
    sum(A, S),
    product(A, P).

main(L, K, P, S, AllOut):-
    findall(Out, solve(L, K, P, S, Out), AllOut).