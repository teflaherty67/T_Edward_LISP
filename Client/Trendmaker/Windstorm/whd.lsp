;;;WHD.lsp-routine for windstorm hold-downs
;;;Scott E. Burke  7-25-00 modified by Rodney Gaines 03-20-03

(defun c:whd (/ curlyr pt1 pt2 pt3 pt4 pt5 pt6 pt7 ang txtht olwtxt
	     ouptxt)
  (setq curosmode (getvar "OSMODE"))
  (setvar "OSMODE" 0)
  (setvar "cmdecho" 0)
  (setvar "orthomode" 0)
  (setq curlyr (getvar "clayer"))
  (getscale)
  (angcalc)
   (if ppick
    (command "layer" "m" "WINDSTORM" "c" "203" "" "l" "dashed" "" "")
    (command "layer" "m" "WINDSTORM" "c" "203" "" "l" "dashed" "" "")
  )
  (setq pt (getpoint "\nIndicate point: "))
  (while pt
    (command "circle" pt "12")
    (command "change" (entlast) "" "p" "lt" "DASHED" "")
    (if	ppick
      (command "layer"	 "m"	   "WINDSTORM"	      "c"
	       "203"	 ""	   "l"	     "continuous"
	       ""	 ""
	      )
      (command "layer"	 "m"	   "WINDSTORM"	      "c"
	       "203"	 ""	   "l"	     "continuous"
	       ""	 ""
	      )
    )
    (setq ang (getangle pt "\nAngle for leg start: ")
	  pt1 (polar pt ang 12.0)
	  pt  nil
    )
    (setq ang (cvunit ang "radians" "degree"))
    (command "ucs" "n" "z" ang)
    (setq pt1 (trans pt1 0 1))
    (setvar "orthomode" 1)
    (setq pt2 (getpoint pt1 "\nNext point: ")
	  pt2 (trans pt2 1 0)
	  pt1 (trans pt1 1 0)
    )
    (command "ucs" "")
    (setq pt3 (getpoint pt2 "\nNext point: ")
	  ang (angle pt2 pt3)
	  pt4 (polar pt3 ang 12.0)
	  pt5 (polar pt4 ang 12.0)
	  pt6 (polar pt4 a270 5)
	  pt7 (polar pt4 a90 5)
    )
    (command "pline" pt1 "w" "0" "0" pt2 pt3 "")
    (command "line" pt3 pt5 "")
    (command "circle" pt4 "12")
    (setq olwtxt (if lwtxt
		   lwtxt
		   "WS2"
		 )
	  lwtxt	 (getstring (strcat "\nSheet no:<" olwtxt ">  "))
	  lwtxt	 (if (= lwtxt "")
		   olwtxt
		   lwtxt
		 )
	  lwtxt	 (strcase lwtxt)
	  ouptxt (if uptxt
		   uptxt
		   "01"
		 )
	  uptxt	 (getstring (strcat "\nDetail no:<" ouptxt ">  "))
	  uptxt	 (if (= uptxt "")
		   ouptxt
		   uptxt
		 )
	  txtht	 (/ 4.0 48.0)
	  txtht	 (* txtht getscl)
    )
    (if	ppick
      (command "layer"	   "m"	     "WINDSTORM"
	       "c"	   "203"     ""	   "l"
	       "continuous"	     ""	   ""
	      )
      (command "layer"	   "m"	     "WINDSTORM"
	       "c"	   "203"     ""	   "l"
	       "continuous"	     ""	   ""
	      )
    )
    (command "text" "j" "m" pt6 txtht "0" lwtxt)
    (command "text" "j" "m" pt7 txtht "0" uptxt)
    (command "layer" "s" curlyr "")
  )
  (setvar "OSMODE" curosmode)
  (princ)
)