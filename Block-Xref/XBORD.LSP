;XBORD-replaces drawing border with newly renamed border 
;Scott E. Burke 3-14-01

(defun c:xbord ()
  (setvar "CMDECHO" 0)
  (if (setq ss (ssget "X" '((0 . "INSERT") (2 . "*-bord,*bord"))))
      (progn 
        (setq  ent  (ssname ss 0)
               onam (cdr (assoc  2 (entget ent)))
               pt   (cdr (assoc 10 (entget ent)))
               scl  (cdr (assoc 41 (entget ent)))
        )
        (while 
          (null 
            (findfile 
              (setq nam  
                (strcat (getstring "\nNew plan no:  ")
                        "-bord.dwg"
                )
              )
            )
          )
          (princ "\nFile not found!!")
        )
        (command ".XREF" "D" onam
                 ".XREF" "A" nam pt scl scl "0"
        )
      )
      (princ "\nNo existing border to replace!!")
  )
  (princ)
)  