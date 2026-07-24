WINLAY-changes default layer of attributes in Ameri-CAD window block to default
       general text layer.   Scott E. Burke 9-2-04

(defun c:winlay	(/ ss index ent entblk entl)
  (setq	ss    (ssget "X" '((2 . "PW*")))
	index (sslength ss)
  ) ;_ end of setq
  (while (> index 0)
    (setq index	 (- index 1)
	  ent	 (ssname ss index)
	  entblk ent
	  entl	 (entget ent)
    ) ;_ end of setq
    (if	(and (assoc 66 entl) (= (cdr (assoc 66 entl)) 1))
      (while
	(= (cdr	(assoc 0 (setq entl (entget (setq ent (entnext ent)))))
	   ) ;_ end of cdr
	   "ATTRIB"
	) ;_ end of =
	 (entmod (subst '(8 . "WXNOP__A______") (assoc 8 entl) entl))
      ) ;_ end of while
    ) ;_ end of if
    (entupd entblk)
  ) ;_ end of while
  (princ "\nDONE!")
  (princ)
) ;_ end of defun
