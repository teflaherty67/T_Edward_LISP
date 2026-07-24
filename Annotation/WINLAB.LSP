;;;WINLAB-arrange attributes on AmeriCad plan window blocks  Scott E. Burke 10-19-00

(defun c:winlab	(/ ss index attmod curosmode)

  (defun *error* (msg)
    (setvar "OSMODE" curosmode)
    (foreach n '
		(curosmode	   ss	    index    attmod   att1
		 att2	  att3	   att4	    ent	     entl     etyp
		 entv	  upwinl   dnwinl   descl    hdrhtl   cond01
		 cond02	  cond03   cond04   cond05   cond06   cond07
		 cond08	  cond09   cond10   cond11   cond12   entrot
		 p1	  p2	   p3	    p4	     entrot   entp
		)
      (set n nil)
    )
    (princ msg)
    (olderr)
    (princ)
  )

  (setq curosmode (getvar "OSMODE"))
  (setvar "OSMODE" 0)
  (defun attmod	(/ subpt)
    (defun subpt ()
      (setq entl
	     (subst (cons 11 entp)
		    (assoc 11 entl)
		    entl
	     )
      )
      (entmod entl)
    )
    (setq dist 4.8737
	  ent  (entnext ent)
	  entl (entget ent)
	  etyp (cdr (assoc 2 entl))
	  entv (cdr (assoc 1 entl))
    )
    (cond ((and (= etyp "UPWIN") (/= entv ""))
	   (setq att1 T
		 upwinl	entl
	   )
	  )
	  ((and (= etyp "DNWIN") (/= entv ""))
	   (setq att2 T
		 dnwinl	entl
	   )
	  )
	  ((and (= etyp "DESC") (/= entv ""))
	   (setq att3  T
		 descl entl
	   )
	  )
	  ((and (= etyp "HDRHT") (and (/= entv "") (/= entv " ")))
	   (setq att4 T
		 hdrhtl	entl
	   )
	  )
    )
    (if	(= (cdr (assoc 0 (entget (entnext ent)))) "ATTRIB")
      (attmod)
    )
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
    )
    (cond (cond01
	   (progn (setq	entl upwinl
			entp p1
		  )
		  (subpt)
	   )
	  )
	  (cond02
	   (progn (setq	entl dnwinl
			entp p1
		  )
		  (subpt)
	   )
	  )
	  (cond03
	   (if (and (> entrot 0) (<= entrot pi))
	     (progn (setq entl upwinl
			  entp p2
		    )
		    (subpt)
		    (setq entl dnwinl
			  entp p1
		    )
		    (subpt)
	     )
	     (progn (setq entl upwinl
			  entp p1
		    )
		    (subpt)
		    (setq entl dnwinl
			  entp p2
		    )
		    (subpt)
	     )
	   )
	  )
	  (cond04
	   (if (and (> entrot 0) (<= entrot pi))
	     (progn (setq entl upwinl
			  entp p2
		    )
		    (subpt)
		    (setq entl descl
			  entp p1
		    )
		    (subpt)
	     )
	     (progn (setq entl upwinl
			  entp p1
		    )
		    (subpt)
		    (setq entl descl
			  entp p2
		    )
		    (subpt)
	     )
	   )
	  )
	  (cond05
	   (if (and (> entrot 0) (<= entrot pi))
	     (progn (setq entl upwinl
			  entp p2
		    )
		    (subpt)
		    (setq entl hdrhtl
			  entp p1
		    )
		    (subpt)
	     )
	     (progn (setq entl upwinl
			  entp p1
		    )
		    (subpt)
		    (setq entl hdrhtl
			  entp p2
		    )
		    (subpt)
	     )
	   )
	  )
	  (cond06
	   (if (and (> entrot 0) (<= entrot pi))
	     (progn (setq entl dnwinl
			  entp p2
		    )
		    (subpt)
		    (setq entl descl
			  entp p1
		    )
		    (subpt)
	     )
	     (progn (setq entl dnwinl
			  entp p1
		    )
		    (subpt)
		    (setq entl descl
			  entp p2
		    )
		    (subpt)
	     )
	   )
	  )
	  (cond07
	   (if (and (> entrot 0) (<= entrot pi))
	     (progn (setq entl dnwinl
			  entp p2
		    )
		    (subpt)
		    (setq entl hdrhtl
			  entp p1
		    )
		    (subpt)
	     )
	     (progn (setq entl dnwinl
			  entp p1
		    )
		    (subpt)
		    (setq entl hdrhtl
			  entp p2
		    )
		    (subpt)
	     )
	   )
	  )
	  (cond08
	   (if (and (> entrot 0) (<= entrot pi))
	     (progn (setq entl upwinl
			  entp p3
		    )
		    (subpt)
		    (setq entl descl
			  entp p2
		    )
		    (subpt)
		    (setq entl hdrhtl
			  entp p1
		    )
		    (subpt)
	     )
	     (progn (setq entl upwinl
			  entp p1
		    )
		    (subpt)
		    (setq entl descl
			  entp p2
		    )
		    (subpt)
		    (setq entl hdrhtl
			  entp p3
		    )
		    (subpt)
	     )
	   )
	  )
	  (cond09
	   (if (and (> entrot 0) (<= entrot pi))
	     (progn (setq entl dnwinl
			  entp p3
		    )
		    (subpt)
		    (setq entl descl
			  entp p2
		    )
		    (subpt)
		    (setq entl hdrhtl
			  entp p1
		    )
		    (subpt)
	     )
	     (progn (setq entl dnwinl
			  entp p1
		    )
		    (subpt)
		    (setq entl descl
			  entp p2
		    )
		    (subpt)
		    (setq entl hdrhtl
			  entp p3
		    )
		    (subpt)
	     )
	   )
	  )
	  (cond10
	   (if (and (> entrot 0) (<= entrot pi))
	     (progn (setq entl upwinl
			  entp p3
		    )
		    (subpt)
		    (setq entl dnwinl
			  entp p2
		    )
		    (subpt)
		    (setq entl descl
			  entp p1
		    )
		    (subpt)
	     )
	     (progn (setq entl upwinl
			  entp p1
		    )
		    (subpt)
		    (setq entl dnwinl
			  entp p2
		    )
		    (subpt)
		    (setq entl descl
			  entp p3
		    )
		    (subpt)
	     )
	   )
	  )
	  (cond11
	   (if (and (> entrot 0) (<= entrot pi))
	     (progn (setq entl upwinl
			  entp p3
		    )
		    (subpt)
		    (setq entl dnwinl
			  entp p2
		    )
		    (subpt)
		    (setq entl hdrhtl
			  entp p1
		    )
		    (subpt)
	     )
	     (progn (setq entl upwinl
			  entp p1
		    )
		    (subpt)
		    (setq entl dnwinl
			  entp p2
		    )
		    (subpt)
		    (setq entl hdrhtl
			  entp p3
		    )
		    (subpt)
	     )
	   )
	  )
	  (cond12
	   (if (and (> entrot 0) (<= entrot pi))
	     (progn (setq entl upwinl
			  entp p4
		    )
		    (subpt)
		    (setq entl dnwinl
			  entp p3
		    )
		    (subpt)
		    (setq entl descl
			  entp p2
		    )
		    (subpt)
		    (setq entl hdrhtl
			  entp p1
		    )
		    (subpt)
	     )
	     (progn (setq entl upwinl
			  entp p1
		    )
		    (subpt)
		    (setq entl dnwinl
			  entp p2
		    )
		    (subpt)
		    (setq entl descl
			  entp p3
		    )
		    (subpt)
		    (setq entl hdrhtl
			  entp p4
		    )
		    (subpt)
	     )
	   )
	  )
	  (T nil)
    )
    (setq ent (ssname ss index))
    (entupd ent)
  )
  (setq	ss    (ssget '((0 . "INSERT") (2 . "PW*")))
	index (sslength ss)
  )
  (while (> index 0)
    (setq index	 (- index 1)
	  ent	 (ssname ss index)
	  entl	 (entget ent)
	  entrot (cdr (assoc 50 entl))
	  entp	 (cdr (assoc 10 entl))
	  p1	 (polar entp entrot 14)
	  p2	 (polar entp entrot 19)
	  p3	 (polar entp entrot 24)
	  p4	 (polar entp entrot 29)
    )
    (attmod)
    (foreach n '(att1	  att2	   att3	    att4     ent      entl
		 etyp	  entv	   upwinl   dnwinl   descl    hdrhtl
		 cond01	  cond02   cond03   cond04   cond05   cond06
		 cond07	  cond08   cond09   cond10   cond11   cond12
		 entrot	  p1	   p2	    p3	     p4	      entrot
		 entp
		)
      (set n nil)
    )
  )
  (setvar "OSMODE" curosmode)
  (princ)
)