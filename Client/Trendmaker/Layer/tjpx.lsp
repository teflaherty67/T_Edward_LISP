;;;This lisp routine turns on Tji layout layers and
;;;sets layer configuration when plumbing fixtures are present in framing plans-with xref
;;;	modified 02-13-02 Rodney Gaines 


(defun c:tjpx (/ lyr nampre lyrlst ss)
  (c:wd)

  (defun *error* (msg)
    (foreach n '
		(lyr nampre lyrlst ss)
      (set n nil)
    )
    (princ msg)
    (olderr)
    (princ)
  )

  (setvar "VISRETAIN" 1)
  (while
    (setq lyr
	   (cdr
	     (assoc 2
		    (tblnext "LAYER"
			     (if lyr
			       nil
			       T
			     )
		    )
	     )
	   )
    )
     (if (wcmatch (strcase lyr)
		  "*G$__P__PFI*,*|*G$__P__PFI*,*G$__P__PFISP*,*|*G$__P__PFISP*,
	  ,*G$SYP__PFI*,*|*G$SYP__PFI*,*G0__P__PFI*,*|*G0__P__PFI*,*G1MHP__AAP*,*|*G1MHP__AAP*,
	  ,*W$__P__PFI*,*|*W$__P__PFI*,*W$OTP__PFI*,*|*W$OTP__PFI*,*W0__E__A*,*|*W0__E__A*,
	  ,*W0__P__AAP*,*|*W0__P__AAP*,*W0__P__ADO*,*|*W0__P__ADO*,*W0__P__PGL*,*|*W0__P__PGL*,
	  ,*W0__P__PTM*,*|*W0__P__PTM*,*WXNOP__PFI*,*|*WXNOP__PFI*,
          "
	 )
       (progn (setq nampre (substr (strcase lyr)1
				   )
	      )
	      (if lyrlst
		(setq lyrlst (cons (entget (tblobjname "LAYER" lyr)) lyrlst))
		(setq lyrlst (list (entget (tblobjname "LAYER" lyr))))
	      )
       )
     )
  )
  (if lyrlst
    (progn
      (foreach n lyrlst
	(if
	  (null
	    (wcmatch
	      (cdr (assoc 2 n))
	      "*G$__P__PFI*,*|*G$__P__PFI*,*G$__P__PFISP*,*|*G$__P__PFISP*,
	  ,*G$SYP__PFI*,*|*G$SYP__PFI*,*G0__P__PFI*,*|*G0__P__PFI*,*G1MHP__AAP*,*|*G1MHP__AAP*,
	  ,*W$__P__PFI*,*|*W$__P__PFI*,*W$OTP__PFI*,*|*W$OTP__PFI*,*W0__E__A*,*|*W0__E__A*,
	  ,*W0__P__AAP*,*|*W0__P__AAP*,*W0__P__ADO*,*|*W0__P__ADO*,*W0__P__PGL*,*|*W0__P__PGL*,
	  ,*W0__P__PTM*,*|*W0__P__PTM*,*WXNOP__PFI*,*|*WXNOP__PFI*,
          "
	    )
	  )
	   (progn (setq	n (subst (cons 62 (- (abs (cdr (assoc 62 n)))))
				 (assoc 62 n)
				 n
			  )
		  )
		  (entmod n)
	   )
	   (progn (setq	n (subst '(62 . 203) (assoc 62 n) n)
			n (subst (cons 6 "HIDDEN") (assoc 6 n) n)
		  )
		  (entmod n)
	   )
	)
      )

;;;For screen linetype update, use code following:      
;;;      (setq ss (ssget "X" '((0 . "INSERT"))))
;;;      (if ss
;;;	(progn
;;;	  (setq index (sslength ss))
;;;	  (while (> index 0)
;;;	    (setq index (- index 1))
;;;	    (if
;;;	      (= (cdr
;;;		   (assoc
;;;		     70
;;;		     (entget (tblobjname
;;;			       "BLOCK"
;;;			       (cdr (assoc 2 (entget (ssname ss index))))
;;;			     )
;;;		     )
;;;		   )
;;;		 )
;;;		 36
;;;	      )
;;;	       (entupd (ssname ss index))
;;;	    )
;;;	  )
;;;	)
;;;      )
      
    )
    (alert "No plumbing layers found!")
  )
  (princ)
(command "regen")
(command ".LAYER"
            "OFF" "*FLOOR*"
            "ON" "*tjiparallam,*tjijoist,*TJITEXT,*tjirim,*tjitimberstrand,*tjihanger,*tji,*tjichart,*chart,*text" 
	    "ON" "*G$__P__PFI*,*|*G$__P__PFI*,*G$__P__PFISP*,*|*G$__P__PFISP*"
	    "ON" "*G$SYP__PFI*,*|*G$SYP__PFI*,*G0__P__PFI*,*|*G0__P__PFI*,*G1MHP__AAP*,*|*G1MHP__AAP*"
	    "ON" "*W$__P__PFI*,*|*W$__P__PFI*,*W$OTP__PFI*,*|*W$OTP__PFI*,*W0__E__A*,*|*W0__E__A*"
	    "ON" "*W0__P__AAP*,*|*W0__P__AAP*,*W0__P__ADO*,*|*W0__P__ADO*,*W0__P__PGL*,*|*W0__P__PGL*"
	    "ON" "*W0__P__PTM*,*|*W0__P__PTM*,*WXNOP__PFI*,*|*WXNOP__PFI*"
            "")
)