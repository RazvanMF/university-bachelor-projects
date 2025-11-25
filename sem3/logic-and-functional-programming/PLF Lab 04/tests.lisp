(defun Fct (F L)
        (COND 
            ((NULL L) NIL)
            (((lambda (X)
                (X (CONS X (Fct F (CDR L))))
                ) (FUNCALL F (CAR L)))
            )
            (T NIL)
        ) 
) 

(defun Fct2 (F L)
    (COND 
        ((NULL L) NIL)
        ((FUNCALL F (CAR L)) (CONS (FUNCALL F (CAR L)) (Fct2 F (CDR L))))
        (T NIL)
    )
)

(trace Fct2)
(print (Fct2 #'atom '(1 2 3 4 5)))
(untrace)