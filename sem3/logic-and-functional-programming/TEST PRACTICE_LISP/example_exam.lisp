#|
    I.1 - Rewrite the following code to have only one recursive call. NO subalgorithms, NO global variables. Please justify.

    (defun fct (func_param lst)
        (cond
            ((null lst) nil)
            ((funcall func_param (car lst)) (cons (funcall func_param (car lst)) (fct func_param (cdr lst))))
            (T nil)
        )
    )

    JUSTIFICATION. LAMBDA will be called w/ the parameter as our function call
    everywhere it is used, we can use the param w/o doing another recursive call
|#

(defun fct_rew (func_param lst)
    ((lambda (x)
        (cond
            ((null lst) nil)
            (x (cons x (fct_rew func_param (cdr lst))))
            (T nil)
        )
    ) (funcall func_param (car lst)))
)

(print (fct_rew #'atom '(1 2 3 4 5)))

#|
PROLOG ONLY:
    I.2 rewrite the predicate to only have one recursive call

f([], -1).
f([H|T], S):-
    H > 0,  % H must be positive
    f(T, S1),  % go further in the recursion
    S1 < H,  % result smaller than head
    !,  % cut, we reached something we want
    S is H.
f([_|T], S):-
    f(T, S1),
    S is S1.

% returns positive max from the list, or -1
% solution => rewrite w/ auxiliary function

comparator(LHS, RHS, LHS):-
    % LHS will be the head, and RHS will be S1 (this is the 1st case)
    LHS > 0,
    RHS < LHS,
    !.
comparator(_, RHS, RHS).

f_rewrite([], -1).
f_rewrite([H|T], Output):-
    f_rewrite(T, NewOutput),
    comparator(H, NewOutput, Output).

JUSTIFICATION: by creating an auxiliary function, and comparing the head and the result from the last recursive call, the problem loses
the fail branch, leaving us with only one branch that needs to get to the end of the list.

|#

#|
    I.3 - What does (FUNCALL P '(A B C)) do, after

    (SETQ Q 'G)
    (SETQ P Q)
    (DEFUN G(L) (LIST (CAR L) (CAR L)))

    R: (A A)
    JUSTIFICATION: the SETQ calls will assign to P the function G, which will be called by FUNCALL
    G(L) returns a list composed of 2 equal elements, the head of the parameter list.
|#

#|
    PROLOG ONLY:
    I.4 - What does this code do?
    f([], 0).
    f([H|T], S) :-
        f(T, S1),
        S1 is S - H.

    % WILL CRASH. S is not initialized.
|#

#|
    PROLOG ONLY
    II. do the stuff
    % 1. Generate candidates. List of prime numbers.

% is_prime(n, d) ___ T, n = d
%				 \__ F, n % d = 0
%				  \_ is_prime(n, d + 1), n % d != 0

is_prime(Number, Number).
is_prime(Number, Divider):-
    Number >= 2,
    Modulo is Number mod Divider,
    Modulo =\= 0,
    !,
    NewDivider is Divider + 1,
    is_prime(Number, NewDivider).

is_prime_main(Number):-
    is_prime(Number, 2).

% candidate_generator(N, list)
candidate_generator(Elem, Elem, []).
candidate_generator(Elem, Max, [Elem|Rest]):-
    is_prime_main(Elem),
    !,
    NewElem is Elem + 1,
    candidate_generator(NewElem, Max, Rest).
candidate_generator(Elem, Max, Out):-
    NewElem is Elem + 1,
    candidate_generator(NewElem, Max, Out).

% 2. Subset generation
subset([], []).
subset([H|T], [H|Out]):-
    subset(T, Out).
subset([_|T], Out):-
    subset(T, Out).

% 3. Condition generation
sum([], 0).
sum([H|T], Out):-
    sum(T, NewOut),
    Out is NewOut + H.
    
sumchecker(Sublist, N):-
    sum(Sublist, Result),
    Result =:= N.

% 4. main?
main(N, Out):-
    N1 is N + 1,
	candidate_generator(1, N1, Candidates),
    subset(Candidates, Out),
    sumchecker(Out, N).
|#

#|
    III. n-ary tree, change all nodes on odd levels, start is 0
|#

;  tree-painter(root, level, element) ___ root, level % 2 == 0, root is atom
;                                     \__ element, level % 2 != 0, root is atom
;                                      \_ mapcar on tree-painter otherwise

(defun tree-painter (root level element)
    (cond
        ((and (atom root) (equal (mod level 2) 0)) root)
        ((and (atom root) (not (equal (mod level 2) 0))) element)
        (T (mapcar #'(lambda (r) (tree-painter r (+ level 1) element)) root))
    )
)

;(trace tree-painter)
(print (tree-painter '(a (b (g)) (c (d (e)) (f))) -1 'h))
;(untrace)



