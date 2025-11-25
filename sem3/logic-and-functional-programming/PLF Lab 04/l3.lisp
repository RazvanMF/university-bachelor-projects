; Write a function that returns the product of numeric atoms in a list, at any level.
;   product(lst) ___ 1, if lst is non-numerical atom
;                \__ lst, if lst is a number
;                 \_ Product of All: i, i=1,n, product(xi), if x is (x1...xn)

(defun product(x)
    (cond
        ((numberp x) x)
        ((atom x) 1)
        (t (apply '* (mapcar #'product x)))
    )
)

(print (product '(2 3 4)))

