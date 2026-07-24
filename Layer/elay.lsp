;ELAY-sets layers for glass to wall energy calculation
;Scott E. Burke  10-26-01

(defun c:elay (/ lyr lyrent lyrclr lyrlt)
  (while
    (setq 
      lyr 
        (tblnext "LAYER" (if lyr nil T))
    )
    (setq 
      lyrent 
        (entget (tblobjname "LAYER" (cdr (assoc 2 lyr))))
      lyrclr
        (cdr (assoc 62 lyrent))
      lyrlt
        (cdr (assoc 6 lyrent))
    )
    (if
      (or
        (and
          (= (abs lyrclr) 1)
          (wcmatch lyrlt "CONTINUOUS,CENTER")
        )
        (and 
          (= (abs lyrclr) 7)
          (wcmatch lyrlt "CONTINUOUS")
          (wcmatch 
            (cdr (assoc 2 lyrent)) 
            "*W0OTE__AGL____,*W0__E__ACRFAH_,*W0__E__ACRFAG_"
          )
        )
      )
      (setq 
        lyrent 
          (subst (cons 62 (abs lyrclr)) (assoc 62 lyrent) lyrent)
      )
      (setq 
        lyrent 
          (subst (cons 62 (- (abs lyrclr))) (assoc 62 lyrent) lyrent)
      )
    )
    (entmod lyrent)
  )
  (princ)
)