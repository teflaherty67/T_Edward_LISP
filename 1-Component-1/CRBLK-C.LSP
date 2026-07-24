;CRBLK-C-closes record for block creation  Scott E. Burke 2-7-01

(defun crblk-c ()
       (setq edata (list '(0 . "ENDBLK")))
       (entlist)
       (princ)
)
