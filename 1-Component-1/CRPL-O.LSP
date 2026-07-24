;CRPL-O-opens record for polyline creation  Scott E. Burke 2-7-01

(defun crpl-o ()
       (setq edata (list '(0 . "POLYLINE") (cons 8 lyrname)))
       (entlist)
       (princ)
)