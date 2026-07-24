;;;LIS-generates layer list of entities selected  Scott E. Burke 12-19-03

(defun c:lis (/ ss index laylst lyr)
  (setq ss (ssget))
  (if ss
    (progn (setq index (sslength ss))
	   (while (> index 0)
	     (setq index  (- index 1)
		   laylst (if
			    (member (setq
				      lyr (cdr (assoc 8 (entget (ssname ss index))))
				    ) ;_ end of setq
				    laylst
			    ) ;_ end of member
			     laylst
			     (cons lyr
				   laylst
			     ) ;_ end of cons
			  ) ;_ end of if
	     ) ;_ end of setq
	   ) ;_ end of while
	   (textscr)
	   (foreach n (acad_strlsort laylst) (princ (strcat "\n" n)))
    ) ;_ end of progn
  ) ;_ end of if
  (princ)
) ;_ end of defun
