/*
 * 	Why? as values of the are evaluated from left to right in the 2nd branch, we'll take the head from 
 * 		 the second param and "append" it to the 3rd param, without needing to do manual insertion
 * 		 after call.
 * 		As for the 1st branch call, it's just an append to the beginning, going on the same principle 
 * 
 * 	As for how it works,
 * 		-the 1st call will just enter the 1st branch and append (success)
 * 		-backtrack, go to the 2nd branch, the call will enter the 1st branch automatically,
 * 			and it will return the input list w/o the 1st element, but with the element we need
 * 			to insert. At recall from recursion, the element we took out will be appended to the start
 * 			(success)
 *		-backtrack even further (case 1, [3], free) will be called in the 2nd branch, leading to 
 *			(1, [], [1]) in the 1st branch, then bubble back from the stack, appending 2 and 3,
 *          resulting in (2, 3, 1). (success)
 * 		-backtrack even further, but we don't have anywhere else to backtrack, so fail (failure)
 * */


insert(Elem, List, [Elem|List]).
insert(Elem, [H|List], [H|ResultList]):-
	insert(Elem, List, ResultList).