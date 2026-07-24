;WBB-does full save on drawing and creates bak file-
;    modified from wblock method
;Scott E. Burke  10-11-01

(defun c:wbb ()
  (command ".QSAVE" ".QSAVE")
  (if
    (and
      (= (getvar "projectname") "")
      (= (getvar "indexctl") 0)
    )
     (command ".WBLOCK" (getvar "SAVENAME") "Y" "*")
  )
  (princ (strcat
	   "\nThe file "
	   (getvar "DWGNAME")
	   " and its backup have been updated."
	 )
  )
  (princ)
)