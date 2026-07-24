;;;WSMK-places and annotates Windstorm section marks  Scott E. Burke 6-15-00 modified Rodney Gaines 3-30-03

(defun c:wsmk (/      pt     rot    ptu	   ang	  dis	 pt1	pt2
	       cly    thk    prmpt1 prmpt2 drwnot ss	 2pt	pick
	       shtnot curosmode
	      )

  (defun *error* (msg)
    (setvar "OSMODE" curosmode)
    (foreach n '
		(pt	 rot	 ptu	 ang	 dis	 pt1
		 pt2	 cly	 thk	 prmpt1	 prmpt2	 drwnot
		 ss	 2pt	 pick	 shtnot	 curosmode
		)
      (set n nil)
    )
    (princ msg)
    (olderr)
    (princ)
  )

  (setvar "cmdecho" 0)
  (setq curosmode (getvar "OSMODE"))
  (setvar "OSMODE" 0)
  (getscale)
  (setq pt (getpoint "\nIndicate point: "))
  (prompt "\nRotation: ")
  (command "insert" "wsecmark" "scale" getscl pt pause)
  (setq	rot (cdr (assoc 50 (entget (entlast))))
	rot (cvunit rot "radians" "degree")
  )
  (command "ucs" "n" "z" rot)
  (setvar "orthomode" 1)
  (setq	ptu (trans pt 0 1)
	ang (getangle ptu "\nIndicate leg side: ")
	dis (/ 9.0 48.0)
	dis (* dis getscl)
	pt1 (polar ptu ang dis)
	pt2 (getpoint pt1 "\nNext point: ")
	cly (getvar "clayer")
	thk (/ 1.0 48.0)
	thk (* thk getscl)
	ss  (ssadd)
	2pt (trans (polar pt2 ang dis) 1 0)
  )
  (ssadd (entlast) ss)
  (command "layer" "s" "WINDSTORM" "")
					;(command "linetype" "s" "center" "")
  (command "pline" pt1 "w" thk "" pt2 "")
					;(command "linetype" "s" "bylayer" "")
  (command "layer" "s" cly "")
  (command "ucs" "")
  (setq	drwno  (if drwno
		 drwno
		 "01"
	       )
	shtno  (if shtno
		 shtno
		 "WS2"
	       )
	prmpt1 (strcat "\nDrawing no.:<" drwno "> ")
	prmpt2 (strcat "\nSheet no.:<" shtno "> ")
	drwnot (getstring prmpt1)
	drwno  (if (= drwnot "")
		 drwno
		 drwnot
	       )
	shtnot (getstring prmpt2)
	shtno  (if (= shtnot "")
		 shtno
		 shtnot
	       )
  )
  (command "insert" "wseclabel" pt getscl "" "0" drwno shtno)
  (ssadd (entlast) ss)
  (initget "Yes No")
  (setq pick (getkword "\nOpposite end mark? Yes/<No>"))
  (if (= pick "Yes")
    (command "copy" ss "" pt 2pt)
  )
  (c:wsmk)
  (princ)
)