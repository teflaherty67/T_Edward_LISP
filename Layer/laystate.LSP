;;;LAYSTATE-sets layers provided in lyrlst, on or off depending on setting of switch argument (on or off),
;;;                                         to new color if switch argument is an integer string,
;;;                                         to new linetype if switch argument is set to linetype name and
;;;                                                            typ argument is set to "l",
;;;                                         to new name if switch argument is set to n layer name and
;;;                                                        typ argument is set to "n".
;;;      Scott E. Burke  01-25-02

(defun laystate	(lyrlst switch typ / lyr tmplst llst)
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
	      llst (cond
		     ((wcmatch switch "on")
		      (subst (cons 62 (abs (cdr (assoc 62 llst))))
			     (assoc 62 llst)
			     llst
		      )
		     )
		     ((wcmatch switch "off")
		      (subst (cons 62 (- (abs (cdr (assoc 62 llst)))))
			     (assoc 62 llst)
			     llst
		      )
		     )
		     ((wcmatch switch "#,-#,##,-##,###,-###")
		      (subst (cons 62 (atoi switch)) (assoc 62 llst) llst)
		     )
		     ((wcmatch typ "l")
		      (subst (cons 6 switch) (assoc 6 llst) llst)
		     )
		     ((wcmatch typ "n")
		      (subst (cons 2 switch) (assoc 2 llst) llst)
		     )
		   )
	)
	(entmod llst)
      )
    )
  )
)