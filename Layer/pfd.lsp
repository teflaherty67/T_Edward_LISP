;PFD-sets layers for plumbing foundation drawing 
; Scott E. Burke 2-28-99

(defun c:pfd ()
             (setvar "cmdecho" 0)
             (c:wd)
             (command "layer" "c" "135" "r0__p__awa____" 
                              "c" "86" "g$*,w$*,g2*,???????aap*,???????pf*"
                              "l" "hidden" "g$*,w$*,g2*,???????aap*,???????pf*"
                              "c" "white" "wxnop__aap____"
                              "c" "cyan" "r0__p__awabr__"
                              "c" "red" "wslab"
                              "off" "wxnop__pfi____,r0__p__awabr__,
                                     ,wxsyp__aac____,wx__p__aac____,wxnop__aap____"
                              "on" "r0__p__sslfr__,wxnop__sfn____,gxdip__sfn____,w1vent" ""
             )
             (upd1) (upd2)
             (princ)
)