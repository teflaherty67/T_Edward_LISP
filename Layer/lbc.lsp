;LBC-displays layers by color entered at prompt
;Scott E. Burke  7-12-01

(defun c:lbc (/ clr lyrlst lyrstr)

 (defun *error* (msg)
    (setvar "EXPERT" 0)
    (princ msg)
    (olderr)
    (princ)
 )

  (setvar "CMDECHO" 0)
  (setvar "EXPERT"  1)
  (while
    (or
      (null
        (wcmatch
          (setq
            clr
              (strcase
                (getstring "\nColor to display:  ")
              )
          )
          (strcat 
            "R,Y,G,C,B,M,W,RED,YELLOW,GREEN"
            "CYAN,BLUE,MAGENTA,WHITE,[1-9],##,###"
          )
        )
      )
      (> (atoi clr) 255) 
    )
    (princ "\nInvalid color designation: try again")
  )
  (setq
    clr
      (cond
        ((or (= clr "R") (= clr "RED"))     1)
        ((or (= clr "Y") (= clr "YELLOW"))  2)
        ((or (= clr "G") (= clr "GREEN"))   3)
        ((or (= clr "C") (= clr "CYAN"))    4)
        ((or (= clr "B") (= clr "BLUE"))    5)
        ((or (= clr "M") (= clr "MAGENTA")) 6)
        ((or (= clr "W") (= clr "WHITE"))   7)
        (T (atoi clr))
      )
    lyrlst
      (tblnext "LAYER" T)
  )
  (while
    lyrlst
      (if 
        (= (cdr (assoc 62 lyrlst)) clr)
        (if 
          lyrstr
          (setq 
            lyrstr 
              (strcat
                (cdr (assoc 2 lyrlst)) 
                "," 
                lyrstr
              )
          )
          (setq lyrstr (cdr (assoc 2 lyrlst)))
        )
      )
      (setq lyrlst (tblnext "LAYER"))
  )
  (command ".LAYER" "OFF" "*" "ON" lyrstr "")
  (setvar "EXPERT" 0)
  (princ)
)