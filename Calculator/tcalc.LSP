;;;TCALC-calculotor for various areas  Scott E. Burke 2-21-03

(defun c:tcalc (/ pick ss lyrs str index ent entl area-list scal_fac)

  (defun *error* (msg)
    (foreach n '(pick	  ss	   lyrs	    str	     index    ent
		 entl	  area-list	    scal_fac lyr      subfac1
		 subfac2
		)
      (set n nil)
    ) ;_ end of foreach
    (princ msg)
    (olderr)
    (princ)
  ) ;_ end of defun

  (setvar "CMDECHO" 0)

  (defun scal_fac (/ lyr subfac1 subfac2)
    (cond ((= pick "Brick")
	   (setq subfac1 (if
			   (= (strlen (setq lyr (cdr (assoc 8 entl)))) 16)
			    (cos (cvunit (atof (substr lyr 15 16))
					 "degrees"
					 "radians"
				 ) ;_ end of cvunit
			    ) ;_ end of cos
			    1
			 ) ;_ end of if
		 subfac2 (if (wcmatch lyr "MMA-E*")
			   -1
			   1
			 ) ;_ end of if
	   ) ;_ end of setq
	   (* subfac1 subfac2)
	  )
	  ((= pick "Roof")
	   (cos
	     (atan
	       (/ (atof (substr (cdr (assoc 8 entl)) 13 14))
		  12
	       ) ;_ end of /
	     ) ;_ end of atan
	   ) ;_ end of cos
	  )
    ) ;_ end of cond
  ) ;_ end of defun

  (initget "Brick Roof")
  (setq pick (getkword "\nArea to calculate:Brick/Stone/Roof   "))
  (cond	((= pick "Brick")
	 (setq lyrs "MXARE?_AWABR*,MMA-E?_AWABR*")
	 (setq str "TOTAL BRICK AREA = ")
	)
	((= pick "Roof")
	 (setq lyrs "*XARR__TRO*")
	 (setq str "TOTAL ROOF AREA = ")
	)
  ) ;_ end of cond

  (setq ss (ssget (list '(0 . "POLYLINE") (cons 8 lyrs))))
  (if ss
    (progn
      (setq index (sslength ss))
      (while (> index 0)
	(setq index (- index 1)
	      ent   (ssname ss index)
	      entl  (entget ent)
	) ;_ end of setq
	(command "._AREA" "O" ent)
	(setq area-list
	       (cons
		 (/
		   (getvar "AREA")
		   (scal_fac)
		 ) ;_ end of /
		 area-list
	       ) ;_ end of cons
	) ;_ end of setq
      ) ;_ end of while
      (entmake
	(list
	  '(0 . "TEXT")
	  '(8 . "WXNOP__A______")
	  '(10 0 0 0)
	  (cons 40 (* (/ 1.0 6) (getvar "USERI2")))
	  (cons
	    1
	    (strcat str
		    (rtos (fix (+ (/ (apply '+ area-list) 144) 0.9)) 2 0)
		    " SQ. FT."
	    ) ;_ end of strcat
	  ) ;_ end of cons
	  '(50 . 0.0)
	  '(7 . "SIMPLEX")
	  '(71 . 0)
	  '(72 . 4)
	  (cons 11 (getpoint "\nLocate value   "))
	  '(73 . 0)
	) ;_ end of list
      ) ;_ end of entmake
    ) ;_ end of progn
    (princ "\nNothing Selected")
  ) ;_ end of if
  (princ)
) ;_ end of defun




