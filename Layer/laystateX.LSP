;;;LAYSTATE-turns layers provided in lyrlst on or off depending on setting of switch (either on or off)
;;;      Scott E. Burke  01-21-02

(defun laystate (switch / lyr tmplst llst clr)
  (foreach n lyrlst
    (if	(wcmatch n "*[*@#?.]*")
      (while
	(setq lyr
	       (cdr
		 (assoc	2
			(tblnext "LAYER"
				 (if (null lyr)
				   T
				 )
			)

		 )
	       )
	)
	 (if (wcmatch lyr n)
	   (setq tmplst	(if tmplst
			  (cons lyr tmplst)
			  (list lyr)
			)
	   )
	 )
      )
    )
  )
  (setq lyrlst (append lyrlst tmplst))
  (foreach n lyrlst
    (if	(tblsearch "LAYER" n)
      (progn
	(setq llst (entget (tblobjname "LAYER" n))
	      clr  (cdr (assoc 62 llst))
	      llst (subst (cons 62 (if (wcmatch switch "on") (abs clr) (- (abs clr)))) (assoc 62 llst) llst)
	)
	(entmod llst)
      )
    )
  )
)