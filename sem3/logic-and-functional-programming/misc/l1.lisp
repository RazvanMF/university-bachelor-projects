;gnu clisp  2.49.60

; insert_element([l1, l2, ..., ln, e, i]) ___ l1 U e U insert_element([l2, l3, ..., ln, e, i + 1]), i % 2 = 0, n > 0
;                                         \__ l1 U insert_element([l2, l3, ..., ln, e, i + 1]), i % 2 != 0, n > 0
;                                          \_ [], n = 0

(defun insert_element (list element index)
    (cond
        ; list has no elements => we return the empty list
        ((null list) nil)
        ; if index can be divided by 2, then we construct a new set, constituing of the head of the current list, the element and insert_element of the remaining of the list
        ((equal (mod index 2) 0) (cons (car list) (cons element (insert_element (cdr list) element (+ index 1)))))
        ; otherwise, we construct a new set, constituing of the head of the current list and insert_element of the remaining of the list
        (T (cons (car list) (insert_element (cdr list) element (+ index 1))))
    )
)
(defun run_a (list element)
    (insert_element list element 1)
)
(print (run_a '(1 2 3 4 5 6 7 8 9 10) 100))


; myAppend([a1, a2, ..., an], [b1, b2, ..., bm]) ___ [b1, b2, ..., bm], n = 0
;                                                \__ a1 U myAppend([a2, a3, ..., an], [b1, b2, ..., bm]), n != 0


(defun myAppend (original_list list_to_be_appended)
    (if original_list
        (return-from myAppend (cons (car original_list) (myAppend (cdr original_list) list_to_be_appended)))
        (return-from myAppend list_to_be_appended)
    )
)


; atomifyList([a1, a2, ..., an]) ___ myAppend(atomifyList([a2, a3, ..., an]), [a1]), a1 is NOT a list
;                                \__ myAppend(atomifyList([a2, a3, ..., an]), atomifyList([a1])), a1 is a list
;                                 \_ [], n = 0

(defun atomify_list (list)
    (cond
        ((null list) nil)
        ((listp (car list)) (myAppend (atomify_list (cdr list)) (atomify_list (car list)) ))
        (T (myAppend (atomify_list (cdr list)) (list (car list)) ))
    )
)
(print (atomify_list `((1 2) 3 (4 5 (6 7) 8))))


; _gcd(a, b) ___ a, b = 0
;            \__ _gcd(b, a % b) otherwise
(defun _gcd (a b)
    (if (= b 0)
        a
        (_gcd b (mod a b))
    )
)


; gcdonlist([l1, l2, ..., ln], res) ___ res, n = 0
;                                   \__ gcdonlist([l2, l3, ..., ln], _gcd(l1, result)), l1 is a number
;                                    \_ gcdonlist([l2, l3, ..., ln], result), l1 is NOT a number

(defun gcdonlist (list result)
    (cond
        ((null list) result)
        ((numberp (car list)) (gcdonlist (cdr list) (_gcd (car list) result)))
        (T (gcdonlist (cdr list) result))
    )
)
(defun run_c (list)
    (gcdonlist (atomify_list list) (car (atomify_list list)))
)
(print (run_c '(24 ( 16 (11 A B)) 72)))


; appearances([l1, l2, ..., ln], e, r) ___ r, n = 0
;                                      \__ appearances([l2, l3, ..., ln], e, r+1), l1 = e
;                                       \__ appearances([l2, l3, ..., ln], e, r), l1 != e
(defun appearances (list element result)
    (cond
        ((null list) result)
        ((equal (car list) element) (appearances (cdr list) element (+ result 1)))
        (T (appearances (cdr list) element result))
    )
)
(defun run_d (list element)
    (appearances (atomify_list list) element 0)
)
(print (run_d '(1 (3 (5 4 3) (5 3)) 3 3) 3))