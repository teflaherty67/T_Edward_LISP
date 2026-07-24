;;;DRO,NFC-toggle for respectively "Design Review Only", "Not For Construction" note on sheets
;;;Scott E. Burke 8-5-02

(defun laysort (lay-names / lyrent lyrnam lyrentl blkhere)
  (while
    (setq lyrent (tblnext "LAYER"
			  (if (not lyrent)
			    T
			  ) ;_ end of if
		 ) ;_ end of tblnext
    ) ;_ end of setq
     (if lyrent
       (progn
	 (setq lyrnam  (cdr (assoc 2 lyrent))
	       lyrentl (entget (tblobjname "LAYER" lyrnam))
	 ) ;_ end of setq
	 (if (wcmatch lyrnam lay-names)
	   (progn (entmod (subst (cons 62 (- (cdr (assoc 62 lyrentl))))
				 (assoc 62 lyrentl)
				 lyrentl
			  ) ;_ end of subst
		  ) ;_ end of entmod
		  (setq blkhere T)
	   ) ;_ end of progn
	 ) ;_ end of if
       ) ;_ end of progn
     ) ;_ end of if
  ) ;_ end of while
  (if (not blkhere)
    (alert "\nCorrect note not present!")
  ) ;_ end of if
) ;_ end of defun


(defun c:dro () (laysort "*M0WMSH______DR") (princ))

(defun c:nfc () (laysort "*M0WMSH______NC") (princ))  