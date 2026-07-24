;BBU-update blocks in drawing per name and path specified
;Scott E. Burke 4-25-01

(defun c:bbu (/	       bdf	nam	 fnam	  fndnam   prpt
	      prptlst  namstrg	ss	 index	  ent	   curregenmode
	     )
  (setvar "CMDECHO" 0)
  (setq curregenmode (getvar "REGENMODE"))
  (setvar "REGENMODE" 0)

  (defun *error* (msg)
    (setvar "REGENMODE" curregenmode)
    (foreach n '
		(curregenmode	     bdf       fnam	 fndnam
		 prpt	   prptlst   namstrg   ss	 index
		 ent
		)
      (set n nil)
    ) ;_ end of foreach
    (princ msg)
    (olderr)
    (princ)
  ) ;_ end of defun

  (if
    (null
      (ssget
	"X"
	'((0 . "INSERT")
	  (2
	   .
	   "###-FLOOR#*,###-PART#*,###-FLOOROPT*,
               ,###-ELEV*,###-ELEVOPT*,###-CAB*,###-CABOPT*,
               "
	  )
	 )
      ) ;_ end of ssget
    ) ;_ end of null
     (alert "\nNo common blocks found!!")
     (progn
       (setq bdf (tblnext "BLOCK" T))
       (while
	 bdf
	  (setq	nam (cdr (assoc 2 bdf))
		bdf (tblnext "BLOCK")
	  ) ;_ end of setq
	  (if
	    (wcmatch
	      nam
	      "###-FLOOR#*,###-PART#*,###-FLOOROPT*,
             ,###-ELEV*,###-ELEVOPT*,###-CAB*,###-CABOPT*,
            "
	    ) ;_ end of wcmatch
	     (progn
	       (if
		 namstrg
		  (setq namstrg (strcat namstrg "," nam))
		  (setq namstrg nam)
	       ) ;_ end of if
	       (setq fnam (strcat nam ".dwg"))
	       (cond
		 ((setq
		    fndnam
		     (cond
		       ((findfile (strcat "../" fnam)))
		       ((findfile (strcat "../base/" fnam)))
		       ((findfile (strcat "../../" fnam)))
		     ) ;_ end of cond
		  ) ;_ end of setq
		  (setq nam (strcat nam "=" fndnam))
		 )
		 (T
		  (setq
		    prpt
		     (strcat "\nThe file " nam " was not found")
		  ) ;_ end of setq
		  (if prptlst
		    (setq prptlst (cons prpt prptlst))
		    (setq prptlst (list prpt))
		  ) ;_ end of if
		 )
	       ) ;_ end of cond
	       (if fndnam
		 (command "INSERT" nam (command))
	       ) ;_ end of if
	     ) ;_ end of progn
	  ) ;_ end of if
       ) ;_ end of while
       (setq
	 ss    (ssget "X" (list '(0 . "INSERT") (cons 2 namstrg)))
	 index (sslength ss)
       ) ;_ end of setq
       (while (> index 0)
	 (setq index (- index 1)
	       ent   (ssname ss index)
	 ) ;_ end of setq
	 (entupd ent)
       ) ;_ end of while
       (if prptlst
	 (foreach n (reverse prptlst) (alert n))
       ) ;_ end of if
     ) ;_ end of progn
  ) ;_ end of if
  (setvar "REGENMODE" curregenmode)
  (princ)
) ;_ end of defun


