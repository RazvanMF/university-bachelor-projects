; A 2 B 2 D 1 H 0 E 1 I 0 C 2 F 0 G 0
; notation created by the MENTALLY DERANGED


; if (cadr tree) is 0, return a list containing the leaf node
; if (cadr tree) is 1, parse the left child and get its postorder notation, append the current node to the postorder notation and return it
; if (cadr tree) is 2,  parse the left child and get its postorder notation, 
;                       parse the right child (full tree / left child) and get its postorder notation
;                       append the current node to the append result between left and right and return it

; self_made_append([a1, a2, ..., an], [b1, b2, ..., bm]) ___ [b1, b2, ..., bm], n = 0
;                                                        \__ a1 U self_made_append([a2, a3, ..., an], [b1, b2, ..., bm]), n != 0

(defun self_made_append (original_list list_to_be_appended)
    (if original_list
        (return-from self_made_append (cons (car original_list) (self_made_append (cdr original_list) list_to_be_appended)))
        (return-from self_made_append list_to_be_appended)
    )
)

; prune_tree (l1, v1, l2, v2, ..., ln, vn, cutter) ___ [], tree is nil
;                                                  \__ prune_tree(l2, v2, ..., ln, vn, cutter - 1), cutter > 0
;                                                   \_ [lk, vk, lk+1, vk+1, ..., ln, vn], cutter = 0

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

; postorder_plus_size(l1, v1, l2, v2, ..., ln, vn) _____ [l1], v1 = 0
;                                                  \____ self_made_append(postorder_plus_size(l2, v2, ..., ln, vn), [l1]), v1 = 1
;                                                   \___ self_made_append(postorder_plus_size(l2, v2, ..., ln, vn), 
;                                                               self_made_append(postorder_plus_size(
;                                                                  prune_tree(l2, v2, ..., ln, vn, length(postorder_plus_size(l2, v2, ..., ln, vn))), [l1]))


(defun postorder_plus_size (tree) 
    (if (null tree)
        (return-from postorder_plus_size 0)
        tree
    )

    (if ( = (cadr tree) 0)
        (progn
            ;(print (list "now in " (car tree) " (leaf node)"))
            ;(prin1 (car tree)) (princ #\space)
            (return-from postorder_plus_size (list (car tree)))
            tree
        )
    )

    (if ( = (cadr tree) 1)
        (progn
            ;(print (list "now in " (car tree) " (left child ONLY)"))
            (let ((child (postorder_plus_size (cddr tree)))) 
                ;(prin1 (car tree)) (princ #\space)
                (return-from postorder_plus_size (self_made_append child (list (car tree))))
                tree
            )
        )
    )

    (if ( = (cadr tree) 2)
        (progn
            ;(print (list "now in " (car tree) " (left child AND right child)"))
            (let ((child_left (postorder_plus_size (cddr tree))))
                (let ((child_right (postorder_plus_size (prune_tree (cddr tree) (length child_left)))))
                    ;(prin1 (car tree)) (princ #\space)
                    (return-from postorder_plus_size (self_made_append child_left (self_made_append child_right (list (car tree)))))
                )
            
            )
        
        )
    
    )
    
    (return-from postorder_plus_size 0)
    tree
)

;(trace postorder_plus_size)
(print (postorder_plus_size '(A 2 B 0 C 2 D 0 E 0)))
(print (postorder_plus_size '(S 2 A 1 B 1 C 1 D 1 E 0 X 2 Y 0 Z 0)))
(print (postorder_plus_size '(A 2 B 2 D 1 H 0 E 1 I 0 C 2 F 0 G 0)))
;(untrace postorder_plus_size)

