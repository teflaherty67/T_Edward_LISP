;Compuserve ACAD forum download.
;
; The dtr function converts degrees to radians
;
(defun dtr (a)
   (* pi (/ a 180.0))
)
;
; The rtd function converts radians to degrees
;
(defun rtd (a)
   (/ (* a 180.0) pi)
)

;;; Allows you to scale groups of blocks by either entering the actual
;;; scale factor, a multiplicative scale factor, or values for the X, Y
;;; and Z scale factors.  Each block is then scaled around its insertion
;;; point.

(defun c:scblk (/ alive entname crot p1 p2 option)
 (setq z:lastfunc (list "Scale blocks" (list (read "c:scblk"))))
     (setq index 0)
     (princ "Select all of the blocks to scale...")
     (setq sset (ssget '((0 . "insert"))))
     (initget "A M X")
     (setq option (getstring "Actual, Multiplicative, or Xyz scale factor [Actual]: "))
     (if (= option "") (setq option "A"))
     (setq option (strcase option))
     (cond
       ((= option "A")
         (setq scale (getreal "Enter the new scale factor for all blocks: "))
       )
       ((= option "M")
         (setq factor (getreal "Enter a mulitplicative scale factor for all blocks: "))
       )
       ((= option "X")
         (setq newx (getreal "X scale factor: "))
         (setq newy (getreal "Y scale factor: "))
         (setq newz (getreal "Z scale factor: "))
       )
     )
     (setq index 0)
     (while (< index (sslength sset))
       (setq ename (ssname sset index))
       (setq elist (entget ename))
       (setq xlist (assoc 41 elist))
       (setq ylist (assoc 42 elist))
       (setq zlist (assoc 43 elist))
       (setq xscale (cdr xlist))
       (setq yscale (cdr ylist))
       (setq zscale (cdr zlist))
       (cond
         ((= option "A")
           (setq ipt (cdr (assoc 10 elist)))
           (command "scale" ename "" ipt (/ scale xscale))
         )
         ((= option "M")
           (setq ipt (cdr (assoc 10 elist)))
           (command "scale" ename "" ipt factor)
         )
         ((= option "X")
           (setq newxlist (cons 41 newx))
           (setq newylist (cons 42 newy))
           (setq newzlist (cons 43 newz))
           (setq newelist (subst newxlist xlist elist))
           (setq newelist (subst newylist ylist newelist))
           (setq newelist (subst newzlist zlist newelist))
           (entmod newelist)
           (entupd ename)
         )
       )
       (setq index (+ index 1))
     )
 (princ)
)