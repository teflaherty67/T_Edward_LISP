;CRARC-creates arc   Scott E. Burke  2-9-01

(defun crarc ()
       (setq edata (list '(0 . "ARC") 
                          (cons  8 lyrname) 
                          (cons 10 cpt) 
                          (cons 40 crad)
                          (cons 50 sang)
                          (cons 51 eang)
                   )
       )
       (entlist)
       (princ)
)