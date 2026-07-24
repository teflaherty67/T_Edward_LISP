;;;BLKNM-retreives and displays list of selected insert entities

(defun c:blknm (/ ss index nam namlst)
  (while
    (null (setq ss (ssget '((0 . "INSERT")))))
     (princ "\nNo blocks selected-try again")
  )
  (setq index (sslength ss))
  (while
    (> index 0)
     (setq index  (- index 1)
	   nam	  (strcat "\n" (cdr (assoc 2 (entget (ssname ss index)))))
	   namlst (if namlst
		    (if	(null (member nam namlst))
		      (cons nam namlst)
		    )
		    (list nam)
		  )
     )
  )
  (foreach n (acad_strlsort namlst) (princ n))
  (princ)
)


