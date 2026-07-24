(defun c:mcheck	(/	   curosmode pick      ss	 index
		 ent	   pt	     ptlist    pt1	 len
		 ht	   httxt     ang       pttxt	 ss-fclg
		 ss-slclg  ss-wall   clgarea   fclglist	 slclglist
		 area_wall arealist  slclgarea fclgarea	 wallarea
		 angprev   mlyr	     pperim    flpick
		)

  (defun *error* (msg)
    (setvar "EXPERT" 0)
    (setvar "OSMODE" curosmode)
    (foreach n '
		(curosmode pick	     ss	       index	 ent
		 pt	   ptlist    pt1       len	 ht
		 httxt	   ang	     pttxt     ss-fclg	 ss-slclg
		 ss-wall   clgarea   fclglist  slclglist area_wall
		 arealist  slclgarea fclgarea  wallarea	 angprev
		 mlyr	   pperim    flpick
		)
      (set n nil)
    ) ;_ end of foreach
    (princ msg)
    (olderr)
    (princ)
  ) ;_ end of defun


  (setq curosmode (getvar "OSMODE"))
  (setvar "CMDECHO" 0)
  (setvar "OSMODE" 0)
  (setvar "EXPERT" 1)
  (regapp "wall_data")
  (setq	pick "Perimeter"
	mlyr nil
  ) ;_ end of setq
  (cond	((and (tblsearch "BLOCK" "PLN1") (tblsearch "BLOCK" "PLN1"))
	 (initget "First Second")
	 (setq flpick (getkword "\nFirst Floor/Second Floor:   "))
	)
	((tblsearch "BLOCK" "PLN1")
	 (setq flpick "First")
	)
	(T (setq flpick "First"))
  ) ;_ end of cond
  (while (or (= pick "Perimeter") (= pick "Height") (= pick "Slope"))
    (initget "Perimeter Height Slope Layers")
    (setq pick
	   (getkword
	     "\ndefine Perimeter wall / define plate Heights / define Slope ceilings / Layers / ENTER to calculate:   "
	   ) ;_ end of getkword
    ) ;_ end of setq
    (cond
      ((= pick "Perimeter")
       (command
	 "._REDRAW"
	 "._LAYER"
	 "OFF"
	 "*"
	 "ON"
	 "CXOTP__AWA____,W1*,M0__PI_T_____*,C0__PI_T____*"
	 "ON"
	 (if (= flpick "First")
	   "BX__P__AFL____"
	   "YX__P__AFL____"
	 ) ;_ end of if
	 "OFF"
	 (if (= flpick "First")
	   "C0__PI_T____?2,M0__PI_T_____2"
	   "C0__PI_T____?1,M0__PI_T_____1"
	 )
	 "M"
	 (if (= flpick "First")
	   "C0__PI_T_____1"
	   "C0__PI_T_____2"
	 ) ;_ end of if
	 "C"
	 "4"
	 ""
	 ""
       ) ;_ end of command
       (command	"._PLINE"
		(progn (setvar "CMDECHO" 1)
		       (setq pperim T
			     pick nil
		       ) ;_ end of setq
		       (getpoint "\nStart point:   ")
		) ;_ end of progn
       ) ;_ end of command
      )
      ((= pick "Height")
       (command
	 "._LAYER"
	 "OFF"
	 "*"
	 "ON"
	 "CXOTP__AWA____,W1*,M0__PI_T_____*,C0__PI_T____*"
	 "ON"
	 (if (= flpick "First")
	   "BX__P__AFL____"
	   "YX__P__AFL____"
	 ) ;_ end of if
	 "OFF"
	 (if (= flpick "First")
	   "C0__PI_T____?2,M0__PI_T_____2"
	   "C0__PI_T____?1,M0__PI_T_____1"
	 )
	 "M"
	 (if (= flpick "First")
	   "C0__PI_T_____1"
	   "C0__PI_T_____2"
	 ) ;_ end of if
	 "C"
	 "4"
	 ""
	 ""
       ) ;_ end of command
       (setq pt	    (getpoint
		      "\nStart point for plate height definition:   "
		    ) ;_ end of getpoint
	     ptlist (list pt)
       ) ;_ end of setq
       (while pt
	 (setq pt1 pt
	       pt  (getpoint pt1 "\nNext point:  ")
	 ) ;_ end of setq
	 (if pt
	   (progn
	     (grvecs (list 4 pt1 pt))
	     (setq len	   (distance pt1 pt)
		   ht	   (getdist "\nPlate height at this wall seqment:   "
			   ) ;_ end of getdist
		   httxt   (if ht
			     (rtos ht 4 0)
			   ) ;_ end of if
		   angprev (if ang
			     ang
			   ) ;_ end of if
		   ang	   (angle pt1 pt)
		   pttxt   (polar (polar pt1 ang (/ len 2))
				  (- ang (/ pi 2))
				  12
			   ) ;_ end of polar
		   ptlist  (cons pt ptlist)
	     ) ;_ end of setq
	     (if (and angprev (equal angprev ang))
	       (command
		 "._LAYER"
		 "M"
		 (if
		   (= flpick "First")
		    "C0__PI_T____D1"
		    "C0__PI_T____D2"
		 ) ;_ end of if
		 "C"
		 "4"
		 ""
		 ""
		 "._DONUT"
		 "0"
		 "6"
		 pt1
		 ""
	       ) ;_ end of command
	     ) ;_ end of if
	     (if httxt
	       (entmake
		 (list
		   '(0 . "TEXT")
		   (cons 8 (getvar "CLAYER"))
		   '(10 0 0 0)
		   '(40 . 8)
		   (cons 1 httxt)
		   (cons
		     50
		     (if
		       (and (> ang (/ pi 2)) (<= ang (* 3 (/ pi 2))))
			(- ang pi)
			ang
		     ) ;_ end of if
		   ) ;_ end of cons
		   (cons 7 (getvar "TEXTSTYLE"))
		   '(72 . 4)
		   (cons 11 pttxt)
		   (list -3 (list "wall_data" (cons 1040 (* len ht))))
		 ) ;_ end of list
	       ) ;_ end of entmake
	     ) ;_ end of if
	   ) ;_ end of progn
	 ) ;_ end of if
       ) ;_ end of while
      ) ;_ end of cond
      ((= pick "Slope")
       (command
	 "._REDRAW"
	 "._LAYER"
	 "OFF"
	 "*"
	 "ON"
	 "CXOTP__AWA____,W1*,M0__PI_T_____*,C0__PI_T____*"
	 "ON"
	 (if (= flpick "First")
	   "BX__P__AFL____"
	   "YX__P__AFL____"
	 ) ;_ end of if
	 "M"
	 (if (= flpick "First")
	   "M0__PI_T_____1"
	   "M0__PI_T_____2"
	 ) ;_ end of if
	 "OFF"
	 (if (= flpick "First")
	   "C0__PI_T____?2,M0__PI_T_____2"
	   "C0__PI_T____?1,M0__PI_T_____1"
	 )
	 "C"
	 "6"
	 ""
	 ""
       ) ;_ end of command
       (setq pt	    (getpoint
		      "\nStart point for slope ceiling definition:   "
		    ) ;_ end of getpoint
	     ptlist (list pt)
       ) ;_ end of setq
       (if pt
	 (progn	(while pt
		  (setq	pt1 pt
			pt  (getpoint pt1 "\nNext point:  ")
		  ) ;_ end of setq
		  (if pt
		    (progn
		      (grvecs (list 6 pt1 pt))
		      (setq ptlist (cons pt ptlist))
		    ) ;_ end of progn
		  ) ;_ end of if
		) ;_ end of while
		(entmake '((0 . "POLYLINE") (8 . "M0__PI_T______")))
		(foreach n (reverse ptlist)
		  (entmake (list '(0 . "VERTEX")
				 (cons 10 n)
			   ) ;_ end of list
		  ) ;_ end of entmake
		) ;_ end of foreach
		(entmake '((0 . "SEQEND")))
		(command "._REDRAW")
	 ) ;_ end of progn
       ) ;_ end of if
      )
      ((= pick "Layers")
       (setq mlyr T)
       (command
	 "._REDRAW"
	 "._LAYER"	      "OFF"		   "*"
	 "ON"		      "M0__PI_T_____*,C0__PI_T____*"
	 ""
	) ;_ end of command
      )
      (T nil)
    ) ;_ end of cond
  ) ;_ end of while
  (if (and (not pperim) (not mlyr))
    (progn
      (setq ss-fclg  (ssget "X" '((0 . "POLYLINE") (8 . "C0__PI_T_____*")))
	    ss-slclg (ssget "X" '((0 . "POLYLINE") (8 . "M0__PI_T_____*")))
	    ss-wall  (ssget "X" '((0 . "TEXT") (8 . "C0__PI_T_____*")))
      ) ;_ end of setq
      (foreach n (list ss-fclg ss-slclg)
	(if n
	  (progn (setq index (sslength n))
		 (while	(> index 0)
		   (setq index (- index 1)
			 ent   (ssname n index)
		   ) ;_ end of setq
		   (command "._AREA" "O" ent)
		   (setq clgarea (getvar "AREA"))
		   (cond ((= n ss-fclg)
			  (setq	fclglist (if fclglist
					   (cons clgarea fclglist)
					   (list clgarea)
					 ) ;_ end of if
			  ) ;_ end of setq
			 )
			 ((= n ss-slclg)
			  (setq	slclglist (if slclglist
					    (cons clgarea slclglist)
					    (list clgarea)
					  ) ;_ end of if
			  ) ;_ end of setq
			 )
		   ) ;_ end of cond
		 ) ;_ end of while
	  ) ;_ end of progn
	) ;_ end of if
      ) ;_ end of foreach
      (if ss-wall
	(progn (setq index (sslength ss-wall))
	       (while (> index 0)
		 (setq index	 (- index 1)
		       ent	 (ssname ss-wall index)
		       area_wall (cdr
				   (cadadr (assoc -3 (entget ent '("wall_data")))
				   ) ;_ end of cadadr
				 ) ;_ end of cdr
		       arealist	 (if arealist
				   (cons area_wall arealist)
				   (list area_wall)
				 ) ;_ end of if
		 ) ;_ end of setq
	       ) ;_ end of while
	) ;_ end of progn
      ) ;_ end of if
      (if slclglist
	(setq slclgarea (apply '+ slclglist))
      ) ;_ end of if
      (if fclglist
	(princ
	  (strcat "\nTotal Flat Ceiling Area = "
		  (setq
		    fclgarea (rtos (/ (if slclgarea
					(- (apply '+ fclglist) slclgarea)
					(apply '+ fclglist)
				      ) ;_ end of if
				      144.0
				   ) ;_ end of /
				   2
				   0
			     ) ;_ end of rtos
		  ) ;_ end of setq
		  " Sq. Ft.\n"
	  ) ;_ end of strcat
	) ;_ end of princ
      ) ;_ end of if
      (if slclgarea
	(princ
	  (strcat "\nTotal Sloped Ceiling Area = "
		  (setq slclgarea (rtos (/ slclgarea 144.0) 2 0))
		  " Sq. Ft.\n"
	  ) ;_ end of strcat
	) ;_ end of princ
      ) ;_ end of if
      (if arealist
	(princ
	  (strcat
	    "\nTotal Perimeter Wall Area = "
	    (setq wallarea (rtos (/ (apply '+ arealist) 144.0) 2 0))
	    " Sq. Ft."
	  ) ;_ end of strcat
	) ;_ end of princ
      ) ;_ end of if
      (if (or fclgarea slclgarea wallarea)
	(textscr)
      ) ;_ end of if
    ) ;_ end of progn
  ) ;_ end of if
  (setvar "EXPERT" 0)
  (setvar "OSMODE" curosmode)
  (princ)
) ;_ end of defun




