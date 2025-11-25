f([], 0).
f([H|T], S):-
    f(T, S1),
    S1 < H,
    !,
    S is H.  % get maximum
f([_|T], S):-
    f(T, S1),
    S is S1.

% aux and new function
aux(LHS, RHS, LHS):-
    % lhs is H, rhs is S1
    RHS < LHS,
    !.
aux(_, RHS, RHS).

f_rewritten([], 0).
f_rewritten([H|T], Out):-
    f_rewritten(T, NewOut),
    aux(H, NewOut, Out).


% OR, SINCE WE ARE BEING SMARTASSES AND WE DON'T WANT RECURSIVE CALLS AT ALL, NO PREDICATE REDEFINING,
% MAX_LIST(LIST, OUTPUT) IS ENOUGH TO SATISFY THE CONSTRAINTS

% okay so, INSERTION CODE
insert(Elem, List, [Elem|List]).
insert(Elem, [Head|List], [Head|Rest]):-
    insert(Elem, List, Rest).

% permutation code:
permutations([], []).
permutations([H|Rest], Out):-
    permutations(Rest, MidOut),
    insert(H, MidOut, Out).

% arrangements code:
arrangements([H|_], 1, [H]).
arrangements([H|Rest], K, Out):-
    NewK is K - 1,
    arrangements(Rest, NewK, MidOut),
    insert(H, MidOut, Out).
arrangements([_|Rest], K, Out):-
    arrangements(Rest, K, Out).

% combinations code:
combinations([H|_], 1, [H]).
combinations([H|Rest], K, [H|Result]):-
    NewK is K - 1,
    combinations(Rest, NewK, Result).
combinations([_|Rest], K, Result):-
    combinations(Rest, K, Result).

% subsets code:
subsets([], []).
subsets([H|Tail], [H|Rest]):-
    subsets(Tail, Rest).
subsets([_|Tail], Rest):-
    subsets(Tail, Rest).