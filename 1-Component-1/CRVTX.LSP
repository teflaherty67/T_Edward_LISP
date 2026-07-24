;CRVTX-constructs vertex data for polyline construction  Scott E. Burke 2-7-01

(defun crvtx ()
       (setq edata (list '(0 . "VERTEX") (cons 10 pt))                  ;point
             edata (if swid (append edata (list (cons 40 swid))) edata) ;starting width
             edata (if ewid (append edata (list (cons 41 ewid))) edata) ;ending width
             edata (if blg  (append edata (list (cons 42 blg)))  edata) ;bulge
       )
       (entlist)
       (princ)
)