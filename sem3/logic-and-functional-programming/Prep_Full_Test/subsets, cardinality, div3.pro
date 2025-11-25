% SUBSETS: to insert or not to insert

% subset_generator([l1, l2, ..., ln]) ___ l1 U subset_generator([l2, l3, ..., ln]), l1 included in subset
%									  \__ subset_generator([l2, l3, ..., ln]), l1 not included in subset
%									   \_ [], n = 0

subset_generator([], []).
subset_generator([H|T], [H|Res]):-
    subset_generator(T, Res).
subset_generator([_|T], Res):-
    subset_generator(T, Res).

length_and_sum_of_list([], MidLen, MidLen, MidSum, MidSum).
length_and_sum_of_list([H|T], MidLen, ResLen, MidSum, ResSum):-
    NewMidLen is MidLen + 1,
    NewMidSum is MidSum + H,
    length_and_sum_of_list(T, NewMidLen, ResLen, NewMidSum, ResSum).

full_validator(List, N):-
    length_and_sum_of_list(List, 0, Len, 0, Sum),
    Len >= N,
    (Sum mod 3) =:= 0.

mother_of_all_subsets(List, SetOfAll):-
    findall(MidList, subset_generator(List, MidList), SetOfAll).

get_all([], _, []).
get_all([Subset|Rest], N, Result):-
    full_validator(Subset, N),
    !,
    get_all(Rest, N, NewResult),
    Result = [Subset|NewResult].
get_all([_|Rest], N, Result):-
    get_all(Rest, N, Result).

problem_solver(List, N, Output):-
    mother_of_all_subsets(List, SetOfAll),
    get_all(SetOfAll, N, Output).

problem_solver_impostor(List, N, Output):-
    subset_generator(List, Output),
    full_validator(Output, N).