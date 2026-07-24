;;;A1117-adjust annotation sizes for 11x17 format plans  Scott E. Burke 1-31-03

(defun c:a1117 ()

  (setq curosmode (getvar "OSMODE"))
  (setvar "OSMODE" 0)

  (defun *error* (msg)
    (setvar "OSMODE" curosmode)
    (foreach n '(curosmode	   ss	    index    attmod   att1
		 att2	  att3	   att4	    ent	     entl     etyp
		 entv	  upwinl   dnwinl   descl    hdrhtl   cond01
		 cond02	  cond03   cond04   cond05   cond06   cond07
		 cond08	  cond09   cond10   cond11   cond12   entrot
		 p1	  p2	   p3	    p4	     entrot   entp
		 scl	  ent-pt   dim-ent  win_annot	      attmod
		 subpt	  dr_annot dim_annot	     dimtxt_mod
		)
      (set n nil)
    ) ;_ end of foreach
    (princ msg)
    (olderr)
    (princ)
  ) ;_ end of defun

  (defun win_annot (/ ss index attmod curosmode)
    (defun attmod (/ subpt)
      (defun subpt ()
	(setq entl
		   (subst (cons 11 entp)
			  (assoc 11 entl)
			  entl
		   ) ;_ end of subst
	      entl
		   (subst '(40 . 6)
			  (assoc 40 entl)
			  entl
		   ) ;_ end of subst
	) ;_ end of setq
	(entmod entl)
      ) ;_ end of defun
      (setq ent	 (entnext ent)
	    entl (entget ent)
	    etyp (cdr (assoc 2 entl))
	    entv (cdr (assoc 1 entl))
      ) ;_ end of setq
      (cond ((and (= etyp "UPWIN") (/= entv ""))
	     (setq att1	T
		   upwinl entl
	     ) ;_ end of setq
	    )
	    ((and (= etyp "DNWIN") (/= entv ""))
	     (setq att2	T
		   dnwinl entl
	     ) ;_ end of setq
	    )
	    ((and (= etyp "DESC") (/= entv ""))
	     (setq att3	 T
		   descl entl
	     ) ;_ end of setq
	    )
	    ((and (= etyp "HDRHT") (and (/= entv "") (/= entv " ")))
	     (setq att4	T
		   hdrhtl entl
	     ) ;_ end of setq
	    )
      ) ;_ end of cond
      (if (= (cdr (assoc 0 (entget (entnext ent)))) "ATTRIB")
	(attmod)
      ) ;_ end of if
      (setq cond01 (and att1 (not att2) (not att3) (not att4))
	    cond02 (and (not att1) att2 (not att3) (not att4))
	    cond03 (and att1 att2 (not att3) (not att4))
	    cond04 (and att1 (not att2) att3 (not att4))
	    cond05 (and att1 (not att2) (not att3) att4)
	    cond06 (and (not att1) att2 att3 (not att4))
	    cond07 (and (not att1) att2 (not att3) att4)
	    cond08 (and att1 (not att2) att3 att4)
	    cond09 (and (not att1) att2 att3 att4)
	    cond10 (and att1 att2 att3 (not att4))
	    cond11 (and att1 att2 (not att3) att4)
	    cond12 (and att1 att2 att3 att4)
      ) ;_ end of setq
      (cond (cond01
	     (progn (setq entl upwinl
			  entp p1
		    ) ;_ end of setq
		    (subpt)
	     ) ;_ end of progn
	    )
	    (cond02
	     (progn (setq entl dnwinl
			  entp p1
		    ) ;_ end of setq
		    (subpt)
	     ) ;_ end of progn
	    )
	    (cond03
	     (if (and (> entrot 0) (<= entrot pi))
	       (progn (setq entl upwinl
			    entp p2
		      ) ;_ end of setq
		      (subpt)
		      (setq entl dnwinl
			    entp p1
		      ) ;_ end of setq
		      (subpt)
	       ) ;_ end of progn
	       (progn (setq entl upwinl
			    entp p1
		      ) ;_ end of setq
		      (subpt)
		      (setq entl dnwinl
			    entp p2
		      ) ;_ end of setq
		      (subpt)
	       ) ;_ end of progn
	     ) ;_ end of if
	    )
	    (cond04
	     (if (and (> entrot 0) (<= entrot pi))
	       (progn (setq entl upwinl
			    entp p2
		      ) ;_ end of setq
		      (subpt)
		      (setq entl descl
			    entp p1
		      ) ;_ end of setq
		      (subpt)
	       ) ;_ end of progn
	       (progn (setq entl upwinl
			    entp p1
		      ) ;_ end of setq
		      (subpt)
		      (setq entl descl
			    entp p2
		      ) ;_ end of setq
		      (subpt)
	       ) ;_ end of progn
	     ) ;_ end of if
	    )
	    (cond05
	     (if (and (> entrot 0) (<= entrot pi))
	       (progn (setq entl upwinl
			    entp p2
		      ) ;_ end of setq
		      (subpt)
		      (setq entl hdrhtl
			    entp p1
		      ) ;_ end of setq
		      (subpt)
	       ) ;_ end of progn
	       (progn (setq entl upwinl
			    entp p1
		      ) ;_ end of setq
		      (subpt)
		      (setq entl hdrhtl
			    entp p2
		      ) ;_ end of setq
		      (subpt)
	       ) ;_ end of progn
	     ) ;_ end of if
	    )
	    (cond06
	     (if (and (> entrot 0) (<= entrot pi))
	       (progn (setq entl dnwinl
			    entp p2
		      ) ;_ end of setq
		      (subpt)
		      (setq entl descl
			    entp p1
		      ) ;_ end of setq
		      (subpt)
	       ) ;_ end of progn
	       (progn (setq entl dnwinl
			    entp p1
		      ) ;_ end of setq
		      (subpt)
		      (setq entl descl
			    entp p2
		      ) ;_ end of setq
		      (subpt)
	       ) ;_ end of progn
	     ) ;_ end of if
	    )
	    (cond07
	     (if (and (> entrot 0) (<= entrot pi))
	       (progn (setq entl dnwinl
			    entp p2
		      ) ;_ end of setq
		      (subpt)
		      (setq entl hdrhtl
			    entp p1
		      ) ;_ end of setq
		      (subpt)
	       ) ;_ end of progn
	       (progn (setq entl dnwinl
			    entp p1
		      ) ;_ end of setq
		      (subpt)
		      (setq entl hdrhtl
			    entp p2
		      ) ;_ end of setq
		      (subpt)
	       ) ;_ end of progn
	     ) ;_ end of if
	    )
	    (cond08
	     (if (and (> entrot 0) (<= entrot pi))
	       (progn (setq entl upwinl
			    entp p3
		      ) ;_ end of setq
		      (subpt)
		      (setq entl descl
			    entp p2
		      ) ;_ end of setq
		      (subpt)
		      (setq entl hdrhtl
			    entp p1
		      ) ;_ end of setq
		      (subpt)
	       ) ;_ end of progn
	       (progn (setq entl upwinl
			    entp p1
		      ) ;_ end of setq
		      (subpt)
		      (setq entl descl
			    entp p2
		      ) ;_ end of setq
		      (subpt)
		      (setq entl hdrhtl
			    entp p3
		      ) ;_ end of setq
		      (subpt)
	       ) ;_ end of progn
	     ) ;_ end of if
	    )
	    (cond09
	     (if (and (> entrot 0) (<= entrot pi))
	       (progn (setq entl dnwinl
			    entp p3
		      ) ;_ end of setq
		      (subpt)
		      (setq entl descl
			    entp p2
		      ) ;_ end of setq
		      (subpt)
		      (setq entl hdrhtl
			    entp p1
		      ) ;_ end of setq
		      (subpt)
	       ) ;_ end of progn
	       (progn (setq entl dnwinl
			    entp p1
		      ) ;_ end of setq
		      (subpt)
		      (setq entl descl
			    entp p2
		      ) ;_ end of setq
		      (subpt)
		      (setq entl hdrhtl
			    entp p3
		      ) ;_ end of setq
		      (subpt)
	       ) ;_ end of progn
	     ) ;_ end of if
	    )
	    (cond10
	     (if (and (> entrot 0) (<= entrot pi))
	       (progn (setq entl upwinl
			    entp p3
		      ) ;_ end of setq
		      (subpt)
		      (setq entl dnwinl
			    entp p2
		      ) ;_ end of setq
		      (subpt)
		      (setq entl descl
			    entp p1
		      ) ;_ end of setq
		      (subpt)
	       ) ;_ end of progn
	       (progn (setq entl upwinl
			    entp p1
		      ) ;_ end of setq
		      (subpt)
		      (setq entl dnwinl
			    entp p2
		      ) ;_ end of setq
		      (subpt)
		      (setq entl descl
			    entp p3
		      ) ;_ end of setq
		      (subpt)
	       ) ;_ end of progn
	     ) ;_ end of if
	    )
	    (cond11
	     (if (and (> entrot 0) (<= entrot pi))
	       (progn (setq entl upwinl
			    entp p3
		      ) ;_ end of setq
		      (subpt)
		      (setq entl dnwinl
			    entp p2
		      ) ;_ end of setq
		      (subpt)
		      (setq entl hdrhtl
			    entp p1
		      ) ;_ end of setq
		      (subpt)
	       ) ;_ end of progn
	       (progn (setq entl upwinl
			    entp p1
		      ) ;_ end of setq
		      (subpt)
		      (setq entl dnwinl
			    entp p2
		      ) ;_ end of setq
		      (subpt)
		      (setq entl hdrhtl
			    entp p3
		      ) ;_ end of setq
		      (subpt)
	       ) ;_ end of progn
	     ) ;_ end of if
	    )
	    (cond12
	     (if (and (> entrot 0) (<= entrot pi))
	       (progn (setq entl upwinl
			    entp p4
		      ) ;_ end of setq
		      (subpt)
		      (setq entl dnwinl
			    entp p3
		      ) ;_ end of setq
		      (subpt)
		      (setq entl descl
			    entp p2
		      ) ;_ end of setq
		      (subpt)
		      (setq entl hdrhtl
			    entp p1
		      ) ;_ end of setq
		      (subpt)
	       ) ;_ end of progn
	       (progn (setq entl upwinl
			    entp p1
		      ) ;_ end of setq
		      (subpt)
		      (setq entl dnwinl
			    entp p2
		      ) ;_ end of setq
		      (subpt)
		      (setq entl descl
			    entp p3
		      ) ;_ end of setq
		      (subpt)
		      (setq entl hdrhtl
			    entp p4
		      ) ;_ end of setq
		      (subpt)
	       ) ;_ end of progn
	     ) ;_ end of if
	    )
	    (T nil)
      ) ;_ end of cond
      (setq ent (ssname ss index))
      (entupd ent)
    ) ;_ end of defun
    (setq ss (ssget "X" '((0 . "INSERT") (2 . "PW*"))))
    (if	ss
      (progn (setq index (sslength ss))
	     (while (> index 0)
	       (setq index  (- index 1)
		     ent    (ssname ss index)
		     entl   (entget ent)
		     entrot (cdr (assoc 50 entl))
		     entp   (cdr (assoc 10 entl))
		     p1	    (polar entp entrot 16)
		     p2	    (polar entp entrot 24)
		     p3	    (polar entp entrot 32)
		     p4	    (polar entp entrot 40)
	       ) ;_ end of setq
	       (attmod)
	     ) ;_ end of while
      ) ;_ end of progn
    ) ;_ end of if
  ) ;_ end of defun
  (defun dr_annot ()
    (setq ss  (ssget "X" '((0 . "INSERT") (2 . "DRBBL")))
	  scl (/ 4.0 3.0)
    ) ;_ end of setq
    (if	ss
      (progn (setq index (sslength ss))
	     (while (> index 0)
	       (setq index  (- index 1)
		     ent    (ssname ss index)
		     ent-pt (cdr (assoc 10 (entget ent)))
	       ) ;_ end of setq
	       (command "SCALE" ent "" ent-pt scl)
	     ) ;_ end of while
      ) ;_ end of progn
    ) ;_ end of if
  ) ;_ end of defun
  (defun dim_annot ()
    (defun dimtxt_mod ()
      (setq entl (subst '(40 . 6) (assoc 40 entl) entl))
      (entmod
	(subst (cons 10
		     (polar (cdr (assoc 10 entl))
			    (+ (cdr (assoc 50 entl)) (/ pi 2))
			    2
		     ) ;_ end of polar
	       ) ;_ end of cons
	       (assoc 10 entl)
	       entl
	) ;_ end of subst
      ) ;_ end of entmod
    ) ;_ end of defun
    (setq ss (ssget "X" '((0 . "DIMENSION"))))
    (if	ss
      (progn
	(setq index (sslength ss))
	(while (> index 0)
	  (setq	index	(- index 1)
		dim-ent	(ssname ss index)
		entl	(entget	(setq ent
				       (cdr
					 (assoc	-2
						(tblsearch
						  "BLOCK"
						  (cdr (assoc 2 (entget dim-ent)))
						) ;_ end of tblsearch
					 ) ;_ end of assoc
				       ) ;_ end of cdr
				) ;_ end of setq
			) ;_ end of entget
	  ) ;_ end of setq
	  (if (= (cdr (assoc 0 entl)) "MTEXT")
	    (dimtxt_mod)
	    (while (setq ent (entnext ent))
	      (if (= (cdr (assoc 0 (setq entl (entget ent)))) "MTEXT")
		(dimtxt_mod)
	      ) ;_ end of if
	    ) ;_ end of while
	  ) ;_ end of if
	  (entupd dim-ent)
	) ;_ end of while
      ) ;_ end of progn
    ) ;_ end of if
  ) ;_ end of defun
  (win_annot)
  (dr_annot)
  (dim_annot)
  (setvar "OSMODE" curosmode)
  (foreach n '(curosmode	 ss	  index	   attmod   att1
	       att2	att3	 att4	  ent	   entl	    etyp
	       entv	upwinl	 dnwinl	  descl	   hdrhtl   cond01
	       cond02	cond03	 cond04	  cond05   cond06   cond07
	       cond08	cond09	 cond10	  cond11   cond12   entrot
	       p1	p2	 p3	  p4	   entrot   entp
	       scl	ent-pt	 dim-ent  win_annot	    attmod
	       subpt	dr_annot dim_annot	   dimtxt_mod
	      )
    (set n nil)
  ) ;_ end of foreach
  (princ)
) ;_ end of defun
