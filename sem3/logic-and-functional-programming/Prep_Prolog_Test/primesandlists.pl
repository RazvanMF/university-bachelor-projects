isPrime(Input, _, _):-
    Input =:= 1, !,
    fail.  % this prime function is so bad i can't even
isPrime(Input, Input, _).
isPrime(Input, Div, 0):-
    mod(Input, Div) =:= 0,
    NewDiv is Div + 1,
    isPrime(Input, NewDiv, 1).
isPrime(Input, Div, 0):-
    mod(Input, Div) =\= 0,
    NewDiv is Div + 1,
    isPrime(Input, NewDiv, 0).
isPrimeDriver(Input):-
    isPrime(Input, 2, 0).



getAllDivisors(Input, Input, []).
getAllDivisors(Input, Div, Res):-
    mod(Input, Div) =\= 0,
    NewDiv is Div + 1,
    getAllDivisors(Input, NewDiv, Res).
getAllDivisors(Input, Div, Res):-
    mod(Input, Div) =:= 0,
    NewDiv is Div + 1,
    getAllDivisors(Input, NewDiv, NewRes),
    Res=[Div|NewRes].

getAllDivisorsDriver(Input, Out):-
    getAllDivisors(Input, 1, AlmostRes),
    Out=[Input|AlmostRes].



appendSelf([], L2, L2).
appendSelf([H1|RemL1], L2, [H1|RemL1AndL2]):-
    appendSelf(RemL1, L2, RemL1AndL2).



listRegen([], []).
listRegen([H|T], Res):-
    isPrimeDriver(H),
    listRegen(T, NewRes),
    Res=[H|NewRes].
listRegen([H|T], Res):-
    \+ isPrimeDriver(H),
    getAllDivisorsDriver(H, Out),
    listRegen(T, NewRes),
    append(Out, NewRes, Res).