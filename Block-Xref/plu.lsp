;;;PLU-updates pln blocks in drawing.  Scott E. Burke 1-15-01

(defun c:plu (/ bupd nam fnam bdf ss index ent)
  (setvar "EXPERT" 2)
  (defun bupd ()
    (setq nam (cdr (assoc 2 bdf)))
    (if	(wcmatch (strcase nam) "PLN*")
      (progn
	(setq fnam (strcat nam ".DWG"))
	(if (findfile fnam)
	  (command "INSERT" (strcat nam "=") ^C)
	  (progn
	    (initget "")
	    (getkword (strcat "\nThe file "
			      nam
			      " was not found-Enter to acknowledge:  "
		      )
	    )
	  )
	)
      )
    )
  )
  (setq bdf (tblnext "BLOCK" T))
  (if bdf
    (bupd)
  )
  (while bdf
    (setq bdf (tblnext "BLOCK"))
    (if	bdf
      (bupd)
    )
  )
  (setq	ss    (ssget "X" '((0 . "INSERT") (2 . "ROOF*,PLN*")))
	index (if ss
		(sslength ss)
	      )
  )
  (if ss
    (while (> index 0)
      (setq index (- index 1.0)
	    ent	  (ssname ss index)
      )
      (entupd ent)
    )
    (prompt "\nNO PLNS PRESENT IN DRAWING!!!")
  )
  (setvar "EXPERT" 0)
  (princ)
)