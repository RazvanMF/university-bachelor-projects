; minpos([l1, l2, ..., ln], minC, posC, index) ________ posC, n = 0
;                                              \_______ minpos(l2, ..., ln, minC, posC, index + 1), l1 is NOT a number
;                                               \______ minpos(l2, ..., ln, l1, (index), index + 1), l1 is number, minC is not a number
;                                                \_____ minpos(l2, ..., ln, minC, posC, index + 1), l1 > minC
;                                                 \____ minpos(l2, ..., ln, minC, posC U index, index + 1), l1 = minC
;                                                  \___ minpos(l2, ..., ln, l1, (index), index + 1), l1 < minC

(defun minpos (list minimum positions index)
    (cond
        ((null list) nil)
        ((not (numberp (car list))) (minpos (cdr l) minimum positions (+ index 1)))
        ((and (numberp minimum) (> (car list) minimum)) (minpos (cdr l) minimum positions (+ index 1)))
        ((and (numberp minimum) (= (car list) minimum)) (minpos (cdr l) minimum (append position (list index)) (+ index 1)))
        (T (minpos (cdr l) (car l) (list index) (+ index 1)))
    
    )

)