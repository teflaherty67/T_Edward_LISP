;NERR-sets *error* to nil  Scott E. Burke  2-7-01

(defun c:nerr ()
       (setq *error* nil)
       (princ)
)