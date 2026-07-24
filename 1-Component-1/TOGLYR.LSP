;TOGLYR-toggles layers on/off     Scott E. Burke  11-15-00


(defun toglyr (/ lyr lyrst)
              (foreach lyrnm lyrlst 
                       (if (tblsearch "LAYER" lyrnm)
                           (progn (setq lyr   (entget (tblobjname "LAYER" lyrnm))
                                        lyrst (cdr (assoc 62 lyr))
                                        lyrst (if lyrbg (- 0 lyrst) (abs lyrst))
                                        lyr   (subst (cons 62 lyrst) 
                                                     (assoc 62 lyr) 
                                                     lyr
                                              )
                                  )
                                  (entmod lyr)
                           )
                       )
              )
              (if lyrbg (setq lyrbg nil) (setq lyrbg T))
)