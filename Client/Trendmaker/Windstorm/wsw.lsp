					;WSW.lsp-routine for shearwall indication and corresponding annotation.
					;Scott E. Burke  7-26-00 modified by Rodney Gaines 03-26-03

(defun c:wsw (/	  lpt	 curlyr	curpik curfil brklyr pt	    pts
	   pte	  ang	 pt1	pt2    len    elyr   ppt1   ppt2
	   ent	  entl	 elyr	arwid  arlen  pptm   bdia   bpt1
	   bpt2	  bang	 txpt	txht   lpt    fpt    curosmode
	  )
  (setvar "cmdecho" 0)
  (setq	curlyr	  (getvar "clayer")
	curpik	  (getvar "pickbox")
	curfil	  (getvar "filletrad")
	curosmode (getvar "osmode")
  )
  (setvar "osmode" 0)
  (angcalc)
  (getscale)
  (command "layer" "s" "0" "")
  (if (tblsearch "layer" "Gxhap__awabr__")
    (progn (setq brklyr T)
	   (command "layer" "off" "Gxhap__awabr__" "")
    )
  )
  (setq pt (getpoint "\nStart point for sheathing: "))
  (while pt
    (setvar "orthomode" 1)
    (setq pts pt
	  pt  (getpoint pt "\nEnd point for sheathing: ")
    )
    (if	pt
      (progn (setq pte pt
		   ang (angle pts pte)
		   ang (if swcw
			 (- ang a90)
			 (+ ang a90)
		       )
		   pt1 (polar pts ang 2)
		   pt2 (polar pte ang 2)
		   ang (angle pt1 pt2)
		   len (distance pts pte)
		   len (if (> (- len (fix len)) 0)
			 (+ len 0.5)
			 len
		       )
		   len (strcat (rtos len 2 0) "\"")
	     )
	     (command "layer"  "m"	"WINDSTORM"    "c"
		      "203"    ""	"l"	 "center2"
		      ""       ""
		     )
	     (command "line" pt1 pt2 "")
	     (command "change" (entlast) "" "p" "lt" "CENTER2" "")
	     (command "layer" "s" curlyr "")
	     (setq pt2 (polar pt2 (- ang pi) 3))
	     (setq elyr T)
	     (while elyr
	       (setq ppt1 (getpoint "\nIndicate shearwall segment to measure: ")
		     ppt1 (osnap ppt1 "nea")
		     ent  (if ppt1
			    (car (nentselp ppt1))
			  )
	       )
	       (if ent
		 (setq entl (entget ent)
		       elyr (cdr (assoc 8 entl))
		       elyr (if	(= (strcase elyr) "WINDSTORM")
			      nil
			      T
			    )
		 )
	       )
	       (if (= elyr T)
		 (prompt "\nOBJECT IS NOT A SHEARWALL LINE!!")
	       )
	     )
	     (setq ppt2	 (getpoint ppt1 "\nNext point: ")
		   arwid (* getscl (/ 2.0 48.0))
		   arlen (* getscl (/ 6.0 48.0))
		   arang (angle ppt1 ppt2)
		   pptm	 (polar ppt1 arang arlen)
		   bdia	 (* (* getscl (/ 18.0 48.0)) (sqrt 2.0))
		   bpt1	 (if (or (= arang 0)
				 (= arang a90)
				 (= arang a180)
				 (= arang a270)
			     )
			   (polar ppt2 (+ arang a90) (* getscl (/ 9.0 48)))
			   ppt2
			 )
		   bpt2	 (cond ((and (> arang 0) (< arang a90))
				(polar bpt1 a45 bdia)
			       )
			       ((and (> arang a90) (< arang a180))
				(polar bpt1 a135 bdia)
			       )
			       ((and (> arang a180) (< arang a270))
				(polar bpt1 a225 bdia)
			       )
			       ((and (> arang a270) (< arang a360))
				(polar bpt1 a315 bdia)
			       )
			       (T (polar bpt1 (- arang a45) bdia))
			 )
		   bang	 (angle bpt1 bpt2)
		   txpt	 (polar bpt1 bang (/ bdia 2.0))
		   txht	 (* getscl (/ 4.0 48.0))
	     )
	     (command "layer"	  "m"	      "WINDSTORM"
		      "c"	  "203"       ""	  "l"
		      "continuous"	      ""	  ""
		     )
	     (command "pline" ppt1 "w" "0" arwid pptm "w" "0" "0" ppt2
		      "")
	     (command "layer"	"m"	  "WINDSTORM"	     "c"
		      "203"	""	  "l"	    "continuous"
		      ""	""
		     )
	     (command "rectangle" bpt1 bpt2)
	     (command "layer" "s" "WINDSTORM" "")
	     (command "text" "j" "m" txpt txht "0" len)
      )
    )
    (setvar "pickbox" 0)
    (setvar "filletrad" 0)
    (if	pt
      (if lpt
	(progn (command "fillet" lpt pt2)
	       (if (= lpt pt1)
		 nil
		 (setq lpt (inters lpt fpt pt1 pt2 nil)
		       lpt (polar lpt ang 3)
		       fpt pt2
		 )
	       )
	)
	(setq lpt pt1
	      fpt pt2
	)
      )
    )
    (setvar "pickbox" curpik)
    (setvar "filletrad" curfil)
  )
  (unangcalc)
  (if brklyr
    (command "layer" "on" "Gxhap__awabr__" "")
  )
  (command "layer" "s" curlyr "")
  (setvar "osmode" curosmode)
  (princ)
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

					;SWR-wsw routine with clockwise orientation  Scott E. Burke 8-9-00

(defun c:swr (/ swcw)
  (setq swcw T)
  (c:wsw)
  (princ)
)