					;TWALL-aid for tracing walls made with double lines only
					;Scott E. Burke 9-10-01

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(defun c:twall (/ lyrname lyrst lyrclr lyrlt pt ptp ptlst ent entl)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

  (defun *error* (msg)
    (setvar "EXPERT" 0)
    (foreach n '
		(lyrname lyrst lyrclr lyrlt pt ptp ptlst ent entl)
      (set n nil)
    )
    (princ msg)
    (olderr)
    (princ)
  )

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

  (setq curosmode (getvar "OSMODE"))
  (setvar "OSMODE" 0)
  (setvar "EXPERT" 1)
  (setq
    lyrname "R0__P__AWA____"
    lyrst   0
    lyrclr  24
    lyrlt   "CONTINUOUS"
  )
  (crlyr)
  (command ".LAYER" "OFF" "*" "ON" "WALL,R0__P__AWA____" "")
  (setq
    pt	  (getpoint "\nStart point:  ")
    ptp	  pt
    ptlst (list pt)
  )
  (while
    (setq pt (getpoint pt "\nNext point:  "))
     (grvecs (list '-1 ptp pt))
     (setq
       ptlst (append ptlst (list pt))
       ptp   pt
     )
  )
  (crpl-o)
  (foreach n ptlst (setq pt n) (crvtx))
  (crpl-c)
  (crent)
  (setq
    ent	(entlast)
    pt	(getpoint "\nIndicate side for center of wall:   ")
  )
  (command ".OFFSET" "2" ent pt "")
  (entdel ent)
  (command ".PEDIT" (entlast) "W" "4" "" ".REDRAW")
  (setvar "EXPERT" 0)
  (setvar "OSMODE" curosmode)
  (princ)
)