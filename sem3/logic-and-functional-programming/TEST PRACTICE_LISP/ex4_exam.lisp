(DEFUN F(L)
    (cond
        ((ATOM L) -1)
        ((LAMBDA (X)
            (COND
                ((> X 0) ( + (CAR L) X (F (CDR L))))
                (T (F (CDR L)))
            )
        ) (F (CAR L)))
    )
)

(DEFUN F_ORIG(L)
    (COND
        ((ATOM L) -1)
        ((> (F_ORIG (CAR L)) 0) (+ (CAR L) (F_ORIG (CAR L)) (F_ORIG (CDR L))))
        (T (F_ORIG (CDR L)))
    )
)

#|
(trace F_ORIG)
(PRINT (F_ORIG '(1 2 3 4 5)))
(untrace)

(PRINT (F '(1 2 3 4 5)))
|#

(DEFUN G (F L)
    (FUNCALL F L)
)

(PRINT (G #'(LAMBDA (L) (G #'CDR L)) '(1 2 3)))


; => G (G '(1 2 3)) => G '(1 2 3) w/ CDR
; => (2 3)


; replace all evens w/ them + 1
; problem (lst) ____ [lst], lst is atom or odd number
;               \___ [lst + 1], lst is even number
;                \__ [mapcan of problem lst], lst is list

(defun problem (lst)
    (cond
        ((and (numberp lst) (equal (mod lst 2) 1)) (list lst))   ; odd
        ((and (numberp lst) (equal (mod lst 2) 0)) (list (+ lst 1)))   ; even
        ((atom lst) (list lst))   ; atom
        (T (list (mapcan #'problem lst)))   ; list or other
    )
)

(defun main (lst)
    (car (problem lst))
)

(print (problem '(1 s 4 (2 f (7)))))