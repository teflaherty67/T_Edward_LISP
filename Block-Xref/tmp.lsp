(setq index (sslength sspln))
(while (> index 0)
  (setq index (- index 1))
  (if
    (null
      (wcmatch (setq
		 enam (strcase (cdr (assoc 0 (setq entl (entget (ssname sspln index))))))
	       )
	       "LINE,CIRCLE,ARC,POLYLINE"
      )
    )
     (princ (strcat "\n" enam))
  )
)