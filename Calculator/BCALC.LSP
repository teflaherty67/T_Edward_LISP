;;;BCALC-calculates masonry/siding areas and inputs data into table
;;;Scott E. Burke  5-9-01

(defun c:bcalc ()
  (setq
    varlst
     '(cmeth   ent     calcent tbpic   atype   a1brk   v1brk   a2brk
       v2brk   a1sid   v1sid   a2sid   v2sid   atbrk   atsid   a1tot
       a2tot   atot    a1%     a2%     at%     str     pt      vtbrk
       vtsid   v1tot   v2tot   vtot    v1%     v2%     vt%     atvar
       n       atxt    alen    arcalc  ss      index   entl    entlyr
       entar   vbrk    vsid
      )
  )

  (defun *error* (msg)
    (nilvar)
    (princ msg)
    (olderr)
    (princ)
  )

  (initget "1story 2story")
  (setq	artype (getkword "\nHoustype:1story/<2story>  ")
	artype (if (null artype)
		 "2story"
		 artype
	       )
  )
  (initget "Calculate Pick")
  (setq	cmeth (getkword "\nCalculation method:Calculate/<Pick>  ")
	cmeth (if (null cmeth)
		"Pick"
		cmeth
	      )
  )
  (princ "\nIndicate table for calculation:  ")
  (while
    (or	(null (setq ent (car (entsel))))
	(/= "ELEV-BRKCALC" (cdr (assoc 2 (entget ent))))
    )
     (princ "\nNo brick calculation block selected-try again")
  )
  (setq
    calcent ent
    tbpic   (if	(or (= cmeth "Pick") (null cmeth))
	      T
	    )
  )
  (while
    (= "ATTRIB"
       (cdr (assoc 0 (entget (setq ent (entnext ent)))))
    )
     (setq atype (cdr (assoc 2 (entget ent))))
     (cond
       ((= atype "1BRK")
	(setq a1brk (entget ent)
	      v1brk (distof (cdr (assoc 1 (entget ent))))
	)
       )
       ((= atype "2BRK")
	(setq a2brk (entget ent)
	      v2brk (distof (cdr (assoc 1 (entget ent))))
	)
       )
       ((= atype "1SID")
	(setq a1sid (entget ent)
	      v1sid (distof (cdr (assoc 1 (entget ent))))
	)
       )
       ((= atype "2SID")
	(setq a2sid (entget ent)
	      v2sid (distof (cdr (assoc 1 (entget ent))))
	)
       )
       ((= atype "TBRK") (setq atbrk (entget ent)))
       ((= atype "TSID") (setq atsid (entget ent)))
       ((= atype "1TOT") (setq a1tot (entget ent)))
       ((= atype "2TOT") (setq a2tot (entget ent)))
       ((= atype "TOT") (setq atot (entget ent)))
       ((= atype "1%") (setq a1% (entget ent)))
       ((= atype "2%") (setq a2% (entget ent)))
       ((= atype "T%") (setq at% (entget ent)))
       (T nil)
     )
  )
  (if
    tbpic
     (progn
       (defun arcalc (/ ss index ent entl entlyr entar)
	 (progn
	   (while
	     (null
	       (setq
		 ss
		  (ssget
		    '((0 . "POLYLINE")
		      (8 . "MXARE__AWABR__,BXARE__AWASD__,CXARE__AWASN__")
		     )
		  )
	       )
	     )
	      (alert "No area entities found!!")
	   )
	   (setq index (sslength ss))
	   (while
	     (> index 0)
	      (setq index  (- index 1)
		    ent	   (ssname ss index)
		    entl   (entget ent)
		    entlyr (cdr (assoc 8 entl))
	      )
	      (command ".AREA" "O" ent)
	      (setq entar (getvar "AREA"))
	      (cond
		((wcmatch entlyr "MXARE__AWABR__,CXARE__AWASN__")
		 (setq vbrk (if	vbrk
			      (+ vbrk entar)
			      entar
			    )
		 )
		)
		((wcmatch entlyr "BXARE__AWASD__")
		 (setq vsid (if	vsid
			      (+ vsid entar)
			      entar
			    )
		 )
		)
		(T nil)
	      )
	   )
	   (foreach n '
		       (vbrk vsid)
	     (if (eval n)
	         (set n (float (fix (+ (/ (eval n) 144.0) 0.99))))
	     )
	   )
	 )
       )
       (cond
	 ((= artype "1story")
	  (princ "\nSelect area entities:  ")
	  (arcalc)
	  (setq	v1brk (if (null vbrk) 0 vbrk)
		v1sid (if (null vsid) 0 vsid)
	  )
	 )
	 ((= artype "2story")
	  (princ "\nSelect first floor area entities:  ")
	  (arcalc)
	  (setq	v1brk (if (null vbrk) 0 vbrk)
		v1sid (if (null vsid) 0 vsid)
	  )
	  (princ "\nSelect second floor area entities:  ")
	  (arcalc)
	  (setq	v2brk (if (null vbrk) 0 vbrk)
		v2sid (if (null vsid) 0 vsid)
	  )
	 )
       )
     )
  )
  (setq
    vtbrk (+ v1brk v2brk)
    vtsid (+ v1sid v2sid)
    v1tot (+ v1brk v1sid)
    v2tot (+ v2brk v2sid)
    vtot  (+ v1tot v2tot)
    v1%	  (if (> v1tot 0)
	    (* (/ v1brk v1tot) 100)
	    0
	  )
    v2%	  (if (> v2tot 0)
	    (* (/ v2brk v2tot) 100)
	    0
	  )
    vt%	  (if (> vtot 0)
	    (* (/ vtbrk vtot) 100)
	    0
	  )
  )
  (foreach n '
	      (v1brk v2brk v1sid v2sid vtbrk vtsid v1tot v2tot vtot v1%
	       v2% vt%)
    (set n (rtos (eval n) 2 0))
  )
  (foreach n '
	      (a1brk a2brk a1sid a2sid atbrk atsid a1tot a2tot atot a1%
	       a2% at%)
    (if (eval n)
      (progn
    (cond ((= n 'a1brk) (setq atvar v1brk))
	  ((= n 'a2brk) (setq atvar v2brk))
	  ((= n 'a1sid) (setq atvar v1sid))
	  ((= n 'a2sid) (setq atvar v2sid))
	  ((= n 'atbrk) (setq atvar vtbrk))
	  ((= n 'atsid) (setq atvar vtsid))
	  ((= n 'a1tot) (setq atvar v1tot))
	  ((= n 'a2tot) (setq atvar v2tot))
	  ((= n 'atot) (setq atvar vtot))
	  ((= n 'a1%) (setq atvar v1%))
	  ((= n 'a2%) (setq atvar v2%))
	  ((= n 'at%) (setq atvar vt%))
    )
    (setq n (eval n)
	  n (subst (cons 1 atvar) (assoc 1 n) n)
    )
    (entmod n)
    )
      )
  )
  (entupd calcent)
  (nilvar)
  (princ)
)