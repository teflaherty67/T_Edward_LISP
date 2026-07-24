;;;XRUP-update utility for xref entities when filenames have changed.
;;;Scott E. Burke  12-6-02

(defun c:xrup (/ get_swap newnam entl blk-nam blk-path xrdata-lst)

  (defun get_swap (str / strt-pos part-str new-str)
    (if	(setq strt-pos (vl-string-position (ascii "-") str nil T))
      (while (if (/= strt-pos 0)
	       (/= (setq part-str (substr str strt-pos 1)) "\\")
	     ) ;_ end of if
	(setq strt-pos (- strt-pos 1)
	      new-str  (if new-str
			 (strcat part-str new-str)
			 part-str
		       ) ;_ end of if
	) ;_ end of setq
      ) ;_ end of while
    ) ;_ end of if
  ) ;_ end of defun

  (setq newnam (getvar "DWGNAME"))
  (while (setq entl (tblnext "BLOCK"
			     (if (not entl)
			       T
			     ) ;_ end of if
		    ) ;_ end of tblnext
	 ) ;_ end of setq
    (if	(= (cdr (assoc 70 entl)) 4)
      (progn (setq entl	      (entget (tblobjname "BLOCK" (cdr (assoc 2 entl))))
		   blk-nam    (cdr (assoc 2 entl))
		   blk-path   (cdr (assoc 1 entl))
		   xrdata-lst (cons (list blk-nam blk-path) xrdata-lst)
	     ) ;_ end of setq
      ) ;_ end of progn
    ) ;_ end of if
  ) ;_ end of while
  (foreach n xrdata-lst
    (command "._XREF"
	     "P"
	     (car n)
	     (vl-string-subst
	       (get_swap newnam)
	       (get_swap (cadr n))
	       (cadr n)
	     ) ;_ end of vl-string-subst
    ) ;_ end of command
  ) ;_ end of foreach
  (princ)
) ;_ end of defun












