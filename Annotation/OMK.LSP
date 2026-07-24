;;;OMK-routine for plan option marks  Scott E. Burke 1-12-01

(defun c:omk (/	      currad  curlyr  frad    plyr    recpk   plinpk
	      cvlin   pick    pt      ptc     ang     pte     lyrname
	      lyrclr  lyrlt   ptl1    ptl2    ptx1    ptx2    txtrot
	      txtstyl txtjus  txtpt2  txtstr
	     )

  (defun *error* (msg)
    (setvar "FILLETRAD" currad)
    (setvar "OSMODE" curosmode)
    (setvar "CLAYER" curlyr)
    (foreach n '(currad	  curlyr   frad	    plyr     recpk    plinpk
		 cvlin	  pick	   pt	    ptc	     ang      pte
		 lyrname  lyrclr   lyrlt    ptl1     elist    ptl2
		 ptx1	  ptx2	   txtrot   txtstyl  txtjus   txtpt2
		 txtstr	  getscl   curosmode
		)
      (set n nil)
    )
    (princ msg)
    (olderr)
    (princ)
  )

  (getscale)
  (angcalc)
  (setvar "CMDECHO" 0)
  (setq	currad	  (getvar "FILLETRAD")
	curosmode (getvar "OSMODE")
	curlyr	  (getvar "CLAYER")
	frad	  (* 0.25 getscl)
	bubrad	  (* (/ 9.0 48) getscl)
	txtht	  (* (/ 1.0 12) getscl)
  )
  (setvar "OSMODE" 0)
  (defun plyr (/ lyrname lyrclr lyrlt)
    (setq lyrname "R1NOP__A______"
	  lyrclr  1
	  lyrlt	  "HIDDEN"
	  lyrst	  0
    )
    (crlyr)
    (command "LAYER" "S" lyrname "")
  )
  (defun recpk (/ ss pt1 pt2 pt3 pt4)
    (plyr)
    (setq ss  (ssadd)
	  pt1 (getpoint "\nFirst corner: ")
	  pt3 (getcorner pt1 "\nOpposite corner: ")
	  pt2 (list (car pt3) (cadr pt1))
	  pt4 (list (car pt1) (cadr pt3))
    )
    (command "LINE" pt1 pt2 "")
    (ssadd (entlast) ss)
    (command "LINE" pt2 pt3 "")
    (ssadd (entlast) ss)
    (command "LINE" pt3 pt4 "")
    (ssadd (entlast) ss)
    (command "LINE" pt4 pt1 "")
    (ssadd (entlast) ss)
    (cvlin)
  )
  (defun plinpk	(/ ss ptb pt ptf)
    (plyr)
    (setq ss  (ssadd)
	  ptb (getpoint "\nFirst point: ")
	  pt  (getpoint ptb "\nNext point: ")
    )
    (command "LINE" ptb pt "")
    (ssadd (entlast) ss)
    (setq ptf pt
	  pt  (getpoint ptf "\nNext point: ")
    )
    (command "LINE" ptf pt "")
    (ssadd (entlast) ss)
    (while pt
      (setq ptf pt)
      (initget 1 "Done")
      (setq pt (getpoint ptf "\nDone/<Next point>:"))
      (if (listp pt)
	(progn (command "LINE" ptf pt "")
	       (ssadd (entlast) ss)
	)
	(progn (command "LINE" ptf ptb "")
	       (ssadd (entlast) ss)
	       (setq pt nil)
	)
      )
    )
    (cvlin)
  )
  (defun cvlin ()
    (command "PEDIT" (entlast) "y" "J" ss "" "")
    (setvar "FILLETRAD" frad)
    (command "FILLET" "P" (entlast))
    (setvar "FILLETRAD" currad)
  )
  (initget "Rectangle Polygon")
  (setq
    pick (getkword "\nAffected area boundary:Polygon/<Rectangle>   ")
  )
  (cond	((= pick "Polygon") (plinpk))
	((= pick "Rectangle") (recpk))
	(T (recpk))
  )
  (setq	pt (getpoint "\nPoint for annotation attachment:   ")
	pt (osnap pt "nea")
  )
  (while (or (= pt nil)
	     (= (nentselp pt) nil)
	     (/= "R1NOP__A______"
		 (cdr (assoc 8 (entget (car (nentselp pt)))))
	     )
	 )
    (setq pt (getpoint "\nBoundary entity not found-Please try again:   "
	     )
	  pt (osnap pt "nea")
    )
  )
  (if (osnap pt "cen")
    (progn (setq ptc (osnap pt "cen")
		 ang (angle ptc pt)
		 ang (cvunit ang "radians" "degree")
	   )
	   (command "UCS" "N" "Z" ang)
    )
  )
  (setq	pt	(trans pt 0 1)
	pte	(getpoint pt "\nNext point:  ")
	ang	(angle pt pte)
	ptc	(polar pte ang bubrad)
	lyrname	"RXSYSH_A______"
	lyrclr	1
	lyrlt	"CONTINUOUS"
  )
  (crlyr)
  (command "LAYER" "S" lyrname "")
  (command "LINE" pt pte "")
  (command "CIRCLE" ptc bubrad)
  (setq ptc (trans ptc 1 0))
  (command "UCS" "")
  (setq	ptl1 (polar ptc a180 bubrad)
	ptl2 (polar ptc 0 bubrad)
	ptx1 (polar ptc a90 (* (/ 1.0 12.0) getscl))
	ptx2 (polar ptc a270 (* (/ 1.0 12.0) getscl))
  )
  (command "LINE" ptl1 ptl2 "")
  (setq	lyrname	"W0NOP__A______"
	lyrclr	7
	lyrlt	"CONTINUOUS"
  )
  (crlyr)
  (command "LAYER" "S" lyrname "")
  (setq	txtt  (if txtt
		txtt
		"01"
	      )
	txtti txtt
	txtb  (if txtb
		txtb
		"2.1"
	      )
	txtbi txtb
	txtt  (getstring (strcat "\nDrawing no.:<" txtt ">:   "))
	txtb  (getstring (strcat "\nSheet no.:<" txtb ">:   "))
  )
  (if (= txtt "")
    (setq txtt txtti)
  )
  (if (= txtb "")
    (setq txtb txtbi)
  )
  (setq	txtrot	0
	txtstyl	"SIMPLEX"
	txtjus	4
	txtpt2	ptx1
	txtstr	txtt
  )
  (crtxt)
  (crent)
  (setq	txtpt2 ptx2
	txtstr txtb
  )
  (crtxt)
  (crent)
  (command "LAYER" "S" curlyr "")
  (setvar "OSMODE" curosmode)
  (princ)
)
