#|
list-min([l1 ... ln]) = {
    NIL, n = 0
    l1, n = 1
    l1, l1 < list-min([l2 ... ln])
    list-min([l2 ... ln]), l1 >= list-min([l2 ... ln])
}

list-without-elem([l1 ... ln], elem) = {
    NIL, n = 0
    l1, n = 1 and l1 != elem
    l1 U list-without-elem([l2 ... ln], elem), l1 != elem
    list-without-elem([l2 ... ln], elem), l1 == elem
}

sort-dont-keep([l1 ... ln]) = {
    NIL, n = 0
    l1, n = 1
    li U sort-dont-keep(list-without-elem([l1 ... ln], li)), list-min([l1 ... ln]) = li
    sort-dont-keep([l2 ... ln]), list-min([l1 ... ln]) = l1
}
|#

(defun list-min (list_arg)
    (let (l1 result)
    (cond
        ((null list_arg) NIL)
        ((atom list_arg) list_arg)
        (t
            (setq l1 (car list_arg))
            (setq result (list-min (cdr list_arg)))
            (if (and result (> l1 result))
                result
                l1
            )
        )
    ))
)

(defun list-without-elem (list_arg element)
    (let (bro cook)
        (cond 
            ((null list_arg) NIL)
            ((atom list_arg) 
                (if (equal list_arg element) 
                    NIL
                    list_arg
                )    
            )
            (T
                (setq bro (car list_arg))
                (setq cook (cdr list_arg))
                (if (equal bro element) 
                    (list-without-elem cook element)
                    (cons bro (list-without-elem cook element))
                )    
            )
        )
    )
)

(defun sort-dont-keep (list_arg)
    (let (bro cook)
        (cond 
            ((null list_arg) NIL)
            ((atom list_arg) list_arg)
            (T
                (setq bro (list-min list_arg))
                (setq cook (list-without-elem list_arg bro))
                (cons bro (sort-dont-keep cook))
            )
        )
    )
)

(print (list-min '(2 1 3)))
(print (list-without-elem '(2 1 3 2 1 3 2) 2))
(print (sort-dont-keep '(2 1 3 2 1 3 2)))
(print (sort-dont-keep '(9 1 5 4 7 6 8 -11 14 -2 1 0 4 0 6 8 1 -11)))