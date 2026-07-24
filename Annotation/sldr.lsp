;;;SLDR-creates straight leader

(defun c:sldr (/ pt pts ewid pte ang curosmode)

  (defun *error* (msg)
    (setvar "OSMODE" curosmode)
    (foreach n '(pts pt ewid ang lyrname elist curosmode)
      (set n nil)
    )
    (princ msg)
    (olderr)
    (princ)
  )

  (setq curosmode (getvar "OSMODE"))
  (setvar "OSMODE" 0)
  (getscale)
  (annotlyr7)
  (setq pt (getpoint "\nStart point:  "))
  (if pt
    (progn (setq pts  (osnap pt "nea")
		 pt   (if (null pts)
			pt
			pts
		      )
		 ewid (* getscl (/ 2.0 48.0))
	   )
	   (crpl-o)
	   (crvtx)
	   (setq pte (getpoint pt "\nEnd point:  "))
	   (if pte
	     (progn (setq ang  (angle pt pte)
			  pt   (polar pt ang (* getscl (/ 6.0 48.0)))
			  ewid 0
		    )
		    (crvtx)
		    (setq pt pte)
		    (crvtx)
		    (crpl-c)
		    (crent)
	     )
	     (setq elist nil)
	   )
    )
  )
  (setvar "OSMODE" curosmode)
  (princ)
)