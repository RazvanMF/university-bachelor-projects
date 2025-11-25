rioReverso([], Middle, Result):-
    Result=Middle.
rioReverso([H|T], Middle, Result) :-
    rioReverso(T, [H|Middle], Result).

product([], _, 0, []).
product([], _, Carry, Out):-
    NewDigit is Carry mod 10,
    NewCarry is Carry // 10,
    product([], _, NewCarry, NewOut),
    Out=[NewDigit|NewOut].
product([H|T], Factor, Carry, Out):-
	MulRes is (H*Factor),
    Digit is (MulRes + Carry) mod 10,
    NewCarry is ((MulRes + Carry) // 10),
    product(T, Factor, NewCarry, NewOut),
    Out=[Digit|NewOut].
    
productDriver(List, Factor, Out):-
    rioReverso(List, [], IntOut),
    product(IntOut, Factor, 0, FinOut),
    rioReverso(FinOut, [], Out), !.