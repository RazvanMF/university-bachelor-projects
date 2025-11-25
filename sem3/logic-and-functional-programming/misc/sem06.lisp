; tree notation: root (subtree1) (subtree2)
; depth(root) _____ 0, root is null
;             \____ 1, n is 0 (n = length of subtree)
;              \___ 1 + max(U depth(Li))

(defun depth(tree)
    (cond
        ((null tree) 0)
        ((atom tree) 1)
        (T (+ 1 apply #'max(mapcar #'depth (cdr tree))))
    )
)


; Remove all elements which are multiple of n from a nonlinear list using MAP functions:
; ex: n = 4  (1 3 4 (8 (10 40)) 36 (1 (7 5)) 44) => (1 3 ((10)) (1 (7 5)))
; (list) -> (non numerical Atom) || (lst_number && lst % n != 0)
; nil -> if list is a number and a multiple of n
; return (append(remove_multiples(list, n)))

(defun remove-multiples (lst, n)
    (cond
        ((and (atom lst) (not (numberp lst))), (list lst))
        ((and (numberp lst) (= 0 (mod n lst))) nil)
        (T (list (mapcan #'(lambda (elem) (remove-multiples elem 'n)) lst)))
    )
)