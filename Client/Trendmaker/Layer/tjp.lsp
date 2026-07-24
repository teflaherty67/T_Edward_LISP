;;;This lisp routine turns on Tji layout layers and
;;;sets layer configuration when plumbing fixtures are present in framing plans-no xref
;;;	modified 02-13-02 Rodney Gaines 


(defun c:tjp (/ lyr nampre lyrlst ss)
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
		  "*G$__P__PFI____,*G$__P__PFISP__,
	  ,*G$SYP__PFI____,*G0__P__PFI____,*G1MHP__AAP____,
	  ,*W$__P__PFI____,*W$OTP__PFI____,*W0__E__A______,
	  ,*W0__P__AAP____,*W0__P__ADO____,*W0__P__PGL____,
	  ,*W0__P__PTM____,*WXNOP__PFI____,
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
	      "*G$__P__PFI____,*G$__P__PFISP__,
	  ,*G$SYP__PFI____,*G0__P__PFI____,*G1MHP__AAP____,
	  ,*W$__P__PFI____,*W$OTP__PFI____,*W0__E__A______,
	  ,*W0__P__AAP____,*W0__P__ADO____,*W0__P__PGL____,
	  ,*W0__P__PTM____,*WXNOP__PFI____,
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
(Command "-layer" "on" "*tjiparallam,*tjijoist,*TJITEXT,*tjirim,*tjitimberstrand,*tjihanger,*tji,*tjichart,*chart,*text" "")

)