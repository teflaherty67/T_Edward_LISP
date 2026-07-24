;BORDFIX-sets layers for Trendmaker title block
;Scott E. Burke  9-4-01

(defun c:bordfix (/ ss index lyrst lyrlt lyrclr lyrname entl assignlay)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
 (defun assignlay ()
   (if ss
     (while 
       (> index 0)
       (setq 
         index 
           (- index 1)
         entl  
           (entget (ssname ss index))
         entl  
           (subst (cons 8 lyrname) (assoc 8 entl) entl)
         entl
           (subst '(62 . 256) (assoc 62 entl) entl)
       )
       (entmod entl)
     )
   )
 )
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
  (foreach n '(1 2 3 7 8)
    (setq 
      ss 
        (ssget "X" 
          (list 
            (cons 62 n) 
            '(-4 . "<NOT")
             '(8 . "DEFPOINTS")
            '(-4 . "NOT>")
          )
        )
      index
        (if ss (sslength ss))
      lyrst
        0
      lyrlt
        "CONTINUOUS"
      lyrclr
        n
      lyrname
        (cond
          ((= n 1) "BORD-RED")
          ((= n 2) "BORD-YELLOW")
          ((= n 3) "BORD-GREEN")
          ((= n 7) "BORD-WHITE")
          ((= n 8) "BORD-GRAY")
        )
    )
    (crlyr)
    (assignlay)
  )
  (setq ss      (ssget "X" '((8 . "W0__P__A______")))
        index   (if ss (sslength ss))
        lyrname "BORD-WHITE"
  )
  (assignlay)
  (princ)
)