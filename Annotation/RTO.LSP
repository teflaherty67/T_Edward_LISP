;;;RTO-reorders text at room name titles  Scott E. Burke 6-12-00

(defun c:rto (/	      rmnm    rsiz    rhg     rmat    index   tent
	      tlst    curosmode	      tval    tpnt    tlyr    lyent
	      lylst   lclr    rmnmp   rsizp   rhgtp   rmatp   pt1
	      pt2     pt3     pt4     ptmat   pthgt   ss
	     )

  (defun *error* (msg)
    (setvar "OSMODE" curosmode)
    (foreach n '
		(rmnm	 rsiz	 rhg	 rmat	 index	 tent
		 tlst	 curosmode	 tval	 tpnt	 tlyr
		 lyent	 lylst	 lclr	 rmnmp	 rsizp	 rhgtp
		 rmatp	 pt1	 pt2	 pt3	 pt4	 ptmat
		 pthgt	 ss
		)
      (set n nil)
    )
    (princ msg)
    (olderr)
    (princ)
  )


  (setq curosmode (getvar "OSMODE"))
  (setvar "OSMODE" 0)
  (setvar "cmdecho" 0)
  (defun txtype	()
    (setq index	(- index 1)
	  tent	(ssname ss index)
	  tlst	(entget tent)
	  tval	(cdr (assoc 1 tlst))
	  tpnt	(cdr (assoc 11 tlst))
	  tlyr	(cdr (assoc 8 tlst))
	  lyent	(tblobjname "layer" tlyr)
	  lylst	(entget lyent)
	  lclr	(cdr (assoc 62 lylst))
    )
    (cond ((= lclr 1)
	   (setq rmnm  tent
		 rmnmp tpnt
	   )
	  )
	  ((and (/= lclr 1) (wcmatch tval "*x*,*X*"))
	   (setq rsiz  tent
		 rsizp tpnt
	   )
	  )
	  ((and	(/= lclr 1)
		(wcmatch tval "*clg*,*CLG*,*ceiling*,*CEILING*")
	   )
	   (setq rhgt  tent
		 rhgtp tpnt
	   )
	  )
	  (T
	   (setq rmat  tent
		 rmatp tpnt
	   )
	  )
    )
  )
  (prompt "\nSelect room text entities: ")
  (setq	ss    (ssget '((0 . "TEXT")))
	index (sslength ss)
  )
  (while (>= index 1) (txtype))
  (angcalc)
  (setq	pt1   (getpoint "\nIndicate point: ")
	pt2   (polar pt1 a270 8.0)
	pt3   (polar pt2 a270 6.0)
	pt4   (polar pt3 a270 6.0)
	ptmat (if rsiz
		pt3
		pt2
	      )
	pthgt (if rsiz
		pt4
		pt3
	      )
  )
  (if rmnm
    (command "move" rmnm "" rmnmp pt1)
  )
  (if rsiz
    (command "move" rsiz "" rsizp pt2)
  )
  (if rmat
    (command "move" rmat "" rmatp ptmat)
  )
  (if rhgt
    (command "move" rhgt "" rhgtp pthgt)
  )
  (unangcalc)
  (c:rto)
  (princ)
)