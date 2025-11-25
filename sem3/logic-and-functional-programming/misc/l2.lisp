; A 2 B 2 D 1 H 0 E 1 I 0 C 2 F 0 G 0
; notation created by the MENTALLY DERANGED

; function will do 2 THINGS ______ print node in postorder notation (func left, func right, print)
;                           \_____ return size of the tree, to cut the left tree from the list

;'(A 2 B 2 D 1 H 0 E 1 I 0 C 2 F 0 G 0)

; if (cadr tree) is 0, print node and return 1 (DONE)
; if (cadr tree) is 1, go to left child, print current node, return 1 + value of postorder_plus_size for the left child (DONE)
; if (cadr tree) is 2, go to left child, get the size of the left child, 
;                       cut the values in the full tree, go to right child (cut tree), get the size of the right child,
;                       return 1 + left + right

(defun prune_tree (tree cutter)
    (if (null tree)
        (return-from prune_tree nil)
        tree
    )

    (if (= cutter 0)
        (return-from prune_tree tree)
        tree
    )

    (prune_tree (cddr tree) (- cutter 1))

)


(defun postorder_plus_size (tree) 
    (if (null tree)
        (return-from postorder_plus_size 0)
        tree
    )

    (if ( = (cadr tree) 0)
        (progn
            ;(print (list "now in " (car tree) " (leaf node)"))
            (prin1 (car tree)) (princ #\space)
            (return-from postorder_plus_size 1)
            tree
        )
    )

    (if ( = (cadr tree) 1)
        (progn
            ;(print (list "now in " (car tree) " (left child ONLY)"))
            (let ((length_child (postorder_plus_size (cddr tree)))) 
                (prin1 (car tree)) (princ #\space)
                (return-from postorder_plus_size ( + 1 length_child))
                tree
            )
        )
    )

    (if ( = (cadr tree) 2)
        (progn
            ;(print (list "now in " (car tree) " (left child AND right child)"))
            (let ((length_child_left (postorder_plus_size (cddr tree))))
                (let ((length_child_right (postorder_plus_size (prune_tree (cddr tree) length_child_left))))
                    (prin1 (car tree)) (princ #\space)
                    (return-from postorder_plus_size (+ 1 length_child_left length_child_right))
                )
            
            )
        
        )
    
    )
    
    (return-from postorder_plus_size 0)
    tree
)

;(trace postorder_plus_size)

(postorder_plus_size '(A 2 B 2 D 1 H 0 E 1 I 0 C 2 F 0 G 0))
;(postorder_plus_size '(S 2 A 1 B 1 C 1 D 1 E 0 X 2 Y 0 Z 0))
;(postorder_plus_size '(A 2 B 0 C 2 D 0 E 0))

;(untrace postorder_plus_size)

