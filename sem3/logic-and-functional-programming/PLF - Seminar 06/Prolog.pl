%  generate_subset([Head|Tail], Result) _____ generate_subset(Tail, Result)
%  										\____ generate_subset(Tail, Result + Head)

property([H1, H2]):-
	D is abs(H1 - H2),
    D mod 3 =:= 0, !.
property([H1, H2|Tail]):-
    D is abs(H1 - H2),
    D mod 3 =:= 0,
    property([H2|Tail]).
    
generate_subset([], []).
generate_subset([_|T], Res):-
    generate_subset(T, Res).
generate_subset([H|T], Res):-
    generate_subset(T, Res1),
    Res=[H|Res1].

final_generation(L, R):-
    generate_subset(L, R),
    R = [_, _|_],
    property(R).

main(L, R):-
    findall(TempR, final_generation(L, TempR), R).