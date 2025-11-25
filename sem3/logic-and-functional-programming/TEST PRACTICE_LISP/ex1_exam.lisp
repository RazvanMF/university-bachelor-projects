(defun F (L1 L2)
    ((LAMBDA (X) 
        (APPEND X
            (cond
                ((NULL L1) (CDR L2))
                (T (LIST X (CAR L2)))
            )
        )
    ) (F (CAR L1) L2) )
)

(defun F_ORIG (L1 L2)
    (APPEND (F_ORIG (CAR L1) L2)
        (cond
            ((NULL L1) (CDR L2))
            (T (LIST (F_ORIG (CAR L1) L2) (CAR L2)))
        )
    )
)

(DEFUN G(L)
    (MAPCON #'LIST L)
)

(PRINT (APPLY #'APPEND (MAPCON #'G '(1 2))))

; mapcon G (1 2)  => G (1 2)  => ((1 2)), ((2)) reunited => ((1 2) (2))
;                    G (2) => ((2))
;           => last mapcon = ((1 2) (2) (2))
; => (1 2 2 2)

