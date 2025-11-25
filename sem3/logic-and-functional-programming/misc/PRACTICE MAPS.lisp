; add-evens-subtract-odds (list_of_elements)
;       -> 0, if list_of_elements is a non-number atom
;       -> list_of_elements, if list_of_elements is a number atom and even
;       -> -list_of_elements, if list_of_elements is a number atom and odd
;       -> mapcar #'


(defun add-evens-subtract-odds (list_of_elements)
    (cond
        ( (and (atom list_of_elements) (not (numberp list_of_elements))) 0 )
        ( (and (numberp list_of_elements) (= 0 (mod list_of_elements 2))) list_of_elements)
        ( (and (numberp list_of_elements) (= 1 (mod list_of_elements 2))) (- 0 list_of_elements))
        (T (apply '+ (mapcar #'add-evens-subtract-odds list_of_elements)))
    )
)

;(print(add-evens-subtract-odds '((1 2) (((3))) (4 (5))) ))

(defun quirky-elimination (listelem replacement searched)
    (cond
        ( (and (atom listelem) (equal listelem searched)) replacement)
        ( (and (atom listelem) (not (equal listelem searched))) listelem )
        (T (mapcar #'(lambda (lst) (quirky-elimination lst replacement searched) ) listelem ))
    )
)

;(print(quirky-elimination '((((((L I S P))))) I M I S U G E (P U L A)) '(L I S P I M I S U G E P U L A) 'L))

(defun remove-occurences (listelem should_remove)
    (cond
        ((null listelem) nil)
        ( (and (atom listelem) (equal listelem should_remove)) nil)
        ( (and (atom listelem) (not (equal listelem should_remove)) ) listelem)
        (T (mapcan #'(lambda (lst) (list (remove-occurences lst should_remove))) listelem) )
    )
)

;(print(remove-occurences '(1 (2 3 2) ((3)) 4 3 4 ((3)) (2 3 2) 1) '3))

(defun linear-list-check (listelem)
    (cond
        ((null listelem) 1)
        ((atom listelem) 0)
        ((atom (car listelem)) (linear-list-check (cdr listelem)))
        ((listp (car listelem)) 0)
    )
)

(defun linear-list-length (listelem)
    (cond
        ((null listelem) 0)
        ((atom listelem) 1)
        (T (apply '+ (mapcar #'linear-list-length listelem)))
    )
)

; linear-list-removal (l) ____ l, l is atom
;                          \___ nil, l is empty list or is linear list with even cardinality
;                           \__ mapcar linear-list-removal l, otherwise

(defun linear-list-removal (big_listelem)
    (cond
        ((atom big_listelem) (list big_listelem))
        ((and (equal (linear-list-check big_listelem) 1) (equal 0 (mod (linear-list-length big_listelem) 2))) nil)
        (T (list (mapcan #'linear-list-removal big_listelem)))
    )
)

;(trace linear-list-removal)
;(print (mapcan #'linear-list-removal '(1 2 3 (1 2 3 4) (1 2 (3 4)) (1 2 3) 1)))
;(untrace linear-list-removal)

(defun find-minimum (listelem collector)
    (cond
        ((null listelem) collector)
        ((<= (car listelem) collector) (find-minimum (cdr listelem) (car listelem)))
        ((>= (car listelem) collector) (find-minimum (cdr listelem) collector))
    )
)

(defun remove-minimum (listelem should-remove)
    (cond
        ((null listelem) nil)
        ((equal (car listelem) should-remove) (remove-minimum (cdr listelem) should-remove))
        ((not (equal (car listelem) should-remove)) (cons (car listelem) (remove-minimum (cdr listelem) should-remove)))
    )
)

(defun remove-minimum-only-one (listelem should-remove)
    (cond
        ((null listelem) nil)
        ((equal (car listelem) should-remove) (remove-minimum (cdr listelem) should-remove 1))
        ((not (equal (car listelem) should-remove)) (cons (car listelem) (remove-minimum (cdr listelem) should-remove 0)))
    )
)

(defun find-minimum-main (listelem)
    (find-minimum listelem (car listelem))
)

(defun remove-minimum-main (listelem)
    (remove-minimum listelem (find-minimum-main listelem))
)

; help-me (l1, l2, ..., ln) -> l1
;
;
;

(defun help-me (listelem)
    (let (l1 rest-of-list)
        (cond
            ((null listelem) nil)
            ((atom listelem) listelem)
            (t
                (setq l1 (find-minimum-main listelem))
                (setq rest-of-list (remove-minimum-main listelem))
                (cons l1 (help-me rest-of-list))
            )
        )
    )
)

(trace help-me)
(print (help-me '(4 5 2 3 1)))
(untrace)