;CRBLK-O-opens record for block creation  Scott E. Burke 2-7-01

(defun crblk-o ()
       (setq edata (list '(0 . "BLOCK") 
                         (cons 2 blkname) 
                         (cons 70 blktyp)  ;bit value-64 typ., 66 w/attributes 
                         '(10 0 0 0)
                         (cons 8 lyrname)
                   )
       )
       (entlist)
       (princ)
)
