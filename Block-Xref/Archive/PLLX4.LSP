;PLLX-creates PLAN and PLN drawings when parts of plan are blocks
;     or clipped blocks
;Scott E. Burke 8-15-01

(defun c:pllx ()

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

 (defun *error* (msg)
   (setvar "EXPERT" 0)
   (command)
   (command ".UNDO" "B")
   (nilvar)
   (princ msg)
   (olderr)
   (princ)
 )

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

  (setq 
    varlst 
    '(varlst index ssent ssblk ssclpblk ent entclp entl entmpl ptx
      nwent sspln ptx1 pty1 entl ptx2 pty2 ptxsub ptysub pt ptlst
      ofnclst tfnclst lyrname lyrst lyrclr lyrlt sspln str str1 str2 
      pick mkplan ss entclip pcklst ptlst entfnc fnclst index1
      mksets mkent entsort blkents getpts fpt sspick mirx miry
      ang1 ang2
     )
  )

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

  (setvar "REGENMODE" 0)
  (setvar "CMDECHO" 0)
  (setvar "EXPERT"  2)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

 (defun mksets ()
   (setq 
     index    (sslength sspick)
     ssent    (ssadd)
     ssblk    (ssadd)
     ssclpblk (ssadd)
   )
   (while 
     (> index 0)
     (setq 
       index  (- index 1)
       ent    (ssname sspick index)
       entclp ent
       entl   (entget ent)
     )
     (cond
       ((= (cdr (assoc 0 entl)) "INSERT")
        (if
          (and
            (assoc 360 entl)
            (= 
              (cdr 
                (assoc 71 
                  (entget
                    (repeat 3 
                      (setq ent (cdr (assoc 360 (entget ent))))
                    )
                  )
                )
              )
              1
            )
          )
          (setq ssclpblk (ssadd entclp ssclpblk))
          (setq ssblk    (ssadd entclp ssblk))
        )
       )
       (T (setq ssent (ssadd ent ssent)))
     )
   )
   (setq entclp nil)
 )

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

 (defun mkent () 
   (setq entmpl 
     (subst 
       (if entclp '(8 . "plntemp") '(8 . "0")) 
       (assoc 8 entl) 
       entl
     )
   )
   (entmake
     (cond
       ((and
          (or ptxsub ptysub)
          (wcmatch 
            (cdr (assoc 0 entmpl)) 
            "ARC,CIRCLE,ELLIPSE,VERTEX"
          )
        )
        (if
          (wcmatch (cdr (assoc 0 entmpl)) "ARC")
          (progn
            (angcalc)
            (setq ang1 (cdr (assoc 50 entmpl))
                  ang2 (cdr (assoc 51 entmpl))
            )
            (cond
              ((and mirx (null miry))
               (setq ang1 (+ ang1 a90) ang2 (+ ang2 a90))
              )
              ((and miry (null mirx))
               (setq ang1 (- ang1 a90) ang2 (- ang2 a90))
              )
              ((and mirx miry)
               (setq ang1 (- ang1 pi) ang2 (- ang2 pi))
              )
              (T nil)
            )
            (unangcalc)
            (setq 
              entmpl
                (subst (cons 50 ang1) (assoc 50 entmpl) entmpl)
              entmpl
                (subst (cons 51 ang2) (assoc 51 entmpl) entmpl)
            )
          )
        )
        (setq 
          ptx
            (if miry
              (-
                (+ (nth 1 (assoc 10 entmpl)) ptxsub)
                (* (- (nth 1 (assoc 10 entmpl)) ptx2) 2)
              )
              (+ (nth 1 (assoc 10 entmpl)) ptxsub)
            )
          pty
            (if mirx
              (-
                (+ (nth 2 (assoc 10 entmpl)) ptysub)
                (* (- (nth 2 (assoc 10 entmpl)) pty2) 2)
              )
              (+ (nth 2 (assoc 10 entmpl)) ptysub)
            )
        )
        (subst (list '10 ptx pty '0) (assoc 10 entmpl) entmpl)
       )
       ((and
          (or ptxsub ptysub)
          (wcmatch (cdr (assoc 0 entmpl)) "LINE")
        )
        (setq 
          ptx
            (if miry
              (-
                (+ (nth 1 (assoc 10 entmpl)) ptxsub)
                (* (- (nth 1 (assoc 10 entmpl)) ptx2) 2)
              )
              (+ (nth 1 (assoc 10 entmpl)) ptxsub)
            )
          pty
            (if mirx
              (-
                (+ (nth 2 (assoc 10 entmpl)) ptysub)
                (* (- (nth 2 (assoc 10 entmpl)) pty2) 2)
              )
              (+ (nth 2 (assoc 10 entmpl)) ptysub)
            )
        )
        (setq entmpl
          (subst (list '10 ptx pty '0) (assoc 10 entmpl) entmpl)
        )
        (setq 
          ptx
            (if miry
              (-
                (+ (nth 1 (assoc 11 entmpl)) ptxsub)
                (* (- (nth 1 (assoc 11 entmpl)) ptx2) 2)
              )
              (+ (nth 1 (assoc 11 entmpl)) ptxsub)
            )
          pty
            (if mirx
              (-
                (+ (nth 2 (assoc 11 entmpl)) ptysub)
                (* (- (nth 2 (assoc 11 entmpl)) pty2) 2)
              )
              (+ (nth 2 (assoc 11 entmpl)) ptysub)
            )
        )
        (subst (list '11 ptx pty '0) (assoc 11 entmpl) entmpl)
       )
       (entmpl)
     )
   )
   (if 
     (null entclp) 
     (setq nwent (entlast)
           sspln (ssadd nwent sspln)
     )
   )  
 )

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

 (defun entsort ()
   (cond
     ((and
        (wcmatch
          (cdr (assoc 8 entl))
          "*R0__P__AWA____,*CXOTP__AWA____,*W0__P__A______,
          ,*W1__P__ACL____,*R0__P__AWABR__,*W0__P__ACALW__,
          ,*W0__P__AST____,
          "
        )
        (null (wcmatch (cdr (assoc 0 entl)) "INSERT,SOLID,TEXT"))
      )
      (mkent)
     )
     (T nil)
   )
 )

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

 (defun blkents ()
   (setq 
     ptx1   (cadr  (assoc 10 entl))
     pty1   (caddr (assoc 10 entl))
     mirx   (if
              (or 
                (equal (cdr (assoc 50 entl)) pi 0.0001)
                (< (cdr (assoc 42 entl)) 0)
              )
              T
            )
     miry   (if
              (or 
                (and
                  (< (cdr (assoc 41 entl)) 0)
                  (equal (cdr (assoc 50 entl)) 0 0.0001)
                )
                (and
                  (>= (cdr (assoc 41 entl)) 0)
                  (equal (cdr (assoc 50 entl)) pi 0.0001)
                )
              )
              T
            )
     entl   (entget (tblobjname "BLOCK" (cdr (assoc 2 entl))))
     ptx2   (cadr  (assoc 10 entl))
     pty2   (caddr (assoc 10 entl))
     ptxsub (- ptx1 ptx2)
     ptysub (- pty1 pty2)
   )
   (while
     (or
       (if (and
             (assoc -2 entl)
             (null (wcmatch (cdr (assoc 0 entl)) "SEQEND"))
           )
           (setq ent (cdr (assoc -2 entl)))
       )
       (if (entnext ent) (setq ent (entnext ent)))
     )
     (setq entl (entget ent))
     (entsort)
   )
   (setq ptxsub nil ptysub nil mirx nil miry nil)
 )

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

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

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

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

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

  (setq 
    lyrname "cliptemp"
    lyrst   0
    lyrclr  2
    lyrlt   "CONTINUOUS"
  )
  (crlyr)
  (setq 
    lyrname "plntemp"
    lyrst   0
    lyrclr  6
    lyrlt   "CONTINUOUS"
  )
  (crlyr)
  (setq sspln (ssadd))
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
  (command ".UNDO" "M")
  (command 
    ".LAYER"
      "OFF" "*"
      "ON" 
        "*CXOTP*,*G$_*,*G$OTP__A*,*G0*,*G1_*,*G1M*,*G2*,*GA*,*GEX*,*GP,*GPX,
        ,*GX__P__A*,*GX__P__P*,*GXHAP*,*GXSTP__P*,*R0*,*R1__P*,*RW,
        ,*RXTOP__A*,*W,*W$*,*W0__E*,*W0__P__A*,*W0__P__P*,*W0O*,*W0T*,*W1*,
        ,*W2*,*WA*,*WNX,*WO*,*WP,*WX_*,*WXO*,cliptemp,plntemp,
        "
      "OFF" "B*,*|B*,M*,*|M*,Y*,*|Y*"
      ""
  )
  (initget "Yes No")
  (setq pick 
    (getkword 
      (strcat "\nWould you like to only make " str2 
              "?(much faster process) <Yes>/No, make " str1 " also   "
      )
    )
  )
  (if
    (or (null pick) (= pick "Yes"))
    (princ (strcat "\nSelect items to make the block " str1))
    (progn  
      (princ (strcat "\nSelect items to make the block " str1
                     " and the overlay block "           str2
             )
      )
      (setq mkplan T)
    )
  ) 
  (while 
    (null (setq sspick (ssget)))
    (princ "\nNothing selected - try again")
  )
  (if mkplan
    (command ".XREF" "B" "###-FLOOR#*,###-FLOOROPT*,###-PART#*,XREF*"
             ".WBLOCK" str1 "" "0,0" sspick "" 
             ".OOPS"
    )
  )
  (mksets)
  (command ".LAYER" "OFF" "*" "ON" "0,cliptemp,plntemp" "")
  (if ssclpblk
    (progn
      (setq index (sslength ssclpblk))
      (while (> index 0)
        (setq index  (- index 1)
              entclp (ssname ssclpblk index)
              entl   (entget entclp)
        )
        (blkents)
        (command ".LAYER" "S" "cliptemp" ""
                 ".XCLIP" entclp "" "P"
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
          ".TRIM" entclip "" "F"
            (fpt)(fpt)(fpt)(fpt)(fpt)(fpt)(fpt)(fpt)(fpt)(fpt)
            (fpt)(fpt)(fpt)(fpt)(fpt)(fpt)(fpt)(fpt)(fpt)(fpt)
            (fpt)(fpt)(fpt)(fpt)(fpt)(fpt)(fpt)(fpt)(fpt)(fpt)
            ""
            ""
        )
        (entdel entclip)
        (if (setq ss (ssget "CP" fnclst))
          (progn
            (setq index1 (sslength ss))
            (while (> index1 0)
              (setq index1 (- index1 1)
                    entl   (entget (ssname ss index1))
                    entl   (subst 
                             '(8 . "0")
                             (assoc 8 entl)
                             entl
                           )
              )
              (entmod entl)
              (setq sspln (ssadd (cdr (assoc -1 entl)) sspln))
            )
          )
        )
        (setq entclp nil
              tfnclst nil
              ss (ssget "X" '((8 . "plntemp")))
        )
        (if ss (command ".ERASE" ss "")) 
      )
    )
  )
  (if ssblk
    (progn
      (setq index (sslength ssblk))
      (while (> index 0)
        (setq index (- index 1)
              entl  (entget (ssname ssblk index))
        )
        (blkents)
      )
    )
  )
  (if ssent
    (progn
      (setq index (sslength ssent))
      (while (> index 0)
        (setq index (- index 1)
              entl  (entget (ssname ssent index))
        )
        (entsort)
        (if
          (wcmatch (cdr (assoc 0 entl)) "POLYLINE")
          (while
            (wcmatch 
              (cdr 
                (assoc 0 
                  (setq entl (entget (entnext (cdr (assoc -1 entl)))))
                )
              )
              "VERTEX,SEQEND"
            )
            (entsort)
          )
        )
      )
    )
  )
  (command ".WBLOCK" str2 "" "0,0" sspln "")
  (command ".UNDO" "B")
  (setvar "EXPERT" 0)
  (nilvar) 
  (princ)
)