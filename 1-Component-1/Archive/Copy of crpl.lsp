;CRPL-creates polyline  Scott E. Burke 1-31-01

(defun crpl ()
       (entmake (list '(0 . "POLYLINE") (cons 8 lyrname)))
           (dvtx) ;defined in function making call to crpl
                  ;sets local variables swid, ewid, blg if required
                  ;makes call to vtx
       (entmake '((0 . "SEQEND")))
       (princ)
)


;vtx-constructs vertex data

(defun vtx (/ vdata)
       (setq vdata (list '(0 . "VERTEX") (cons 10 pt))                  ;point
             vdata (if swid (append vdata (list (cons 40 swid))) vdata) ;starting width
             vdata (if ewid (append vdata (list (cons 41 ewid))) vdata) ;ending width
             vdata (if blg  (append vdata (list (cons 42 blg)))  vdata) ;bulge
       )
       (entmake vdata)
)