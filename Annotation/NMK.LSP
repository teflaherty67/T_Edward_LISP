;;;NMK-creates reference marks to note list  Scott E. Burke  2-12-01

(defun c:nmk ()

  (defun *error* (msg)
    (setvar "ORTHOMODE" curortho)
    (setvar "OSMODE" curosmode)
    (foreach n '(curortho lyrname  blkname  blktyp   cpt      crad
		 txtht	  curosmode	    txtstr   txtrot   txtstyl
		 txtjus	  txtpt2   attag    attprompt	      attyp
		 nt	  str	   ntp	    pt	     ang      entl
		 pte	  swid	   ewid	    ent	     elist
		)
      (set n nil)
    )
    (olderr)
    (princ)
  )

  (setvar "CMDECHO" 0)
  (setq	curortho  (getvar "ORTHOMODE")
	curosmode (getvar "OSMODE")
  )
  (setvar "OSMODE" 0)
  (getscale)
  (defun ntblk ()
    (annotlyr7)
    (setq blkname "notemark"
	  blktyp  66
    )
    (crblk-o)
    (annotlyr1)
    (setq cpt  '(0 0 0)
	  crad (* (/ 1.0 6.0) getscl)
    )
    (crcirc)
    (annotlyr7)
    (setq txtht	    (* (/ 1.0 8.0) getscl)
	  txtstr    "01"
	  txtrot    0
	  txtstyl   "simplex"
	  txtjus    4
	  txtpt2    '(0 0 0)
	  attag	    "NOTE"
	  attprompt "Note no:"
	  attyp	    0
    )
    (crat)
    (crblk-c)
    (crent)
  )
  (if (tblsearch "BLOCK" "notemark")
    nil
    (ntblk)
  )
  (setq nt "1")
  (while nt
    (setq str (strcat "\nNote No:<" nt ">   ")
	  ntp nt
	  nt  (getstring str)
	  nt  (if (= nt "")
		ntp
		nt
	      )
    )
    (princ "\nIndicate point:   ")
    (command "INSERT" "notemark" "scale" 1 pause "0" nt)
    (setvar "ORTHOMODE" 1)
    (setq pt  (getvar "LASTPOINT")
	  ang (getangle pt "\nSide for leader:   ")
    )
    (annotlyr7)
    (crpl-o)
    (setq pt (polar pt ang (* (/ 1.0 6.0) getscl)))
    (crvtx)
    (setq pt (getpoint pt "\nNext point:   "))
    (crvtx)
    (crpl-c)
    (crent)
    (setq entl (entlast))
    (setvar "ORTHOMODE" 0)
    (crpl-o)
    (crvtx)
    (setq pte  (getpoint pt "\nEnd point:   ")
	  pte  (if (osnap pte "nea")
		 (osnap pte "nea")
		 pte
	       )
	  ang  (angle pte pt)
	  pt   (polar pte ang (* getscl (/ 1.0 8.0)))
	  swid (* getscl (/ 1.0 24.0))
	  ewid 0
    )
    (crvtx)
    (setq pt pte)
    (crvtx)
    (crpl-c)
    (crent)
    (setq ent  (entlast)
	  swid nil
	  ewid nil
    )
    (command "PEDIT" ent "J" entl "" "")
  )
  (setvar "OSMODE" curosmode)
  (princ)
)


