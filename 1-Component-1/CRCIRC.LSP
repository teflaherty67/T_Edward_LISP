;CRCIRC-Creates circle                   Scott E. Burke 1-31-01

(defun crcirc ()
       (setq edata (list '(0 . "CIRCLE") 
                          (cons 8 lyrname) 
                          (cons 10 cpt) 
                          (cons 40 crad)
                   )
       )
       (entlist)
       (princ)
)