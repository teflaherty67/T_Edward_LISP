;;;ROOFRENDER-change rendering for roof elevation
;;;Scott E. Burke  3-22-02

(defun c:roofrender ()

  (setvar "CMDECHO" 0)

  (setq
    varlst '(lyrname lyrst lyrclr lyrlt pick ss index entl stdhatch)
  )

  (defun *error* (msg)
    (nilvar)
    (princ msg)
    (olderr)
    (princ)
  )

  (setq	lyrname	"GTONE"
	lyrst	0
	lyrclr	25
	lyrlt	"CONTINUOUS"
  )
  (crlyr)
  (initget 1 "Tone Standard")
  (setq	pick (getkword "\nRender style for roof: (Tone/Standard)   ")
	ss   (ssget "X"
		    '((0 . "HATCH")
		      (2 . "BRICK,ROOF45,ROOF135,SOLID")
		      (8 . "G1HAE__ARO____,GTONE")
		     )
	     )
  )
  (if ss
    (progn
      (setq index (sslength ss))
      (while (> index 0)
	(setq index    (- index 1)
	      entl     (entget (ssname ss index) '("stdroofhatch"))
	      stdhatch (cdr (assoc 2 entl))
	      entl     (if (null (assoc -3 entl))
			 (progn
			   (regapp "stdroofhatch")
			   (append
			     entl
			     (list
			       (list -3
				     (list "stdroofhatch" (cons 1000 stdhatch))
			       )
			     )
			   )
			 )
			 entl
		       )
	)
	(entmod
	  (cond	((= pick "Tone")
		 (setq entl (subst '(2 . "SOLID") (assoc 2 entl) entl)
		       entl (subst '(8 . "GTONE") (assoc 8 entl) entl)
		 )
		)
		(
		 (setq entl (subst
			      (cons 2
				    (cdr (assoc 1000 (cdadr (assoc -3 entl))))
			      )
			      (assoc 2 entl)
			      entl
			    )
		       entl (subst '(8 . "G1HAE__ARO____") (assoc 8 entl) entl)
		 )
		)
	  )
	)
	(if (and (= pick "Standard") (null (assoc 41 entl)))
	  (command "HATCHEDIT" (cdr (assoc -1 entl)) "P" "" "21" "")
	)
      )
    )
    (princ "\nNo roof hatch found")
  )
  (princ)
)




