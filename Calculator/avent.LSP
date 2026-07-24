;;;AVENT-attic ventilation calculator and editor
;;;Scott E. Burke  8-16-02

(defun c:avent ()
  (setvar "CMDECHO" 0)
  (getscale)
  (regapp "assoc_data")
  (regapp "prop_data")
  (regapp "req_data")
  (setq	varlist	'(varlist	  ss		  lst
		  prop_ridge	  prop_hawk	  prop_soffit
		  prop_hip-ridge  index		  pt
		  startmark	  ptlist	  ptp
		  pt1		  pt2		  ang
		  ent		  entl		  attype
		  attval	  entl-atticarea  val-atticarea
		  entl-exhaustarea		  val-exhaustarea
		  entl-intakearea val-intakearea  entl-ventarea
		  entl-percentridge		  entl-percentsoffit
		  entl-totalvent  val-ventarea	  val-percentridge
		  val-percentsoffit		  index-sstype
		  ent-type	  ent-list	  ent-recalc
		  ent-venttable	  ent-hand	  ss-area
		  ss-ridge	  ss-soffit	  ss-hawk
		  ss-hawk-e	  ss-hip-ridge	  sslist
		  sstype	  attarea	  list-area
		  ridgearea	  list-exhaust	  hipridgearea
		  len		  soffitarea	  list-intake
		  hawkarea	  exhawkarea	  pick
		  prop_ridge	  prop_hip-ridge  prop_hawk
		  prop_soffit	  newprops	  entl-table
		  ent-venttable	  id-table	  entl-ratio
		  val-ratio	  reapp		  comp_props
		  assoc_props	  ins_table	  make_area
		  ins_ridge	  ins_hip-ridge	  ins_hawk
		  ins_hawk-e	  add_soffit	  assoc_req
		  prop_req	  assoc_ent	  get_vals
		  table_calc	  make_list	  recalc
		 )
  ) ;_ end of setq

;;;  Error handler
  (defun *error* (msg)
    (foreach n varlist (set n nil))
    (princ msg)
    (olderr)
    (princ)
  ) ;_ end of defun

;;;Define layers
  (foreach n '("Y0ARR__ARF____"	       "R0__R__ARFVTHR"
	       "R0__R__ARFVTH_"	       "R0__R__ARFVTG_"
	       "M0__R__ARFVTH_"	       "RSTTR__ARFVT__"
	       "WSTTR__ARFVT__"
	      )
    (if	(null (tblsearch "LAYER" n))
      (entmake (list '(0 . "LAYER")
		     '(100 . "AcDbSymbolTableRecord")
		     '(100 . "AcDbLayerTableRecord")
		     (cons 2 n)
		     '(70 . 0)
		     (cond ((= n "Y0ARR__ARF____") '(62 . 2))
			   ((= n "R0__R__ARFVTHR") '(62 . 1))
			   ((= n "R0__R__ARFVTH_") '(62 . 1))
			   ((= n "R0__R__ARFVTG_") '(62 . 30))
			   ((= n "M0__R__ARFVTH_") '(62 . 191))
			   ((= n "RSTTR__ARFVT__") '(62 . 1))
			   ((= n "WSTTR__ARFVT__") '(62 . 7))
		     ) ;_ end of cond
		     '(6 . "CONTINUOUS")
	       ) ;_ end of list
      ) ;_ end of entmake
    ) ;_ end of if
  ) ;_ end of foreach

;;;Define blocks
  (foreach n '("RIDGEVENT"	 "HIP-RIDGEVENT"   "AIRHAWK"
	       "AIRHAWK-E"	 "GABLEVENT"	   "VENTTABLE"
	      )
    (if	(null (tblsearch "BLOCK" n))
      (progn
	(entmake
	  (list	'(0 . "BLOCK")
		(cons 2 n)
		(if (= n "VENTTABLE")
		  '(70 . 2)
		  '(70 . 0)
		) ;_ end of if
		'(10 0 0 0)
		(cond ((= n "RIDGEVENT") '(8 . "R0__R__ARFVTHR"))
		      ((= n "HIP-RIDGEVENT") '(8 . "R0__R__ARFVTHR"))
		      ((= n "AIRHAWK") '(8 . "R0__R__ARFVTH_"))
		      ((= n "AIRHAWK-E") '(8 . "R0__R__ARFVTH_"))
		      ((= n "GABLEVENT") '(8 . "R0__R__ARFVTG_"))
		      ((= n "VENTTABLE") '(8 . "RSTTR__ARFVT__"))
		) ;_ end of cond
	  ) ;_ end of list
	) ;_ end of entmake
	(cond
	  ((= n "RIDGEVENT")
	   (entmake
	     '((0 . "POLYLINE") (8 . "R0__R__ARFVTHR") (62 . 30))
	   ) ;_ end of entmake
	   (entmake '((0 . "VERTEX")
		      (8 . "R0__R__ARFVTHR")
		      (10 48 0 0)
		      (40 . 6)
		      (41 . 6)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "VERTEX")
		      (8 . "R0__R__ARFVTHR")
		      (10 96 0 0)
		      (40 . 6)
		      (41 . 6)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "SEQEND")))
	   (entmake '((0 . "POLYLINE") (8 . "R0__R__ARFVTHR") (70 . 1))
	   ) ;_ end of entmake
	   (entmake '((0 . "VERTEX")
		      (8 . "R0__R__ARFVTHR")
		      (10 48 -3 0)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "VERTEX")
		      (8 . "R0__R__ARFVTHR")
		      (10 96 -3 0)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "VERTEX")
		      (8 . "R0__R__ARFVTHR")
		      (10 96 3 0)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "VERTEX")
		      (8 . "R0__R__ARFVTHR")
		      (10 48 3 0)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "SEQEND")))
	  )
	  ((= n "HIP-RIDGEVENT")
	   (entmake
	     '((0 . "POLYLINE") (8 . "R0__R__ARFVTHR") (62 . 30))
	   ) ;_ end of entmake
	   (entmake '((0 . "VERTEX")
		      (8 . "R0__R__ARFVTHR")
		      (10 48 0 0)
		      (40 . 4)
		      (41 . 4)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "VERTEX")
		      (8 . "R0__R__ARFVTHR")
		      (10 96 0 0)
		      (40 . 4)
		      (41 . 4)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "SEQEND")))
	   (entmake '((0 . "POLYLINE") (8 . "R0__R__ARFVTHR") (70 . 1))
	   ) ;_ end of entmake
	   (entmake '((0 . "VERTEX")
		      (8 . "R0__R__ARFVTHR")
		      (10 48 -2 0)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "VERTEX")
		      (8 . "R0__R__ARFVTHR")
		      (10 96 -2 0)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "VERTEX")
		      (8 . "R0__R__ARFVTHR")
		      (10 96 2 0)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "VERTEX")
		      (8 . "R0__R__ARFVTHR")
		      (10 48 2 0)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "SEQEND")))
	  )
	  ((= n "GABLEVENT")
	   (entmake
	     '((0 . "POLYLINE") (8 . "R0__R__ARFVTG_"))
	   ) ;_ end of entmake
	   (entmake '((0 . "VERTEX")
		      (8 . "R0__R__ARFVTG_")
		      (10 1 -12 0)
		      (40 . 2)
		      (41 . 2)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "VERTEX")
		      (8 . "R0__R__ARFVTG_")
		      (10 1 12 0)
		      (40 . 2)
		      (41 . 2)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "SEQEND")))
	  )
	  ((= n "AIRHAWK")
	   (entmake
	     '((0 . "POLYLINE")
	       (8 . "R0__R__ARFVTH_")
	       (62 . 191)
	       (70 . 1)
	      )
	   ) ;_ end of entmake
	   (entmake '((0 . "VERTEX")
		      (8 . "R0__R__ARFVTH_")
		      (10 -3 0 0)
		      (40 . 6)
		      (41 . 6)
		      (42 . 1)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "VERTEX")
		      (8 . "R0__R__ARFVTH_")
		      (10 3 0 0)
		      (40 . 6)
		      (41 . 6)
		      (42 . 1)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "SEQEND")))
	   (entmake
	     '((0 . "CIRCLE")
	       (8 . "R0__R__ARFVTH_")
	       (10 0 0 0)
	       (40 . 6)
	      )
	   ) ;_ end of entmake
	  )
	  ((= n "AIRHAWK-E")
	   (entmake
	     '((0 . "POLYLINE")
	       (8 . "R0__R__ARFVTH_")
	       (62 . 30)
	       (70 . 1)
	      )
	   ) ;_ end of entmake
	   (entmake '((0 . "VERTEX")
		      (8 . "R0__R__ARFVTH_")
		      (10 -3 0 0)
		      (40 . 6)
		      (41 . 6)
		      (42 . 1)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "VERTEX")
		      (8 . "R0__R__ARFVTH_")
		      (10 3 0 0)
		      (40 . 6)
		      (41 . 6)
		      (42 . 1)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "SEQEND")))
	   (entmake
	     '((0 . "CIRCLE")
	       (8 . "R0__R__ARFVTH_")
	       (10 0 0 0)
	       (40 . 6)
	      )
	   ) ;_ end of entmake
	  )
	  ((= n "VENTTABLE")
	   (entmake '((0 . "POLYLINE") (8 . "RSTTR__ARFVT__") (70 . 1))
	   ) ;_ end of entmake
	   (entmake '((0 . "VERTEX")
		      (8 . "RSTTR__ARFVT__")
		      (10 0.0 -1.70833 0.0)
		      (40 . 0.0416667)
		      (41 . 0.0416667)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "VERTEX")
		      (8 . "RSTTR__ARFVT__")
		      (10 0.0 0.0 0.0)
		      (40 . 0.0416667)
		      (41 . 0.0416667)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "VERTEX")
		      (8 . "RSTTR__ARFVT__")
		      (10 3.91667 0.0 0.0)
		      (40 . 0.0416667)
		      (41 . 0.0416667)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "VERTEX")
		      (8 . "RSTTR__ARFVT__")
		      (10 3.91667 -1.70833 0.0)
		      (40 . 0.0416667)
		      (41 . 0.0416667)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "SEQEND")))
	   (entmake '((0 . "LINE")
		      (8 . "RSTTR__ARFVT__")
		      (10 0.0 -0.5 0.0)
		      (11 3.91667 -0.5 0.0)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "LINE")
		      (8 . "RSTTR__ARFVT__")
		      (10 2.0625 -0.5 0.0)
		      (11 2.0625 0.0 0.0)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "LINE")
		      (8 . "RSTTR__ARFVT__")
		      (10 3.91667 -0.3125 0.0)
		      (11 2.0625 -0.3125 0.0)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "LINE")
		      (8 . "RSTTR__ARFVT__")
		      (10 0.0 -0.833333 0.0)
		      (11 3.91667 -0.833333 0.0)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "LINE")
		      (8 . "WSTTR__ARFVT__")
		      (10 0.0 -0.666667 0.0)
		      (11 3.91667 -0.666667 0.0)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "LINE")
		      (8 . "WSTTR__ARFVT__")
		      (10 0.0 -1.04167 0.0)
		      (11 3.91667 -1.04167 0.0)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "LINE")
		      (8 . "WSTTR__ARFVT__")
		      (10 0.0 -1.20833 0.0)
		      (11 3.91667 -1.20833 0.0)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "LINE")
		      (8 . "WSTTR__ARFVT__")
		      (10 0.0 -1.375 0.0)
		      (11 3.91667 -1.375 0.0)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "LINE")
		      (8 . "WSTTR__ARFVT__")
		      (10 0.0 -1.54167 0.0)
		      (11 3.91667 -1.54167 0.0)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "TEXT")
		      (8 . "RSTTR__ARFVT__")
		      (10 0 0 0)
		      (40 . 0.125)
		      (1 . "ATTIC VENTILATION")
		      (7 . "SIMPLEX")
		      (72 . 0)
		      (11 0.0625 -0.15625 0.0)
		      (73 . 2)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "TEXT")
		      (8 . "RSTTR__ARFVT__")
		      (10 0 0 0)
		      (40 . 0.125)
		      (1 . "CALCULATIONS")
		      (7 . "SIMPLEX")
		      (72 . 0)
		      (11 0.245909 -0.34375 0.0)
		      (73 . 2)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "TEXT")
		      (8 . "WSTTR__ARFVT__")
		      (10 0 0 0)
		      (40 . 0.0833333)
		      (1 . "APPLIES TO:")
		      (7 . "SIMPLEX")
		      (72 . 0)
		      (73 . 2)
		      (11 2.10853 -0.10907 0.0)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "TEXT")
		      (8 . "WSTTR__ARFVT__")
		      (10 0 0 0)
		      (40 . 0.0833333)
		      (1 . "RATIO USED:")
		      (7 . "SIMPLEX")
		      (72 . 0)
		      (73 . 2)
		      (11 2.10853 -0.406052 0.0)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "TEXT")
		      (8 . "WSTTR__ARFVT__")
		      (10 0 0 0)
		      (40 . 0.0833333)
		      (1 . "ATTIC AREA")
		      (7 . "SIMPLEX")
		      (72 . 0)
		      (73 . 2)
		      (11 0.0625 -0.583333 0.0)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "TEXT")
		      (8 . "WSTTR__ARFVT__")
		      (10 0 0 0)
		      (40 . 0.0833333)
		      (1 . "VENTILATION AREA REQUIRED")
		      (7 . "SIMPLEX")
		      (72 . 0)
		      (73 . 2)
		      (11 0.0625 -0.75 0.0)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "TEXT")
		      (8 . "WSTTR__ARFVT__")
		      (10 0 0 0)
		      (40 . 0.0833333)
		      (1 . "INTAKE VENT AREA")
		      (7 . "SIMPLEX")
		      (72 . 0)
		      (73 . 2)
		      (11 0.0625 -0.958333 0.0)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "TEXT")
		      (8 . "WSTTR__ARFVT__")
		      (10 0 0 0)
		      (40 . 0.0833333)
		      (1 . "PERCENT OF REQUIRED")
		      (7 . "SIMPLEX")
		      (72 . 0)
		      (73 . 2)
		      (11 0.0625 -1.125 0.0)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "TEXT")
		      (8 . "WSTTR__ARFVT__")
		      (10 0 0 0)
		      (40 . 0.0833333)
		      (1 . "EXHAUST VENT AREA")
		      (7 . "SIMPLEX")
		      (72 . 0)
		      (73 . 2)
		      (11 0.0625 -1.29167 0.0)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "TEXT")
		      (8 . "WSTTR__ARFVT__")
		      (10 0 0 0)
		      (40 . 0.0833333)
		      (1 . "PERCENT OF REQUIRED")
		      (7 . "SIMPLEX")
		      (72 . 0)
		      (73 . 2)
		      (11 0.0625 -1.45833 0.0)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "TEXT")
		      (8 . "WSTTR__ARFVT__")
		      (10 0 0 0)
		      (40 . 0.0833333)
		      (1 . "TOTAL")
		      (7 . "SIMPLEX")
		      (72 . 0)
		      (73 . 2)
		      (11 0.0625 -1.625 0.0)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "ATTDEF")
		      (8 . "WSTTR__ARFVT__")
		      (10 0 0 0)
		      (40 . 0.0833333)
		      (1 . "TOTAL")
		      (7 . "SIMPLEX")
		      (72 . 0)
		      (11 3.03098 -0.10907 0.0)
		      (3 . "Applies to which area? - Line 1")
		      (2 . "AREADESC1")
		      (70 . 0)
		      (74 . 2)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "ATTDEF")
		      (8 . "WSTTR__ARFVT__")
		      (10 0 0 0)
		      (40 . 0.0833333)
		      (1 . "ATTIC")
		      (7 . "SIMPLEX")
		      (72 . 0)
		      (11 3.03098 -0.23407 0.0)
		      (3 . "Applies to which area? - Line 2")
		      (2 . "AREADESC2")
		      (70 . 0)
		      (74 . 2)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "ATTDEF")
		      (8 . "WSTTR__ARFVT__")
		      (10 0 0 0)
		      (40 . 0.0833333)
		      (1 . "1/300")
		      (7 . "SIMPLEX")
		      (72 . 0)
		      (11 3.03098 -0.406052 0.0)
		      (3 . "")
		      (2 . "RATIO")
		      (70 . 8)
		      (74 . 2)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "ATTDEF")
		      (8 . "WSTTR__ARFVT__")
		      (10 0 0 0)
		      (40 . 0.0833333)
		      (1 . "0.00 SQ. FT.")
		      (7 . "SIMPLEX")
		      (72 . 2)
		      (11 3.85417 -0.583333 0.0)
		      (3 . "")
		      (2 . "ATTICAREA")
		      (70 . 8)
		      (74 . 2)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "ATTDEF")
		      (8 . "WSTTR__ARFVT__")
		      (10 0 0 0)
		      (40 . 0.0833333)
		      (1 . "0.00 SQ. FT.")
		      (7 . "SIMPLEX")
		      (72 . 2)
		      (11 3.85417 -0.75 0.0)
		      (3 . "")
		      (2 . "VENTAREA")
		      (70 . 8)
		      (74 . 2)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "ATTDEF")
		      (8 . "WSTTR__ARFVT__")
		      (10 0 0 0)
		      (40 . 0.0833333)
		      (1 . "0.00 SQ. FT.")
		      (7 . "SIMPLEX")
		      (72 . 2)
		      (11 3.85417 -0.958333 0.0)
		      (3 . "")
		      (2 . "INTAKEAREA")
		      (70 . 8)
		      (74 . 2)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "ATTDEF")
		      (8 . "WSTTR__ARFVT__")
		      (10 0 0 0)
		      (40 . 0.0833333)
		      (1 . "0.00 %")
		      (7 . "SIMPLEX")
		      (72 . 2)
		      (11 3.85417 -1.125 0.0)
		      (3 . "")
		      (2 . "PERCENTINTAKE")
		      (70 . 8)
		      (74 . 2)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "ATTDEF")
		      (8 . "WSTTR__ARFVT__")
		      (10 0 0 0)
		      (40 . 0.0833333)
		      (1 . "0.00 SQ. FT.")
		      (7 . "SIMPLEX")
		      (72 . 2)
		      (11 3.85417 -1.29167 0.0)
		      (3 . "")
		      (2 . "EXHAUSTAREA")
		      (70 . 8)
		      (74 . 2)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "ATTDEF")
		      (8 . "WSTTR__ARFVT__")
		      (10 0 0 0)
		      (40 . 0.0833333)
		      (1 . "0.00 %")
		      (7 . "SIMPLEX")
		      (72 . 2)
		      (11 3.85417 -1.45833 0.0)
		      (3 . "")
		      (2 . "PERCENTEXHAUST")
		      (70 . 8)
		      (74 . 2)
		     )
	   ) ;_ end of entmake
	   (entmake '((0 . "ATTDEF")
		      (8 . "WSTTR__ARFVT__")
		      (10 0 0 0)
		      (40 . 0.0833333)
		      (1 . "0.00 %")
		      (7 . "SIMPLEX")
		      (72 . 2)
		      (11 3.85417 -1.625 0.0)
		      (3 . "")
		      (2 . "TOTALVENT")
		      (70 . 8)
		      (74 . 2)
		     )
	   ) ;_ end of entmake
	  )
	) ;_ end of cond
	(entmake '((0 . "ENDBLK")))
      ) ;_ end of progn
    ) ;_ end of if
  ) ;_ end of foreach

;;;  Functions
  (defun comp_props ()
    (setq ss (ssget "X" '((2 . "VENTTABLE"))))
    (if
      (and ss
	   (setq
	     lst (cdadr (assoc -3 (entget (ssname ss 0) '("prop_data"))))
	   ) ;_ end of setq
	   (null newprops)
      ) ;_ end of and
       (setq prop_ridge	    (cdr (nth 0 lst))
	     prop_hawk	    (cdr (nth 1 lst))
	     prop_soffit    (cdr (nth 2 lst))
	     prop_hip-ridge (cdr (nth 3 lst))
	     prop_gable	    (cdr (nth 4 lst))
       ) ;_ end of setq
       (if (null newprops)
	 (setq prop_ridge
		20.0
	       prop_hawk 35.0
	       prop_soffit
		5.0
	       prop_hip-ridge
		10.0
	       prop_gable
		100.0
	 ) ;_ end of setq
       ) ;_ end of if
    ) ;_ end of if
  ) ;_ end of defun
  (defun assoc_props ()
    (setq ss (ssget "X" '((2 . "VENTTABLE"))))
    (if	ss
      (progn
	(setq index (sslength ss))
	(while (> index 0)
	  (setq index (- index 1))
	  (entmod (append (list	(list -3
				      (list "prop_data"
					    (cons 1040 prop_ridge)
					    (cons 1040 prop_hawk)
					    (cons 1040 prop_soffit)
					    (cons 1040 prop_hip-ridge)
					    (cons 1040 prop_gable)
				      ) ;_ end of list
				) ;_ end of list
			  ) ;_ end of list
			  (entget (ssname ss index))
		  ) ;_ end of append
	  ) ;_ end of entmod
	) ;_ end of while
      ) ;_ end of progn
    ) ;_ end of if
  ) ;_ end of defun
  (defun assoc_req ()
    (princ
      "\nSelect ventilation tables to apply new requirments"
    ) ;_ end of princ
    (setq ss (ssget '((2 . "VENTTABLE"))))
    (if	ss
      (progn
	(setq index (sslength ss))
	(while (> index 0)
	  (setq index (- index 1))
	  (entmod (append (list	(list -3
				      (list "req_data"
					    (cons 1040 prop_req)
				      ) ;_ end of list
				) ;_ end of list
			  ) ;_ end of list
			  (entget (ssname ss index))
		  ) ;_ end of append
	  ) ;_ end of entmod
	) ;_ end of while
      ) ;_ end of progn
      (princ "\nNo ventilation tables selected")
    ) ;_ end of if
  ) ;_ end of defun
  (defun ins_table ()
    (princ "\nLocate table:   ")
    (command "._INSERT"
	     "VENTTABLE"
	     "SCALE"
	     getscl
	     pause
	     "0"
	     (getstring "\nApplies to which area? - Line 1 <TOTAL>:   ")
	     (getstring "\nApplies to which area? - Line 2 <ATTIC>:   ")
    ) ;_ end of command
  ) ;_ end of defun
  (defun make_area (/ ptlist)
    (command "._LAYER" "ON" "Y0ARR__ARF____" "")
    (setq pt	    (getpoint "\nStart point:   ")
	  startmark (progn (entmake (list '(0 . "CIRCLE")
					  '(8 . "Y0ARR__ARF____")
					  (cons 10 pt)
					  (cons 40 (* (/ 36.0 48.0) getscl))
				    ) ;_ end of list
			   ) ;_ end of entmake
			   (cdr (assoc -1 (entget (entlast))))
		    ) ;_ end of progn
    ) ;_ end of setq
    (while pt
      (setq ptlist (if ptlist
		     (append (list pt) ptlist)
		     (list pt)
		   ) ;_ end of if
	    ptp	   pt
	    pt	   (getpoint ptp "\nNext point:   ")
      ) ;_ end of setq
      (if pt
	(grvecs (list '2 ptp pt))
      ) ;_ end of if
    ) ;_ end of while
    (entmake '((0 . "POLYLINE") (8 . "Y0ARR__ARF____")))
    (foreach n ptlist
      (entmake (list '(0 . "VERTEX") (cons 10 n)))
    ) ;_ end of foreach
    (entmake '((0 . "SEQEND")))
    (entdel startmark)
    (assoc_ent)
    (recalc)
    (command "._REDRAW")
  ) ;_ end of defun
  (defun ins_ridge ()
    (princ "\nLocate ridge vent:   ")
    (command "._INSERT" "RIDGEVENT" "SCALE" "1" pause pause)
    (assoc_ent)
    (recalc)
  ) ;_ end of defun
  (defun ins_hip-ridge ()
    (princ "\nLocate ridge vent:   ")
    (command "._INSERT" "HIP-RIDGEVENT" "SCALE" "1" pause pause)
    (assoc_ent)
    (recalc)
  ) ;_ end of defun
  (defun ins_gable ()
    (princ "\nLocate gable vent:   ")
    (command "._INSERT" "GABLEVENT" "SCALE" "1" pause pause)
    (assoc_ent)
    (recalc)
  ) ;_ end of defun
  (defun ins_hawk ()
    (princ "\nLocate airhawk:   ")
    (command "._INSERT" "AIRHAWK" "SCALE" "1" pause "0")
    (assoc_ent)
    (recalc)
  ) ;_ end of defun
  (defun ins_hawk-e ()
    (princ "\nLocate airhawk:   ")
    (command "._INSERT" "AIRHAWK-E" "SCALE" "1" pause "0")
    (assoc_ent)
    (recalc)
  ) ;_ end of defun
  (defun add_soffit ()
    (setq pt1 (getpoint "\nFrom point:   ")
	  pt2 (getpoint pt1 "\nTo point:   ")
	  ang (- (angle pt1 pt2) (/ pi 2))
	  pt1 (polar pt1 ang 3)
	  pt2 (polar pt2 ang 3)
    ) ;_ end of setq
    (entmake '((0 . "POLYLINE") (8 . "M0__R__ARFVTH_")))
    (entmake (list '(0 . "VERTEX")
		   '(8 . "M0__R__ARFVTH_")
		   (cons 10 pt1)
		   '(40 . 4)
		   '(41 . 4)
	     ) ;_ end of list
    ) ;_ end of entmake
    (entmake (list '(0 . "VERTEX")
		   '(8 . "M0__R__ARFVTH_")
		   (cons 10 pt2)
		   '(40 . 4)
		   '(41 . 4)
	     ) ;_ end of list
    ) ;_ end of entmake
    (entmake '((0 . "SEQEND")))
    (assoc_ent)
    (recalc)
  ) ;_ end of defun
  (defun assoc_ent ()
    (entmod
      (append (list (list -3 (list "assoc_data" (cons 1005 id-table))))
	      (if reapp
		entl
		(entget (entlast))
	      ) ;_ end of if
      ) ;_ end of append
    ) ;_ end of entmod
  ) ;_ end of defun
  (defun get_vals ()
    (setq ent ent-venttable
	  ent (entnext ent)
    ) ;_ end of setq
    (while (and	ent
		(= (cdr	(assoc 0 (setq entl (entget ent)))
		   ) ;_ end of cdr
		   "ATTRIB"
		) ;_ end of =
	   ) ;_ end of and
      (setq attype (cdr (assoc 2 entl))
	    attval (atof (cdr (assoc 1 entl)))
      ) ;_ end of setq
      (cond ((= attype "RATIO")
	      (setq entl-ratio entl
		    val-ratio  attval
	      ) ;_ end of setq
	    )
	    ((= attype "ATTICAREA")
	     (setq entl-atticarea entl
		   val-atticarea  attval
	     ) ;_ end of setq
	    )
	    ((= attype "INTAKEAREA")
	     (setq entl-intakearea entl
		   val-intakearea  attval
	     ) ;_ end of setq
	    )
	    ((= attype "EXHAUSTAREA")
	     (setq entl-exhaustarea entl
		   val-exhaustarea  attval
	     ) ;_ end of setq
	    )
	    ((= attype "VENTAREA") (setq entl-ventarea entl))
	    ((= attype "PERCENTINTAKE") (setq entl-percentintake entl))
	    ((= attype "PERCENTEXHAUST")
	     (setq entl-percentexhaust entl)
	    )
	    ((= attype "TOTALVENT") (setq entl-totalvent entl))
	    (T nil)
      ) ;_ end of cond
      (setq ent (entnext ent))
    ) ;_ end of while
  ) ;_ end of defun
  (defun table_calc ()
    (setq val-ratio          (strcat "1/" (rtos prop_req 2 0))
          val-atticarea	     (if list-area
			       (/ (apply '+ list-area) 144.0)
			       0
			     ) ;_ end of if
	  val-exhaustarea    (if list-exhaust
			       (/ (apply '+ list-exhaust) 144.0)
			       0
			     ) ;_ end of if
	  val-intakearea     (if list-intake
			       (/ (apply '+ list-intake) 144.0)
			       0
			     ) ;_ end of if
	  val-ventarea	     (/ val-atticarea prop_req)
	  val-percentintake  (if (> val-ventarea 0)
			       (* (/ val-intakearea val-ventarea) 100)
			       0
			     ) ;_ end of if
	  val-percentexhaust (if (> val-ventarea 0)
			       (* (/ val-exhaustarea val-ventarea) 100)
			       0
			     ) ;_ end of if
	  val-totalvent	     (+ val-percentintake val-percentexhaust)
    ) ;_ end of setq
    (foreach n (list (list entl-atticarea val-atticarea " SQ. FT.")
		     (list entl-exhaustarea val-exhaustarea " SQ. FT.")
		     (list entl-intakearea val-intakearea " SQ. FT.")
		     (list entl-ventarea val-ventarea " SQ. FT.")
		     (list entl-percentintake val-percentintake " %")
		     (list entl-percentexhaust val-percentexhaust " %")
		     (list entl-totalvent val-totalvent " %")
	       ) ;_ end of list
      (entmod
	(subst (cons 1 (strcat (rtos (nth 1 n) 2 2) (nth 2 n)))
	       (assoc 1 (nth 0 n))
	       (nth 0 n)
	) ;_ end of subst
      ) ;_ end of entmod
    ) ;_ end of foreach
    (entmod (subst (cons 1 val-ratio) (assoc 1 entl-ratio) entl-ratio))
    (entupd ent-venttable)
  ) ;_ end of defun
  (defun make_list ()
    (setq index-sstype (sslength sstype))
    (while (> index-sstype 0)
      (setq index-sstype (- index-sstype 1)
	    ent-type	 (ssname sstype index-sstype)
      ) ;_ end of setq
      (if
	(= (cdr (cadadr (assoc -3 (entget ent-type '("assoc_data")))))
	   ent-hand
	) ;_ end of =
	 (setq ent-list	(if ent-list
			  (append (list ent-type) ent-list)
			  (list ent-type)
			) ;_ end of if
	 ) ;_ end of setq
      ) ;_ end of if
    ) ;_ end of while
  ) ;_ end of defun
  (defun recalc	()
    (if
      (setq ss	  (ssget "X" '((2 . "VENTTABLE")))
	    index (if ss
		    (sslength ss)
		  ) ;_ end of if
      ) ;_ end of setq
       (if ss
	 (while	(> index 0)
	   (setq index (- index 1)
		 ent-recalc
		  (ssname ss index)
		 ent-venttable
		  ent-recalc
		 ent-hand
		  (cdr
		    (assoc
		      5
		      (setq entl (entget ent-recalc '("req_data")))
		    ) ;_ end of assoc
		  ) ;_ end of cdr
		 prop_req
		  (if (assoc -3 entl)
		    (cdar (cdadr (assoc -3 entl)))
		    300.0
		  ) ;_ end of if
	   ) ;_ end of setq
	   (get_vals)
	   (setq ss-area      (ssget "X"
				     '((0 . "POLYLINE") (8 . "Y0ARR__ARF____"))
			      ) ;_ end of ssget
		 ss-ridge     (ssget "X" '((2 . "RIDGEVENT")))
		 ss-soffit    (ssget "X"
				     '((0 . "POLYLINE") (8 . "M0__R__ARFVTH_"))
			      ) ;_ end of ssget
		 ss-hawk      (ssget "X" '((2 . "AIRHAWK")))
		 ss-hawk-e    (ssget "X" '((2 . "AIRHAWK-E")))
		 ss-hip-ridge (ssget "X" '((2 . "HIP-RIDGEVENT")))
		 ss-gable     (ssget "X" '((2 . "GABLEVENT")))
	   ) ;_ end of setq
	   (foreach n '(ss-area	      ss-ridge	    ss-soffit
			ss-hawk	      ss-hawk-e	    ss-hip-ridge
			ss-gable
		       )
	     (if (eval n)
	       (setq sslist (if	sslist
			      (append (list n) sslist)
			      (list n)
			    ) ;_ end of if
	       ) ;_ end of setq
	     ) ;_ end of if
	   ) ;_ end of foreach
	   (foreach n sslist
	     (setq sstype (eval n))
	     (make_list)
	     (cond ((= n 'ss-area)
		    (foreach n ent-list
		      (command "._AREA" "O" n)
		      (setq attarea (getvar "AREA"))
		      (setq
			list-area (if list-area
				    (cons attarea list-area)
				    (list attarea)
				  ) ;_ end of if
		      ) ;_ end of setq
		    ) ;_ end of foreach
		   )
		   ((= n 'ss-ridge)
		    (setq ridgearea    (* (length ent-list) (* prop_ridge 4))
			  list-exhaust (if list-exhaust
					 (cons ridgearea list-exhaust)
					 (list ridgearea)
				       ) ;_ end of if
		    ) ;_ end of setq
		   )
		   ((= n 'ss-hip-ridge)
		    (setq hipridgearea (* (length ent-list)
					  (* prop_hip-ridge 4)
				       ) ;_ end of *
			  list-exhaust (if list-exhaust
					 (cons hipridgearea list-exhaust)
					 (list hipridgearea)
				       ) ;_ end of if
		    ) ;_ end of setq
		   )
		   ((= n 'ss-gable)
		    (setq gablearea    (* (length ent-list)
					  prop_gable
				       ) ;_ end of *
			  list-exhaust (if list-exhaust
					 (cons gablearea list-exhaust)
					 (list gablearea)
				       ) ;_ end of if
		    ) ;_ end of setq
		   )
		   ((= n 'ss-soffit)
		    (foreach n ent-list
		      (setq len		(distance
					  (cdr (assoc
						 10
						 (entget (setq entlen (entnext n)))
					       ) ;_ end of assoc
					  ) ;_ end of cdr
					  (cdr (assoc 10 (entget (entnext entlen)))
					  ) ;_ end of cdr
					) ;_ end of distance
			    soffitarea	(/ (* len prop_soffit) 12.0)
			    list-intake	(if list-intake
					  (cons soffitarea list-intake)
					  (list soffitarea)
					) ;_ end of if
		      ) ;_ end of setq
		    ) ;_ end of foreach
		   )
		   ((= n 'ss-hawk)
		    (setq hawkarea    (* (length ent-list) prop_hawk)
			  list-intake (if list-intake
					(cons hawkarea list-intake)
					(list hawkarea)
				      ) ;_ end of if
		    ) ;_ end of setq
		   )
		   ((= n 'ss-hawk-e)
		    (setq exhawkarea   (* (length ent-list) prop_hawk)
			  list-exhaust (if list-exhaust
					 (cons exhawkarea list-exhaust)
					 (list exhawkarea)
				       ) ;_ end of if
		    ) ;_ end of setq
		   )
	     ) ;_ end of cond
	     (setq addlist nil
		   ent-list nil
		   sslist nil
	     ) ;_ end of setq
	   ) ;_ end of foreach
	   (table_calc)
	   (setq list-area nil
		 list-exhaust
		  nil
		 list-intake
		  nil
	   ) ;_ end of setq
	 ) ;_ end of while
       ) ;_ end of if
       (princ "\nNo tables to calculate!")
    ) ;_ end of if
  ) ;_ end of defun

;;;Start Routine
;;;Define table
  (comp_props)
  (if (ssget "X" '((2 . "VENTTABLE"))) (recalc))
  (while
    (setq
      pick
       (progn
	 (initget "New Add Reapply Props reQuirements")
	 (getkword
	   "\nNew calculation / Add to existing calculation / Reapply components to new table / change component Properties / change reQuirements:   "
	 ) ;_ end of getkword
       ) ;_ end of progn
    ) ;_ end of setq
     (cond
       ((= pick "New") (ins_table) (setq ent (entlast)))
       ((or (= pick "Add") (= pick "Reapply"))
	(princ "\nSelect existing table:   ")
	(while (or (null (setq ent (car (entsel))))
		   (null (= (cdr (assoc 2 (entget ent))) "VENTTABLE"))
	       ) ;_ end of or
	  (princ "\nNo table selected-try again")
	) ;_ end of while
       )
       ((= pick "Props")
	(setq prop_ridge     (progn
			       (setq newval
				      (getreal
					(strcat
					  "\nValue for ridge vent (sq. in./ft.)<"
					  (rtos	(setq curval (if prop_ridge
							       prop_ridge
							       0
							     ) ;_ end of if
						) ;_ end of setq
						2
						1
					  ) ;_ end of rtos
					  ">:   "
					) ;_ end of strcat
				      ) ;_ end of getreal
			       ) ;_ end of setq
			       (if (not newval)
				 curval
				 newval
			       ) ;_ end of if
			     ) ;_ end of progn
	      prop_hip-ridge (progn
			       (setq newval
				      (getreal
					(strcat
					  "\nValue for hip ridge vent (sq. in./ft.)<"
					  (rtos	(setq curval (if prop_hip-ridge
							       prop_hip-ridge
							       0
							     ) ;_ end of if
						) ;_ end of setq
						2
						1
					  ) ;_ end of rtos
					  ">:   "
					) ;_ end of strcat
				      ) ;_ end of getreal
			       ) ;_ end of setq
			       (if (not newval)
				 curval
				 newval
			       ) ;_ end of if
			     ) ;_ end of progn
	      prop_gable     (progn
			       (setq newval
				      (getreal
					(strcat
					  "\nValue for gable vent (sq. in.)<"
					  (rtos	(setq curval (if prop_gable
							       prop_gable
							       0
							     ) ;_ end of if
						) ;_ end of setq
						2
						1
					  ) ;_ end of rtos
					  ">:   "
					) ;_ end of strcat
				      ) ;_ end of getreal
			       ) ;_ end of setq
			       (if (not newval)
				 curval
				 newval
			       ) ;_ end of if
			     ) ;_ end of progn
	      prop_hawk	     (progn
			       (setq newval
				      (getreal
					(strcat
					  "\nValue for airhawk (sq. in.)<"
					  (rtos	(setq curval (if prop_hawk
							       prop_hawk
							       0
							     ) ;_ end of if
						) ;_ end of setq
						2
						1
					  ) ;_ end of rtos
					  ">:   "
					) ;_ end of strcat
				      ) ;_ end of getreal
			       ) ;_ end of setq
			       (if (not newval)
				 curval
				 newval
			       ) ;_ end of if
			     ) ;_ end of progn
	      prop_soffit    (progn
			       (setq newval
				      (getreal
					(strcat
					  "\nValue for soffit vent (sq. in./ft.)<"
					  (rtos	(setq curval (if prop_soffit
							       prop_soffit
							       0
							     ) ;_ end of if
						) ;_ end of setq
						2
						1
					  ) ;_ end of rtos
					  ">:   "
					) ;_ end of strcat
				      ) ;_ end of getreal
			       ) ;_ end of setq
			       (if (not newval)
				 curval
				 newval
			       ) ;_ end of if
			     ) ;_ end of progn
	      newprops	     T
	) ;_ end of setq
	(assoc_props)
	(recalc)
	(setq newprops nil)
       )
       ((= pick "reQuirements")
	(setq prop_req (progn
			 (setq newval
				(getreal
				  (strcat
				    "\nVentilation requirement value: (1/X)<"
				    (rtos (setq	curval (if prop_req
							 prop_req
							 0
						       ) ;_ end of if
					  ) ;_ end of setq
					  2
					  1
				    ) ;_ end of rtos
				    ">:   "
				  ) ;_ end of strcat
				) ;_ end of getreal
			 ) ;_ end of setq
			 (if (not newval)
			   curval
			   newval
			 ) ;_ end of if
		       ) ;_ end of progn
	) ;_ end of setq
	(assoc_req)
	(recalc)
       )
       (T nil)
     ) ;_ end of cond
     (if (or (= pick "New") (= pick "Add") (= pick "Reapply"))
       (progn
	 (setq entl-table    (entget ent)
	       ent-venttable ent
	       id-table	     (cdr (assoc 5 entl-table))
	 ) ;_ end of setq
	 (get_vals)
       ) ;_ end of progn
     ) ;_ end of if
     (if (= pick "Reapply")
       (progn
	 (princ "\nSelect objects to be applied to this table:   ")
	 (setq
	   ss
	    (ssget '((-4 . "<OR")
		     (2 . "RIDGEVENT,AIRHAWK,AIRHAWK-E,HIP-RIDGEVENT,GABLEVENT")
		     (-4 . "<AND")
		     (0 . "POLYLINE")
		     (8 . "M0__R__ARFVTH_,Y0ARR__ARF____")
		     (-4 . "AND>")
		     (-4 . "OR>")
		    )
	    ) ;_ end of ssget
	 ) ;_ end of setq
	 (if ss
	   (progn
	     (setq index (sslength ss))
	     (while (> index 0)
	       (setq index (- index 1)
		     entl  (entget (ssname ss index) '("assoc_data"))
		     entl  (vl-remove (assoc -3 entl) entl)
		     reapp T
	       ) ;_ end of setq
	       (assoc_ent)
	     ) ;_ end of while
	     (recalc)
	     (setq reapp nil)
	   ) ;_ end of progn
	   (princ "\nNothing selected!")
	 ) ;_ end of if
       ) ;_ end of progn
     ) ;_ end of if
     (if (or (= pick "New") (= pick "Add"))
       (while pick
	 (setq pick
		(progn
		  (initget "Attic Ridge hiP Gable airHawk Exhaust Soffit")
		  (getkword
		    "\ndefine Attic area / insert Ridge vent / insert hiP ridge vent / insert Gable vent / insert airHawk / insert Exhaust airhawk / place Soffit vent:   "
		  ) ;_ end of getkword
		) ;_ end of progn
	 ) ;_ end of setq
	 (cond ((= pick "Attic") (make_area))
	       ((= pick "Ridge") (ins_ridge))
	       ((= pick "hiP") (ins_hip-ridge))
	       ((= pick "Gable") (ins_gable))
	       ((= pick "airHawk") (ins_hawk))
	       ((= pick "Exhaust") (ins_hawk-e))
	       ((= pick "Soffit") (add_soffit))
	 ) ;_ end of cond
       ) ;_ end of while
     ) ;_ end of if
  ) ;_ end of while
  (foreach n varlist (set n nil))
  (princ)
) ;_ end of defun