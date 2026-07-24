;CRTXT-Creates text

(defun crtxt ()
       (setq edata (list '(0 . "TEXT") '(67 . 0) (cons 8 lyrname) 
                         '(10 0.0 0.0 0.0) (cons 40 txtht) (cons 1 txtstr)
                         (cons 50 txtrot) (cons 7 txtstyl) (cons 72 txtjus)
                         (cons 11 txtpt2)
                   )
             edata (if txtjus2 (append edata (list (cons 73 txtjus2))) edata)
       )
       (entlist)
       (princ)
)