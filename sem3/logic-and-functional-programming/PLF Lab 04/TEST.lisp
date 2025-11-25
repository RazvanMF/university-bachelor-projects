#|
    A linear list is given. Insert in the list a given element, E, after every N steps

    add-after-n ([l1, l2, ..., ln], index, element_to_add, step) ___ [l1] U add-after-n([l2, ..., ln], index + 1, element_to_add, step), index % step != 0
                                                                 \__ [l1] U [element_to_add] U add-after-n([l2, ..., ln], index + 1, element_to_add, step), index % step == 0
                                                                  \_ [], n = 0 (the given list is empty) (this will be the recursion exit case)
        ! Reunion is performed by the "appender" function

    appender ([a1, a2, ..., an], [b1, b2, ..., bm]) ___ [b1, b2, ..., bm], n = 0 (list1 is empty) (recursion exit case)
                                                    \__ [a1] U appender ([a2, a3, ..., an], [b1, b2, ..., bn]) otherwise (reunion performed by clisp function "cons")

        ! In order to instantiate the index at 1, the driver function "add-after-n-main" is created and called
    
    add-after-n-main ([l1, l2, ..., ln], element_to_add, step) ___ add-after-n ([l1, l2, ..., ln], 1, element_to_add, step), step is valid
                                                               \__ [], step is not valid
|#

(defun appender (list1 list2)
    (cond
        ((null list1) list2)
        (T (cons (car list1) (appender (cdr list1) list2)))
    )
)

(defun add-after-n (lst indx elem stp)
    (cond
        ( (null lst) 
            nil
        )
        ( (equal 0 (mod indx stp)) 
            (appender (list (car lst)) (appender (list elem) (add-after-n (cdr lst) (+ indx 1) elem stp)))
        )
        ( (not (equal 0 (mod indx stp))) 
            (appender (list (car lst)) (add-after-n (cdr lst) (+ indx 1) elem stp))
        )
    )
)

; just in case, simple wrapper
(defun add-after-n-main-simple (lst elem stp)
    (add-after-n lst '1 elem stp)
)

(defun add-after-n-main (lst elem stp)
    (cond
        ((and (numberp stp) (> stp 0)) (add-after-n lst '1 elem stp))
        (T nil)
    )
)

; add-after-n-main (linear-list, given-element, given-step)
;(trace add-after-n)  ; trace the inner function of the driver
(print (add-after-n-main '(1 2 3 4 5 6 7 8 9) '7 '3))
;(untrace)