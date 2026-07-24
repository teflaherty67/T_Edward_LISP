(defun c:ops (/	      entl    newlyr  sufx    pick    ss      index
	      entl    typ     entl-ins	      entl-block      newnam
	      str     p	      ent     xent
	     )

  (defun *error* (msg)
    (foreach n '
		(entl	 newlyr	 sufx	 pick	 ss	 index
		 entl	 typ	 entl-ins	 entl-block
		 newnam	 str	 p	 ent	 xent
		)
      (set n nil)
    ) ;_ end of foreach
    (entmake '((0 . "ENDBLK")))
    (princ msg)
    (olderr)
    (princ)
  ) ;_ end of defun

  (defun xent (/ lyr)
    (setq lyr (cdr (assoc 8 entl)))
    (if	(null
	  (tblsearch
	    "LAYER"
	    (setq newlyr (strcat (substr lyr 1 (abs (- (strlen lyr) 3))) sufx))
	  ) ;_ end of tblsearch
	) ;_ end of null
      (progn (setq lyr (entget (tblobjname "LAYER" lyr)))
	     (vl-cmdf "._LAYER"
		      "M"
		      newlyr
		      "C"
		      (cdr (assoc 62 lyr))
		      ""
		      "L"
		      (cdr (assoc 6 lyr))
		      ""
		      ""
	     ) ;_ end of vl-cmdf
      ) ;_ end of progn
    ) ;_ end of if
  ) ;_ end of defun


  (initget 1 "Standard Common Option")
  (setq	pick (getkword "\nChange object(s) to: Standard/Common/Option   "
	     ) ;_ end of getkword
	sufx (strcase (substr pick 1 3) T)
  ) ;_ end of setq
  (while (null (setq ss (ssget)))
    (princ "\nNothing Selected!")
  ) ;_ end of while
  (setq index (sslength ss))
  (while (> index 0)
    (setq index	(- index 1)
	  entl	(entget (ssname ss index))
	  typ	(cdr (assoc 0 entl))
    ) ;_ end of setq
    (cond
      ((= typ "INSERT")
       (setq entl-ins entl
	     entl-block
	      (entget (tblobjname
			"BLOCK"
			(setq nam (cdr (assoc 2 entl)))
		      ) ;_ end of tblobjname
	      ) ;_ end of entget
       ) ;_ end of setq
       (if (null
	     (tblsearch
	       "BLOCK"
	       (setq
		 newnam	(if
			  (wcmatch
			    (setq
			      str (substr nam
					  (- (setq p (strlen nam)) 2)
					  p
				  ) ;_ end of substr
			    ) ;_ end of setq
			    "com,opt,sta"
			  ) ;_ end of wcmatch
			   (strcat (vl-string-right-trim str nam) sufx)
			   (strcat nam sufx)
			) ;_ end of if
	       ) ;_ end of setq
	     ) ;_ end of tblsearch
	   ) ;_ end of null
	 (progn
	   (entmake (list (assoc 0 entl-block)
			  (cons 2 newnam)
			  (assoc 70 entl-block)
			  (assoc 10 entl-block)
			  (assoc 8 entl-block)
		    ) ;_ end of list
	   ) ;_ end of entmake
	   (setq ent (cdr (assoc -2 entl-block)))
	   (while ent
	     (setq entl (entget ent))
	     (xent)
	     (entmake (setq entl (vl-remove (assoc -1 entl) entl)
			    entl (vl-remove (assoc 330 entl) entl)
			    entl (vl-remove (assoc 5 entl) entl)
			    entl (vl-remove (assoc 100 entl) entl)
			    entl (subst (cons 8 newlyr) (assoc 8 entl) entl)
		      ) ;_ end of setq
	     ) ;_ end of entmake
	     (setq ent (entnext ent))
	   ) ;_ end of while
	   (entmake '((0 . "ENDBLK")))
	 ) ;_ end of progn
       ) ;_ end of if
       (setq ent (cdr (assoc -1
			     (setq entl	(entmod	(subst (cons 2 newnam)
						       (assoc 2 entl-ins)
						       entl-ins
						) ;_ end of subst
					) ;_ end of entmod
			     ) ;_ end of setq
		      ) ;_ end of assoc
		 ) ;_ end of cdr
       ) ;_ end of setq
       (xent)
       (entmod (subst (cons 8 newlyr) (assoc 8 entl) entl))
       (if (= 1 (cdr (assoc 66 entl)))
	 (progn
	   (while
	     (=
	       (cdr
		 (assoc	0
			(setq entl (entget (setq ent (entnext ent))))
		 ) ;_ end of assoc
	       ) ;_ end of cdr
	       "ATTRIB"
	     ) ;_ end of =
	      (xent)
	      (entmod (subst (cons 8 newlyr) (assoc 8 entl) entl))
	   ) ;_ end of while
	 ) ;_ end of progn
       ) ;_ end of if
       (entupd (cdr (assoc -1 entl-ins)))
      )
      (T
       (xent)
       (entmod (subst (cons 8 newlyr) (assoc 8 entl) entl))
      )
    ) ;_ end of cond
  ) ;_ end of while
  (princ)
) ;_ end of defun
