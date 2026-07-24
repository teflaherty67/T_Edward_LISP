;PLLX-creates PLAN and PLN drawings when parts of plan are xref blocks
;     or clipped xref blocks
;Scott E. Burke 5-2-01

(defun c:pllx ()

 (setq 
   varlst 
   '(lyrname lyrst lyrclr lyrlt str str1 str2 ss index
     ssblk ent entl pt ptlst ofnclst tfnclst fnclst
     pklst entblk entclip pcklst entfnc lyr0 getpts fpt
     ssclpblk entblkl
    )
 )

   (setvar "REGENMODE" 0)
   (command ".UNDO" "M")

(defun *error* (msg)
   (setvar "EXPERT" 0)
   (command)
   (command ".UNDO" "B")
   (nilvar)
   (princ msg)
   (olderr)
   (princ)
)

  (setvar "CMDECHO" 0)
  (setvar "EXPERT"  2)

  (setq 
    lyrname "Y0__P__A______"
    lyrst   0
    lyrclr  2
    lyrlt   "CONTINUOUS"
  )
  (crlyr)
  (while 
    (null
      (wcmatch
        (setq 
          str 
          (strcase 
            (getstring "\nPlan/Pln to create:(0,1,2,1A,2A,...)  ")
          ) 
        )
        "0*,1*,2*"
      )
    )
    (princ "\nInput must begin with either 0, 1 or 2!")
  )
  (setq 
    str1 (strcat "PLAN" str)
    str2 (strcat "PLN"  str)
  )
  (command 
    ".LAYER" 
      "OFF" 
        "*"
      "ON" 
        "*CXOTP*,*G$_*,*G$OTP__A*,*G0*,*G1_*,*G1M*,*G2*,*GA*,*GEX*,*GP,*GPX,
        ,*GX__P__A*,*GX__P__P*,*GXHAP*,*GXSTP__P*,*R0*,*R1__P*,*RW,
        ,*RXTOP__A*,*W,*W$*,*W0__E*,*W0__P__A*,*W0__P__P*,*W0O*,*W0T*,*W1*,
        ,*W2*,*WA*,*WNX,*WO*,*WP,*WX_*,*WXO*,
        "
      ""
  )
  (princ (strcat "\nSelect items to make the block " str1
                 " and the overlay block "           str2
         )
  ) 
  (setq ss (ssget))
  (command ".XREF" "B" "###-FLOOR#*,###-FLOOROPT*,###-PART#*,XREF*")
  (command ".WBLOCK" str1 "" "0,0" ss "" ".OOPS")

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

 (defun lyr0 ()
  (setq 
    index  (sslength ss)
    ssblk  (ssadd)
  )
  (while 
    (> index 0)
    (setq 
      index (- index 1)
      ent   (ssname ss index)
      entl  (entget ent)
    )
    (if
      (= (cdr (assoc 0 entl)) "INSERT")
      (setq ssblk (ssadd ent ssblk))
      (progn
        (setq 
          entl
          (subst (cons 8 "0") (assoc 8 entl) entl)
        )
        (entmod entl)
      )
    )
  )
 )

 (defun getpts ()
  (while 
    (= 
      (cdr 
        (assoc 0 (setq entl (entget (setq ent (entnext ent)))))
      )
      "VERTEX"
    )
    (setq pt (cdr (assoc 10 entl)))
    (if 
      ptlst 
      (setq ptlst (append ptlst (list pt))) 
      (setq ptlst (list pt))
    )
  )
 )

 (defun fpt ()
  (if 
    tfnclst
    (progn 
      (setq 
        ofnclst tfnclst 
        tfnclst  (cdr tfnclst)
      )
      (car ofnclst)
    )
    (progn
      (setq 
        tfnclst fnclst
        ofnclst tfnclst
        tfnclst (cdr tfnclst)
      )
      (car ofnclst)
    )
  )
 )

  (command 
    ".LAYER" 
      "OFF" 
        "*"
      "ON"
      "*R0__P__AWA____,*CXOTP__AWA____,*W0__P__A______,
      ,*W1__P__ACL____,*R0__P__AWABR__,*W0__P__ACALW__,
      "
    ""
  )
  (setq
    pklst
    '((-4 . "<OR")
        (-4 . "<AND")
          (8 . "*R0__P__AWA____,*CXOTP__AWA____,
               ,*W0__P__A______,*W1__P__ACL____,
               ,*R0__P__AWABR__,*W0__P__ACALW__,
               "
          )
          (-4 . "<NOT")
            (0 . "INSERT")
          (-4 . "NOT>")
        (-4 . "AND>")
        (-4 . "<AND")
          (0 . "INSERT") 
          (2 . "###-FLOOR#*,###-FLOOROPT*,###-PART#*,XREF*")
        (-4 . "AND>")
      (-4 . "OR>")
     )
    ss 
    (ssget "P" pklst)
  )
  (if ss (lyr0))
  (if
    ssblk
    (progn
      (setq index (sslength ssblk))
      (while 
        (> index 0)
        (setq index  (- index 1)
              entblk (ssname ssblk index)
        )
        (command 
          ".LAYER" "S" "Y0__P__A______" ""
          ".XCLIP" entblk "" "P" (command)
        )
        (if
          (and
            (= (cdr (assoc 0 (entget (entlast)))) "POLYLINE")
            (= (cdr (assoc 8 (entget (entlast)))) "Y0__P__A______")
          )
          (progn
            (entdel (entlast))
            (setq ssclpblk (ssadd)
                  ssclpblk (ssadd entblk ssclpblk)
            )
            (setq entblkl
              (append (entget entblk) '((60 . 1)))
            )
            (entmod entblkl)
          )
          (progn
            (command "EXPLODE" entblk)
            (setq ss (ssget "P" pklst)) 
            (if ss (command "CHANGE" ss "" "P" "LA" "0" ""))
          )
        )
      )
    )
  )
  (if ssclpblk
    (progn
      (setq index (sslength ssclpblk))
      (while (> index 0)
        (setq index  (- index 1)
              entblk (ssname ssclpblk index)
              entblkl 
               (subst '(60 . 0) 
                      (assoc 60 (entget entblk))
                      (entget entblk)
               )
        )
        (entmod entblkl)
        (command 
          ".LAYER" "S" "Y0__P__A______" ""
          ".XCLIP" entblk "" "P" (command)
        )
        (setq ent (entlast) entclip ent)
        (getpts)
        (setq pcklst ptlst ptlst nil)
        (command "OFFSET" "1" entclip (getvar "LIMMIN") "")
        (setq ent (entlast) entfnc ent)
        (getpts)
        (entdel entfnc)
        (setq fnclst ptlst ptlst nil)
        (command 
          ".EXPLODE" entblk
          ".TRIM" entclip "" "F"
            (fpt)(fpt)(fpt)(fpt)(fpt)(fpt)(fpt)(fpt)(fpt)(fpt)
            (fpt)(fpt)(fpt)(fpt)(fpt)(fpt)(fpt)(fpt)(fpt)(fpt)
            (fpt)(fpt)(fpt)(fpt)(fpt)(fpt)(fpt)(fpt)(fpt)(fpt)
            ""
            ""
        )
        (setq 
          ss 
           (ssget "CP" fnclst '((-4 . "<NOT")
                                 (-4 . "<OR") 
                                   (8 . "Y0__P__A______")
                                   (0 . "INSERT")
                                 (-4 . "OR>")
                                (-4 . "NOT>")
                               )
          )
        )
        (if ss (lyr0))
      )
    )
  ) 
  (setq ss (ssget "X" '((8 . "0")
                        (-4 . "<NOT")
                        (0 . "INSERT")
                        (-4 . "NOT>")
                       )
           )
  )
  (command ".WBLOCK" str2 "" "0,0" ss "" ".OOPS")
  (command ".UNDO" "B")
  (setvar "EXPERT" 0)
  (nilvar)
  (princ)
)