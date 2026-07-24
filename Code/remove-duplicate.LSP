;;;REMOVE-DUPLICATE-creates list with duplicate members from argument removed
;;;Scott E. Burke 8-27-02

(defun remove-duplicate (lst / newlst)
  (foreach n lst
    (if	newlst
      (if (null (member n newlst))
	(setq newlst (append newlst
			     (list n)
		     ) ;_ end of append
	) ;_ end of setq
      ) ;_ end of if
      (setq newlst (list n))
    ) ;_ end of if
  ) ;_ end of foreach
) ;_ end of defun
