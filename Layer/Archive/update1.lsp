;update functions-update entity display after layer toggle
;Scott E. Burke 8-31-99
(defun upd1 ()
            ;(setq ss (ssget "X" '((0 . "insert"))))
            (setq ss (ssget "X" '((2 . "*dw*,*kt*,*ck*,*ov*,*toi*,*tbm*,*shh*,*ped*,*sink*,*bath*,*lau*,*cs*"))))
            (setq index (sslength ss))
            (repeat (sslength ss) (fu))
            (setq ss nil)
)

(defun upd2 () 
            ;(setq ss (ssget "X" '((8 . "*g$*,*g0*,*g1*,*g2*,gx_*,*w$*,*w0__p*"))))
            (setq ss (ssget "X" '((8 . "*G$__p__pfi*,*G0__p__aap____,*G0__p__pfi____,
                                       ,*G1mhp__aap____,*g2*,gx_*,*w$*,*W0__p__aap____,
                                       ,*W0tgsh_a______,*W0ttp__a______"))))
            (setq index (sslength ss))
            (repeat (sslength ss) (fu))
            (setq ss nil)
)

(defun fu (/ ent)
          (setq index (- index 1))
          (setq ent (ssname ss index))
          (entupd ent)
)