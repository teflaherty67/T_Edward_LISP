;;;LLO-turns off layer per entity picked
;;;Scott E. Burke 2-25-02

(defun c:llo (/ ent clr entl)
  (while (null (setq ent (car (nentsel))))
    (princ "\nNothing selected-try again")
  )
  (entmod
    (setq clr  (cdr
		 (assoc
		   62
		   (setq
		     entl (entget (tblobjname
				    "LAYER"
				    (cdr (assoc 8 (entget ent)))
				  )
			  )
		   )
		 )
	       )
	  entl
	       (subst (cons 62 (- clr)) (assoc 62 entl) entl)
    )
  )
  (princ)
)
