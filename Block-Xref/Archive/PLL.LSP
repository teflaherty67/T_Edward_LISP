;PLL-creates PLAN and PLN drawings when parts of plan are blocks
;    or clipped blocks
;Scott E. Burke 10-1-01

(defun c:pll ()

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
    '(varlst index ssent ssblk ssclpblk ent entclp entl pt ptxb ptyb
      ptx pty entmpl rad angs ange ptb ptsb pteb ptxb ptyb nwent sspln
      mir rot ang len m00 m01 m03 m10 m11 m13 ptlst ofnclst tfnclst
      lyrname lyrst lyrclr lyrlt str str1 str2 pick mkplan sspick
      pcklst entfnc fnclst ss index1 entclp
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

 (defun ptrans (edat)
   (setq
     pt
       (progn
         (setq ptxb (cadr  (assoc edat entmpl))
               ptyb (caddr (assoc edat entmpl))
               ptx  (+ (* m00 ptxb) (* m01 ptyb) m03)
               pty  (+ (* m10 ptxb) (* m11 ptyb) m13)
         )
         (list ptx pty 0.0)
       )
     entmpl
       (subst (cons edat pt) (assoc edat entmpl) entmpl)
   )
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
     (if m00
       (cond
         ((wcmatch (cdr (assoc 0 entmpl)) "ARC")
          (setq 
            rad    (cdr (assoc 40 entmpl))
            angs   (cdr (assoc 50 entmpl))
            ange   (cdr (assoc 51 entmpl))
            ptb    (cdr (assoc 10 entmpl))
            ptsb   (polar ptb angs rad)
            pteb   (polar ptb ange rad)
            ptxb   (car  ptb)
            ptyb   (cadr ptb)
            ptx    (+ (* m00 ptxb) (* m01 ptyb) m03)
            pty    (+ (* m10 ptxb) (* m11 ptyb) m13)
            ptb    (list ptx pty 0.0)
            ptxb   (car  ptsb)
            ptyb   (cadr ptsb)
            ptx    (+ (* m00 ptxb) (* m01 ptyb) m03)
            pty    (+ (* m10 ptxb) (* m11 ptyb) m13)
            ptsb   (list ptx pty 0.0)
            ptxb   (car  pteb)
            ptyb   (cadr pteb)
            ptx    (+ (* m00 ptxb) (* m01 ptyb) m03)
            pty    (+ (* m10 ptxb) (* m11 ptyb) m13)
            pteb   (list ptx pty 0.0)
            angs   (if (< mir 0) (angle ptb pteb) (angle ptb ptsb))
            ange   (if (< mir 0) (angle ptb ptsb) (angle ptb pteb))
            entmpl (subst (cons 50 angs) (assoc 50 entmpl) entmpl)
            entmpl (subst (cons 51 ange) (assoc 51 entmpl) entmpl)
          )
          (ptrans 10)
         )
         ((wcmatch (cdr (assoc 0 entmpl)) "LINE")
          (ptrans 10)
          (ptrans 11)
         )
         ((wcmatch (cdr (assoc 0 entmpl)) "CIRCLE,VERTEX")
          (ptrans 10)
         )
         ((wcmatch (cdr (assoc 0 entmpl)) "POLYLINE,SEQEND")
          entmpl
         )
       )
       entmpl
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
     pt   (cdr   (assoc 10 entl))
     mir  (cdr   (assoc 41 entl))
     rot  (cdr   (assoc 50 entl))
     entl (entget (tblobjname "BLOCK" (cdr (assoc 2 entl))))
     ptb  (cdr   (assoc 10 entl))
     ptb  (list 
            (- (car  pt) (car  ptb)) 
            (- (cadr pt) (cadr ptb)) 
            0.0
          )
     ang  (+ (angle pt ptb) rot)
     len  (distance pt ptb)
     pt   (polar pt ang len)
     pt   (if 
            (< mir 0)
            (polar pt rot (* (cadr (assoc 10 entl)) 2))
            pt
          )
     m00  (cos rot)
     m01  (sin rot)
     m03  (car  pt)
     m10  (sin rot)
     m11  (cos rot)
     m13  (cadr pt)
   )
   (cond
     ((> mir 0) (setq m01 (- m01)))
     ((< mir 0) (setq m00 (- m00) m01 (- m01) m10 (- m10)))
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
   (setq m00 nil)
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
          ".LAYER" "OFF" "0" "" 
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
        (command ".LAYER" "ON" "0" "")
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