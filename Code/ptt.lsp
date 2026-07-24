;PTT-gets point data from pick  Scott E. Burke  2-7-01

(defun c:ptt ()
       (setq pt (getpoint "\nPick point:  "))
       (princ)
)