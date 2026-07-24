(defun c:fmat ()
  (setvar "CMDECHO" 0)
  (regapp "grp_data")
  (setq scl (getvar "USERI2"))
  (c:esd)
  (setvar "EXPERT" 1)
  (command "._LAYER"
	   "ON"
	   "W0NOP__ES*,W0NOP__M*,W0NOP__B*,TILE___OVERLAY"
	   "OFF"
	   "R0__P__AWA*"
	   ""
	   (command)
  ) ;_ end of command

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

  (setq	varlist	'(tile-countX  tile-countY  pt		 vcnt
		  ent-start    ppt	    add-lst	 sub-lst
		  curr-osmode  val	    tru-add-lst	 tru-sub-lst
		  ent-cp       ent	    entl	 ptlist
		  ss	       val	    tile-add-lst tile-sub-lst
		  pick	       cont-command tsize	 trot
		  bnam	       onam	    ent-table	 entl-table
		  grpnam       strt-pt	    entl-table	 index
		  grp-assoc    lst-type	    val-flrarea	 val-aflrarea
		  pick-sub     pick-hatch   xlist	 ylist
		 )
  ) ;_ end of setq

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

  (defun *error* (msg)
    (setvar "EXPERT" 0)
    (if	curr-osmode
      (setvar "ORTHOMODE" curr-osmode)
    ) ;_ end of if
    (foreach n varlist
      (set n nil)
    ) ;_ end of foreach
    (princ msg)
    (olderr)
    (princ)
  ) ;_ end of defun


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;Define layers
  (foreach n '("W0NOP__ES_____"	       "W0NOP__M______"
	       "W0NOP__B______"	       "G0HAP__AFL_M-E"
	       "TILE___OVERLAY"
	      )
    (if	(null (tblsearch "LAYER" n))
      (entmake (list '(0 . "LAYER")
		     '(100 . "AcDbSymbolTableRecord")
		     '(100 . "AcDbLayerTableRecord")
		     (cons 2 n)
		     '(70 . 0)
		     (cond ((= n "W0NOP__ES_____") '(62 . 7))
			   ((= n "W0NOP__M______") '(62 . 7))
			   ((= n "W0NOP__B______") '(62 . 2))
			   ((= n "G0HAP__AFL_M-E") '(62 . 86))
			   ((= n "TILE___OVERLAY") '(62 . 250))
		     ) ;_ end of cond
		     '(6 . "CONTINUOUS")
	       ) ;_ end of list
      ) ;_ end of entmake
    ) ;_ end of if
  ) ;_ end of foreach

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;  Define table block
  (if (or (null (tblsearch "BLOCK" "AREA_TABLE"))
	  (null (tblsearch "BLOCK" "INS_DISPLAY"))
      ) ;_ end of or
    (progn (entmake '((0 . "BLOCK")
		      (2 . "AREA_TABLE")
		      (70 . 2)
		      (10 0 0 0)
		      (8 . "W0NOP__ES_____")
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "ATTDEF")
		      (8 . "W0NOP__M______")
		      (10 0 0 0)
		      (40 . 0.125)
		      (1 . "0 SQ. FT.")
		      (7 . "SIMPLEX")
		      (72 . 4)
		      (11 0.0 -0.25 0.0)
		      (3 . "")
		      (2 . "AFLRAREA")
		      (70 . 8)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "ATTDEF")
		      (8 . "W0NOP__ES_____")
		      (10 0 0 0)
		      (40 . 0.125)
		      (1 . "0 SQ. FT.")
		      (7 . "SIMPLEX")
		      (72 . 4)
		      (11 0.0 -0.458333 0.0)
		      (3 . "")
		      (2 . "FLRAREA")
		      (70 . 8)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "ENDBLK")))
	   (entmake '((0 . "BLOCK")
		      (2 . "INS_DISPLAY")
		      (70 . 0)
		      (10 0 0 0)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "INSERT")
		      (8 . "W0NOP__M______")
		      (66 . 1)
		      (2 . "AREA_TABLE")
		      (10 0 0 0)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "ATTRIB")
		      (8 . "W0NOP__M______")
		      (10 0 0 0)
		      (40 . 0.125)
		      (1 . "0 SQ. FT.")
		      (7 . "SIMPLEX")
		      (72 . 4)
		      (11 0.0 -0.25 0.0)
		      (2 . "AFLRAREA")
		      (70 . 8)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "ATTRIB")
		      (8 . "W0NOP__ES_____")
		      (10 0 0 0)
		      (40 . 0.125)
		      (1 . "0 SQ. FT.")
		      (7 . "SIMPLEX")
		      (72 . 4)
		      (11 0.0 -0.458333 0.0)
		      (2 . "FLRAREA")
		      (70 . 8)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "SEQEND")))
	   (entmake '((0 . "ENDBLK")))
    ) ;_ end of progn
  ) ;_ end of if

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;  Define block for tile count
  (defun make_overlay ()
    (if	(null (tblsearch "BLOCK" bnam))
      (progn
	(entmake (list '(0 . "BLOCK")
		       (cons 2 bnam)
		       '(70 . 0)
		       '(10 0 0 0)
		       '(8 . "TILE___OVERLAY")
		 ) ;_ end of list
	) ;_ end of entmake
	(entmake
	  '((0 . "POLYLINE") (70 . 1) (8 . "TILE___OVERLAY"))
	) ;_ end of entmake
	(entmake '((0 . "VERTEX")
		   (8 . "TILE___OVERLAY")
		   (10 0 0 0)
		  )
	) ;_ end of entmake
	(entmake (list '(0 . "VERTEX")
		       '(8 . "TILE___OVERLAY")
		       (cons 10 (list tsize 0 0))
		 ) ;_ end of list
	) ;_ end of entmake
	(entmake (list '(0 . "VERTEX")
		       '(8 . "TILE___OVERLAY")
		       (cons 10 (list tsize (- tsize) 0))
		 ) ;_ end of list
	) ;_ end of entmake
	(entmake (list '(0 . "VERTEX")
		       '(8 . "TILE___OVERLAY")
		       (cons 10 (list 0 (- tsize) 0))
		 ) ;_ end of list
	) ;_ end of entmake
	(entmake '((0 . "SEQEND")))
	(entmake '((0 . "ENDBLK")))
      ) ;_ end of progn
    ) ;_ end of if
    (entmake
      (list '(0 . "BLOCK")
	    (cons 2 onam)
	    '(70 . 0)
	    (cons 10
		  (list	(* (fix (/ (/ ovly-wd 2) tsize)) tsize)
			(- (* (fix (/ (/ ovly-ht 2) tsize)) tsize))
			0
		  ) ;_ end of list
	    ) ;_ end of cons
	    '(8 . "TILE___OVERLAY")
      ) ;_ end of list
    ) ;_ end of entmake
    (setq tile-countX 0
	  tile-countY 0
    ) ;_ end of setq
    (while (< (* tile-countY tsize) ovly-ht)
      (while (< (* tile-countX tsize) ovly-wd)
	(entmake (list '(0 . "INSERT")
		       '(8 . "TILE___OVERLAY")
		       (cons 2 bnam)
		       (cons 10
			     (list (* tile-countX tsize)
				   (- (* tile-countY tsize))
				   0
			     ) ;_ end of list
		       ) ;_ end of cons
		 ) ;_ end of list
	) ;_ end of entmake
	(setq tile-countX (+ tile-countX 1))
      ) ;_ end of while
      (setq tile-countY	(+ tile-countY 1)
	    tile-countX	0
      ) ;_ end of setq
    ) ;_ end of while
    (entmake '((0 . "ENDBLK")))
  ) ;_ end of defun

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;  Define polyline border for area calculation and tile hatch
  (defun make_bndry ()
    (setq pt (getpoint "\nStart point:   "))
    (if	pt
      (progn
	(setq vcnt 1)
	(entmake
	  (list	'(0 . "CIRCLE")
		'(8 . "W0NOP__B______")
		(cons 10 pt)
		'(40 . 24)
	  ) ;_ end of list
	) ;_ end of entmake
	(setq ent-start (entlast))
	(entmake
	  (list	'(0 . "POLYLINE")
		'(8 . "W0NOP__B______")
		'(70 . 1)
	  ) ;_ end of list
	) ;_ end of entmake
	(while pt
	  (entmake (list '(0 . "VERTEX")
			 '(8 . "W0NOP__B______")
			 (cons 10 pt)
		   ) ;_ end of list
	  ) ;_ end of entmake
	  (setq	ppt pt
		pt  (getpoint pt "\nNext point:   ")
	  ) ;_ end of setq
	  (if pt
	    (progn (grvecs (list 2 ppt pt))
		   (setq vcnt (+ vcnt 1))
	    ) ;_ end of progn
	  ) ;_ end of if
	) ;_ end of while
	(entmake '((0 . "SEQEND")))
	(entdel ent-start)
	(redraw)
      ) ;_ end of progn
    ) ;_ end of if
  ) ;_ end of defun

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

  (defun list_area ()
    (if	(= pick-sub "Add")
      (setq add-lst (cons ent add-lst))
      (setq sub-lst (cons ent sub-lst))
    ) ;_ end of if
  ) ;_ end of defun

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

  (defun calc_lst (lst)
    (setq curr-osmode (getvar "OSMODE"))
    (setvar "OSMODE" 0)
    (foreach n lst
      (command "._AREA" "O" n)
      (setq val (getvar "AREA"))
      (cond ((= lst add-lst)
	     (setq tru-add-lst (cons val tru-add-lst))
	    )
	    ((= lst sub-lst)
	     (setq tru-sub-lst
		    (cons val tru-sub-lst)
	     ) ;_ end of setq
	    )
      ) ;_ end of cond
      (command "._OFFSET" "0.25" n off-pt "")
      (setq ent-cp (entlast)
	    ent	   ent-cp
      ) ;_ end of setq
      (while
	(/=
	  (cdr (assoc
		 0
		 (setq entl (entget (setq ent (entnext ent))))
	       ) ;_ end of assoc
	  ) ;_ end of cdr
	  "SEQEND"
	) ;_ end of /=
	 (setq ptlist
		(append ptlist (list (cdr (assoc 10 entl))))
	 ) ;_ end of setq
      ) ;_ end of while
      (foreach n ptlist
	(setq xlist
		    (cons (car n) xlist)
	      ylist
		    (cons (cadr n) ylist)
	) ;_ end of set
      ) ;_ end of foreach
      (setq ovly-wd (* (+ (- (apply 'max xlist) (apply 'min xlist))
			  (* 2 tsize)
		       ) ;_ end of +
		       2
		    ) ;_ end of *
	    ovly-ht (* (+ (- (apply 'max ylist) (apply 'min ylist))
			  (* 2 tsize)
		       ) ;_ end of +
		       2
		    ) ;_ end of *
      ) ;_ end of setq
      (make_overlay)
      (command "._ZOOM" "E")
      (command "._INSERT"
	       (strcat "*" onam)
	       strt-pt
	       ""
	       (angtos trot)
      ) ;_ end of command
      (cond ((= lst add-lst)
	     (setq ss		(ssget "CP" ptlist '((2 . "TILE*")))
		   val		(* tsize tsize (sslength ss))
		   tile-add-lst	(cons val tile-add-lst)
	     ) ;_ end of setq
	     (entdel ent-cp)
	    )
	    ((= lst sub-lst)
	     (setq ss		(ssget "WP" ptlist '((2 . "TILE*")))
		   val		(if ss
				  (* tsize tsize (sslength ss))
				  0
				) ;_ end of if
		   tile-sub-lst	(cons val tile-sub-lst)
	     ) ;_ end of setq
	    )
      ) ;_ end of cond
      (command "._ERASE" (ssget "X" '((2 . "TILE*"))) ent-cp "")
      (command "._ZOOM" "P")
      (setvar "OSMODE" curr-osmode)
      (setq ptlist nil)
    ) ;_ end of foreach
  ) ;_ end of defun

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

  (defun table_calc ()
    (entmod
      (subst
	(cons
	  1
	  (strcat
	    (rtos
	      (/ (- (apply '+ tru-add-lst) (apply '+ tru-sub-lst)) 144)
	      2
	      0
	    ) ;_ end of rtos
	    " SQ. FT."
	  ) ;_ end of strcat
	) ;_ end of cons
	(assoc 1 (setq entl (entget val-aflrarea)))
	entl
      ) ;_ end of subst
    ) ;_ end of entmod
    (entmod
      (subst
	(cons
	  1
	  (strcat
	    (rtos (/ (- (apply '+ tile-add-lst) (apply '+ tile-sub-lst))
		     144
		  ) ;_ end of /
		  2
		  0
	    ) ;_ end of rtos
	    " SQ. FT."
	  ) ;_ end of strcat
	) ;_ end of cons
	(assoc 1 (setq entl (entget val-flrarea)))
	entl
      ) ;_ end of subst
    ) ;_ end of entmod
    (entupd ent-table)
    (foreach n '(add-lst	 sub-lst	 tru-add-lst
		 tru-sub-lst	 tile-add-lst	 tile-sub-lst
		) ;_ end of add-lst
      (set n nil)
    ) ;_ end of foreach
  ) ;_ end of defun

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

  (defun add_data ()
    (setq off-pt  (progn (initget 1)
			 (getpoint "\nIndicate area:   ")
		  ) ;_ end of progn
	  strt-pt (progn (initget 1)
			 (getpoint "\nStart point for tile:   ")
		  ) ;_ end of progn
    ) ;_ end of setq
    (entmod
      (append
	entl-table
	(list (list -3
		    (list "grp_data"
			  (cons 1010 off-pt)
			  (cons 1010 strt-pt)
			  (cons 1040 tsize)
			  (cons 1040 trot)
		    ) ;_ end of list
	      ) ;_ end of list
	) ;_ end of list
      ) ;_ end of append
    ) ;_ end of entmod
  ) ;_ end of defun

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;  

  (defun term_funcs ()
    (if	add-lst
      (calc_lst add-lst)
    ) ;_ end of if
    (if	sub-lst
      (calc_lst sub-lst)
    ) ;_ end of if
    (setq xlist	nil
	  ylist	nil
    ) ;_ end of setq
    (table_calc)
  ) ;_ end of defun

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

  (setq	pick	 "Size"
	pick-sub T
	tsize	 12
	trot	 0
	bnam	 (strcat "tile" (rtos tsize 2 0))
	onam	 (strcat "ovly" (rtos tsize 2 0))
  ) ;_ end of setq
  (while pick
    (while (or (= pick "Size") (= pick "Angle"))
      (initget "New Exist Size Angle")
      (setq
	pick
	 (getkword
	   "\ndefine New area / add to Existing / set tile Size / set tile Angle   "
	 ) ;_ end of getkword
      ) ;_ end of setq
      (cond
	((or (= pick "New"))
	 (princ "\nLocate new calculation:   ")
	 (command "._INSERT"
		  "INS_DISPLAY"
		  "SCALE"
		  scl
		  pause
		  "0"
		  "._EXPLODE"
		  (entlast)
		  (command)
	 ) ;_ end of command
	 (setq ent-table  (entlast)
	       entl-table (entget ent-table)
	       grpnam	  (cdr (assoc 5 entl-table))
	 ) ;_ end of setq
	 (add_data)
	)
	((= pick "Exist")
	 (while
	   (or (null (setq ent-table
			    (car
			      (entsel "\nIndicate existing table:   ")
			    ) ;_ end of car
		     ) ;_ end of setq
	       ) ;_ end of null
	       (null (wcmatch (cdr (assoc 0
					  (setq	entl-table
						 (entget ent-table '("grp_data"))
					  ) ;_ end of setq
				   ) ;_ end of assoc
			      ) ;_ end of cdr
			      "INSERT"
		     ) ;_ end of wcmatch
	       ) ;_ end of null
	       (null (wcmatch (cdr (assoc 2 entl-table)) "AREA_TABLE"))
	   ) ;_ end of or
	    (princ "\nNo table selected")
	 ) ;_ end of while
	 (setq grpnam (cdr (assoc 5 entl-table)))
	 (if (assoc -3 entl-table)
	   (setq off-pt	 (cdr (nth 1 (cadr (assoc -3 entl-table))))
		 strt-pt (cdr (nth 2 (cadr (assoc -3 entl-table))))
		 tsize	 (cdr (nth 3 (cadr (assoc -3 entl-table))))
		 trot	 (cdr (nth 4 (cadr (assoc -3 entl-table))))
		 bnam	 (strcat "tile" (rtos tsize 2 0))
		 onam	 (strcat "ovly" (rtos tsize 2 0))
		 ss	 (ssget "X" '((0 . "POLYLINE") (-3 ("grp_data"))))
	   ) ;_ end of setq
	   (add_data)
	 ) ;_ end of if
	 (if ss
	   (progn
	     (setq index (sslength ss))
	     (while (> index 0)
	       (setq index     (- index 1)
		     ent       (ssname ss index)
		     entl      (entget ent '("grp_data"))
		     grp-assoc (cdr (assoc 1005 (cdadr (assoc -3 entl))))
		     lst-type  (cdr (assoc 1000 (cdadr (assoc -3 entl))))
	       ) ;_ end of setq
	       (cond ((and (= grp-assoc grpnam) (= lst-type "Add"))
		      (setq add-lst (cons ent add-lst))
		     )
		     ((and (= grp-assoc grpnam) (= lst-type "Subtract"))
		      (setq sub-lst (cons ent sub-lst))
		     )
		     (T nil)
	       ) ;_ end of cond
	     ) ;_ end of while
	   ) ;_ end of progn
	 ) ;_ end of if
	)
	((= pick "Size")
	 (setq tsize (getdist "\nTile size:   ")
	       bnam  (strcat "tile" (rtos tsize 2 0))
	       onam  (strcat "ovly" (rtos tsize 2 0))
	 ) ;_ end of setq
	)
	((= pick "Angle")
	 (setq trot (getangle "\nPattern angle:   "))
	)
	(T (setq pick-sub nil))
      ) ;_ end of cond
    ) ;_ end of while
    (if	pick
      (setq val-flrarea
			 (setq ent (entnext ent-table))
	    val-aflrarea
			 (entnext ent)
	    pick-sub	 (if (or (= pick "New") (= pick "Exist"))
			   T
			 ) ;_ end of if
      ) ;_ end of setq
    ) ;_ end of if
    (while pick-sub
      (initget "Add Subtract")
      (setq pick-sub (getkword "\nAdd/Subtract   "))
      (cond ((or (= pick-sub "Add") (= pick-sub "Subtract"))
	     (make_bndry)
	     (if (> vcnt 2)
	       (progn
		 (setq
		   ent	(entlast)
		   entl	(entget ent)
		 ) ;_ end of setq
		 (entmod
		   (append
		     entl
		     (list
		       (list
			 -3
			 (list "grp_data"
			       (cons 1000 pick-sub)
			       (cons 1005 grpnam)
			 ) ;_ end of list
		       ) ;_ end of list
		     ) ;_ end of list
		   ) ;_ end of append
		 ) ;_ end of entmod
		 (list_area)
	       ) ;_ end of progn
	       (progn (alert "Boundary not complete")
		      (if (/= (cdr (assoc 70 (entget (entlast)))) 1)
			(entdel (entlast))
		      ) ;_ end of if
	       ) ;_ end of progn
	     ) ;_ end of if
	     (setq vcnt nil)
	    )
	    (T
	     (term_funcs)
	     (setq add-lst nil
		   sub-lst nil
		   pick-sub nil
		   pick	"Size"
	     ) ;_ end of setq
	    )
      ) ;_ end of cond
    ) ;_ end of while
  ) ;_ end of while

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

  (command "._LAYER" "ON" "R0__P__AWA____" "")
  (foreach n varlist (set n nil))
  (setvar "EXPERT" 0)
  (princ)
) ;_ end of defun
