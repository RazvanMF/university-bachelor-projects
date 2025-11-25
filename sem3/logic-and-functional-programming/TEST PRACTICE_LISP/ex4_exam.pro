f(1, 1):-!.
f(K,X):-
    K1 is K - 1,
    f(K1,Y),
    Y > 1,
    !,
    K2 is K1 - 1,
    X is K2.
f(K,X):-
    K1 is K - 1,
    f(K1,Y),
    Y > 0.5, 
    !,
    X is Y.
f(K,X):-
    K1 is K - 1,
    f(K1, Y),
    X is Y - 1.

aux(K1, Y, X):-
    Y > 1,
    !,
    K2 is K1 - 1,
    X is K2.
aux(_, Y, Y):-
    Y > 0.5,
    !.
aux(_, Y, X):-
    X is Y - 1.

f_rewritten(1, 1):-!.
f_rewritten(K, X):-
   	K1 is K - 1,
    f_rewritten(K1,Y),
    aux(K1, Y, X).


% 1 1 1, true.
% 1 1 2, true.
% 1 2 1, true.
% 1 2 2, true.
% assuming the write function is actually correct.

p(1).
p(2).
q(1).
q(2).
r(1).
r(2).
s(X, Y, Z):-
    p(X),
    !,
    q(Y),
    r(Z).



% 1. generate candidates (done), L = [1, 2, 3]
% 2. generate all arrangements
% 3. write validator
% 4. work for one case
% 5. finish w/ findall

inserter_all(Elem, Rest, [Elem|Rest]).
inserter_all(Elem, [H|Mid], [H|Rest]):-
    inserter_all(Elem, Mid, Rest).

% arrangements: 
% K is 1 => automatically choose H as element of arrangement
% 2 branches: go further w/o choosing l1, leave solution unaltered
%			  choose l1, insert it on every position, decrement k

% arrangements([l1, l2,..., ln], K) ___ [l1], K = 1
%									\__ arrangements([l2, ..., ln], K), l1 is not chosen, K > 1
%									 \_ insert(l1, arrangements([l2, ..., ln], K - 1)), l1 is chosen
%
%

arrangements([H|_], 1, [H]).
arrangements([H|T], K, Output):-
    K1 is K - 1,
    arrangements(T, K1, MidOutput),
    inserter_all(H, MidOutput, Output).
arrangements([_|T], K, Output):-
    arrangements(T, K, Output).

% validation: product and equalizer

% product([l1, ..., ln]) ___ 1, n = 0
%							\__ l1 * product([l2, ..., ln]) otherwise
%
product([], 1).
product([H|T], Prod):-
    product(T, NewProd),
    Prod is NewProd * H.

% verifier([l1, ..., ln], V) ___ T, product([l1, ..., ln]) < V
%							 \__ F otherwise

verifier(Sublist, V):-
    product(Sublist, Prod),
    Prod < V.

% onesolution ___ T, the arrangement satisfies the constraint, F otherwise

onesolution(List, K, V, Out):-
    arrangements(List, K, Out),
    verifier(Out, V).

main(List, K, V, AllOut):-
    findall(MidList, onesolution(List, K, V, MidList), AllOut).




