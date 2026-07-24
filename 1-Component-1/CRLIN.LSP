;CRLIN-creates line   Scott E. Burke  2-9-01

(defun crlin ()
       (setq edata (list '(0 . "LINE")
                          (cons 8 lyrname)
                          (cons 10 pt1)
                          (cons 11 pt2)
                   )
       )
       (entlist)
       (princ)
)