;;;LLS-sets current layer per entity picked
;;;Scott E. Burke 2-25-02

(defun c:lls (/ ent)
  (setvar "CMDECHO" 0)
  (while (null (setq ent (car (entsel))))
    (princ "\nNothing selected-try again")
  )
  (command ".LAYER"
	   "S"
	   (cdr (assoc 8 (entget ent)))
	   ""
  )
  (princ)
)