;  Write a function that determines the number of occurrences of a given atom in a nonlinear list.
;  occur(lst, elem) ___ 0, lst is an atom, and not equal to elem
;                   \__ 1, lst is an atom, and equal to elem
;                    \_ apply '+ (mapcar #'(lambda (listtr elem) (occur listtr elem)) lst) otherwise

(defun occur (lst elem)
    (cond
        ((and (atom lst) (equal lst elem)) 1)
        ((and (atom lst) (not (equal lst elem))) 0)
        (t (apply '+ (mapcar #'(lambda (listtr) (occur listtr elem)) lst)))
    )
)

; linearizer(lst) _____ nil, lst is empty
;                 \___ list(lst), lst is an atom
;                  \__ mapcan #'linearizer lst otherwise
;
;
;

(defun linearizer (lst)
    (cond
        ((null lst) nil)
        ((atom lst) (list lst))
        (T (mapcan #'linearizer lst))
    )
)

; depth-finder (root) ____ 0, root is an atom
;                     \___ nil, root is empty
;                      \__ apply #'max (mapcar #'depth-finder root) otherwise

(defun depth-finder (root)
    (cond
        ((null root) nil)
        ((atom root) 0)
        (T (+ 1 (apply #'max (mapcar #'depth-finder root))))
    )
)

; appender (list1 list2)
(defun appender (list1 list2)
    (cond
        ((null list1) list2)
        (T (cons (car list1) (appender (cdr list1) list2)))
    )
)

; rio-reverso (lst)
(defun rio-reverso (lst)
    (cond
        ((null lst) nil)
        (T (appender (rio-reverso (cdr lst)) (list (car lst)) ))
    )
)

; rio-reverso-map (lst)
(defun rio-reverso-map (lst)
    (cond
        ((null lst) nil)
        ((listp (car lst)) (appender (rio-reverso-map (cdr lst)) (list (rio-reverso-map (car lst)))))
        (T (appender (rio-reverso-map (cdr lst)) (list (car lst)) ))
    )
)


(print (occur '(1 2 3 4 (2 2 2 2 (1 2 3 4))) 2))
(print (linearizer '(1 2 3 4 (2 2 2 2 (1 2 3 4)))))
(print (depth-finder '(a (b (c)) (d) (e (f)))))
(print (appender '(1 2 3) '(4 5 6)))
(print (rio-reverso '(1 2 3 4 5 (1 2))))

(print (rio-reverso-map '(1 2 3 4 5 (1 2 (3 4)) 6 7)))