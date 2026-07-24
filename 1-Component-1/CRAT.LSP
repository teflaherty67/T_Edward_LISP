;CRAT-Creates attribute definition     Scott E. Burke  2-6-00

(defun crat ()
       (setq edata (list '(0 . "ATTDEF") '(67 . 0) (cons 8 lyrname) 
                         '(10 0 0 0) (cons 40 txtht) (cons 1 txtstr)
                          (cons 50 txtrot) (cons 7 txtstyl) (cons 72 txtjus)
                          (cons 11 txtpt2) (cons 2 attag) (cons 3 attprompt)
                          (cons 70 attyp)
                   )
             edata (if txtjus2 (append edata (list (cons 74 txtjus2))) edata)
       )
       (entlist)
       (princ)
)