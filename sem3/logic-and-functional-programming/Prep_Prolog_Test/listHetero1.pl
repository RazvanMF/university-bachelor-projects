getSum([], 0).
getSum([H|T], Output):-
    getSum(T, NewOutput),
    Output is NewOutput + H.

getParity(Input, Output):-
    getSum(Input, Sum),
    Output is mod(Sum, 2).

parseHetero([], []).
parseHetero([H|T], Res):-
    atomic(H),
    parseHetero(T, NewRes),
    Res = [H|NewRes].
parseHetero([[Fst|Rest]|T], Res):-
    is_list([Fst|Rest]),
    getParity([Fst|Rest], Parity),
    Parity =:= 1,
    parseHetero(T, NewRes),
    Res = [Fst|NewRes].
parseHetero([H|T], Res):-
    is_list(H),
    getParity(H, Parity),
    Parity =:= 0,
    parseHetero(T, NewRes),
    Res = [H|NewRes].
    