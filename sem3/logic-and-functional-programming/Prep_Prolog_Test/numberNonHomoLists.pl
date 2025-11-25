numberParser([], []).
numberParser([H|T], Res):-
    number(H), !,
    numberParser(T, NewRes),
    Res = [H|NewRes].
numberParser([H|T], Res):-
    is_list(H), !,
    numberParser(H, PartialRes),
    numberParser(T, NewRes),
    selfMadeAppend(PartialRes, NewRes, Res).
numberParser([H|T], Res):-
    is_alpha(H),
    numberParser(T, Res).


rioReverso([], Output, Output).
rioReverso([H|RemInput], Middle, Output):-
    NewMiddle = [H|Middle],
    rioReverso(RemInput, NewMiddle, Output).

rioReverso_Driver(Input, Output):-
    Middle=[],
    rioReverso(Input, Middle, Output).


selfMadeAppend([], L2, L2).
selfMadeAppend([X|L1], L2, [X|L1AndL2]):-
    selfMadeAppend(L1, L2, L1AndL2).


countAppearances([], _, 0).
countAppearances([H|T], Elem, Res):-
    H =:= Elem,
    countAppearances(T, Elem, NewRes),
    Res is NewRes + 1.
countAppearances([H|T], Elem, Res):-
    H =\= Elem,
    countAppearances(T, Elem, Res).


uniqueifier([], []).
uniqueifier([H|T], Res):-
	countAppearances([H|T], H, Count),
    Count > 1,
    uniqueifier(T, Res).
uniqueifier([H|T], Res):-
	countAppearances([H|T], H, Count),
    Count =:= 1,
    uniqueifier(T, NewRes),
	Res=[H|NewRes].

numberParser_Driver(Input, Output):-
    numberParser(Input, AlmostOutput),
    uniqueifier(AlmostOutput, ReallyAlmostOutput),
    rioReverso_Driver(ReallyAlmostOutput, Output).