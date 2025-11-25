; rem_elem(l1, l2, ..., ln, e) = _____ l1 U rem_elem(l1, l2, ..., ln, e), l1 is not e, and it's an atom, n > 0
;                                \____ rem_elem(l2, ..., ln, e), l1 is e, and it's an atom, n > 0
;                                 \___ rem_elem(l1, e) U rem_elem(l2, ..., ln, e), l1 is a list, n > 0
;                                  \__ [], n = 0

(defun rem_elem (list_to_parse element_to_remove)
    (cond
        (( and (atom (car list_to_parse)) (= (car list_to_parse) element_to_remove)) 
            (rem_elem (cdr list_to_parse) element_to_remove)
        )
        (( and (atom (car list_to_parse)) (/= (car list_to_parse) element_to_remove)) 
            (cons (car list_to_parse) (rem_elem (cdr list_to_parse) element_to_remove))
        )
        ((listp (car list_to_parse)) 
            (cons (rem_elem (car list_to_parse) element_to_remove) (rem_elem (cdr list_to_parse) element_to_remove))
        )
        ((null list_to_parse) nil)
    )
)

( print ( rem_elem '(2 (3 8) 2 7 (3 4) 2) '2 ) )