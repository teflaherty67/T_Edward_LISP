;FDTNLAYER.lsp-sets layers for plumbing/foundation drawings
;Scott E. Burke 9-1-99
(defun fdtnlayer ()
                 (command "layer" "m" "w0__p__a______"
                                  "c" "135" "*r0__p__awa____" 
                                  "c" "86" "*g$*,*w$*,*g2*,*???????aap*,*???????pf*"
                                  "l" "hidden" "*g$*,*w$*,*g2*,*???????aap*,*???????pf*"
                                  "c" "white" "*wxnop__aap____"
                                  "c" "cyan" "*r0__p__awabr__,*wslab"
                                  "c" "253" "*w1__p__awa____"
                                  "c" "red" "wslab"   
		                      "off" "*" "y"
		                      "on" "*g$__p__pf*,*g$otp__aap*,*g0__p__aap*,*g0__p__pfi*,
                                       ,*g1mhp__aap*,*g2__p__aap*,*g2otp__aap*,*gx__p__aap*,*gxdie__a*,
                                       ,*gxdip__sfn*,*gxstp__p*,*r0__p__awa_*,*r0t?sh_a*,
                                       ,*R0ttp__a*,*r0ttsh_a*,*ra__psfr*,*ra__rsfr*,
                                       ,*w$__p__pfi*,*w$otp__pfi*,*w0__p__aap*,
                                       ,*w0t?sh_a*,*w0ttp__a*,*w1vent,*w2__ca*,
                                       ,*bord*,*g1__p_osfn*,*gxsyp__1fn*,*r0__p__sfwfr*,
                                       ,*r0__p__sslfr*,*r0plfnote,*r1plfnote,*w0__p__sslle*,*w1__p__sfnbe*,
                                       ,*w9__p__sslle*,*wxsyp__1fn*,*wxnop__sfn*,*wxnop__afn____,
                                       ,*w1__p__awa*,*bord*,*brdr*,*bdr*,wslab" ""
                )
)