#|
    -Remove all elements divisible by 3, across all levels, USE MAP FUNCTIONS
    mass-removal (l1, l2, ..., ln) _____ nil (as empty list), l1 is atom, divisible by 3
                                   \____ [l1], l1 is atom, not divisible by 3
                                    \___ [l1] U (i = 1..n) mass-removal(li), l1 is list
 |#

(defun mass-removal (lst)
    (cond
        ((and (atom lst) (not (numberp lst))) (list lst))
        ((and (atom lst) (equal (mod lst 3) 0)) nil)
        ((and (atom lst) (not (equal (mod lst 3) 0))) (list lst))
        (T (list (mapcan #'mass-removal lst)))
    )
)

;(trace mass-removal)
;(print (mapcan #'mass-removal '(1 (2 A (3 A)) (6))))
;(untrace)

(defun G (L)
    (list (car L) (car L))
)

(setq Q 'G)
(setq P Q)
(print (funcall P '(A B C)))

