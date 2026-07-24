;;;LAYSET-displays layer or set of layers per objects selected, all others are turned off
;;;Scott E. Burke 2-19-02

(defun c:layset	(/ ss index lyr lst str)
  (setvar "CMDECHO" 0)
  (setvar "EXPERT" 1)
  (princ "\nSelect objects on desired layer(s) to isolate:   "
  )
  (setq ss (ssget))
  (if ss
    (progn (setq index (sslength ss))
	   (while (> index 0)
	     (setq lyr (cdr
			 (assoc 8 (entget (ssname ss (setq index (- index 1)))))
		       )
		   lst (if lst
			 (if (member lyr lst)
			   lst
			   (cons lyr lst)
			 )
			 (list lyr)
		       )
	     )
	   )
	   (foreach n lst
	     (setq str (if str
			 (strcat str "," n)
			 n
		       )
	     )
	   )
	   (command ".LAYER" "OFF" "*" "ON" str "")
    )
    (princ "\n***Nothing selected***")
  )
  (setvar "EXPERT" 0)
  (princ)
)