;;;DKCLR-clearance calculator for rafters over ceiling/floor deck
;;;Scott E. Burke  5-7-02

(defun c:dkclr (/ ptch)
  (setq	run (getdist
	      "\nIndicate/Enter distance from inside plate to deck:  "
	    )
  )
  (while
    (null
      (setq ptch (progn
		   (initget 6)
		   (getreal
		     (strcat
		       "\nEnter roof pitch for indicated plate (rise component only):<"
		       (if pptch
			 (rtos pptch 2 0)
			 ""
		       )
		       ">   "
		     )
		   )
		 )
	    ptch (if ptch
		   ptch
		   pptch
		 )
      )
    )
     (princ "\nIMPROPER INPUT-TRY AGAIN")
  )
  (setq pptch ptch)
  (alert (strcat "Deck to rafter clearance:\n"
		 (rtos (- (/ (* run ptch) 12.0) 10) 4 4)
	 )
  )
  (princ)
)