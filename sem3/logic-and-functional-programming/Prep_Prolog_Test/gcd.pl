gcd(Out, 0, Out).
gcd(I1, I2, Out):-
    Rem is mod(I1, I2),
    gcd(I2, Rem, Out).

gcdList([], Res, Res).
gcdList([H|T], Mid, Res):-
    gcd(H, Mid, NewRes),
    gcdList(T, NewRes, Res).

gcdListDriver([H|T], Out):-
    gcdList(T, H, Out).