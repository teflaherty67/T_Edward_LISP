;SLDR-creates straight leader

(defun c:sldr (/ arwid arlen ldrpt1 ldrpt3 ldrang ldrpt2)
              (setq curosmode (getvar "osmode"))
							(setvar "osmode" 0)
              (getscale)
              (annotlyr7)
              (setq arwid  (* getscl (/ 2.0 48.0))                            ;arrow width
                    arlen  (* getscl (/ 6.0 48.0))                            ;arrow length
                    ldrpt1 (getpoint "\nStart point: ")
                    ldrpt1 (if ldrsnp (osnap ldrpt1 "nea") ldrpt1)            ;option to snap leader to entity
                                                                              ;ldrsnp variable set by client function
                    ldrpt3 (getpoint ldrpt1 "\nEnd point: ")
                    ldrang (angle ldrpt1 ldrpt3)
                    ldrpt2 (polar ldrpt1 ldrang arlen)
              )
              (entmake (list '(0 . "POLYLINE") (cons 8  lyrname)))
              (entmake (list '(0 . "VERTEX")   (cons 10 ldrpt1)(cons 41 arwid)))
              (entmake (list '(0 . "VERTEX")   (cons 10 ldrpt2)))
              (entmake (list '(0 . "VERTEX")   (cons 10 ldrpt3)))
              (entmake      '((0 . "SEQEND")))
              (setq lyrname nil
                    ldrsnp  nil
              )
							(setvar "osmode" curortho)
              (princ)
)