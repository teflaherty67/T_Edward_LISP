;DETREN-Commands for different detail rendering patterns.  Scott E. Burke
;                                                              4-13-97

;STEEL
(DEFUN C:HS ()
            (PROMPT "Render steel")   
            (SETVAR "CMDECHO" 0)
            (COMMAND "LAYER" 
                     "M" "GXHADE_A______"
                     "C" "86" "" ""
            )
            (SETVAR "HPNAME" "ANSI32")
            (SETVAR "HPSCALE" 1)
            (SETVAR "HPANG" 0)
            (SETVAR "HPDOUBLE" 0)
            (BHATCH)
            (PRINC)
)

;CONC
(DEFUN C:HC ()
            (PROMPT "Render concrete")
            (SETVAR "CMDECHO" 0)
            (COMMAND "LAYER" 
                     "M" "GXHADE_A______"
                     "C" "86" "" ""
            )
            (SETVAR "HPNAME" "AR-CONC")
            (SETVAR "HPSCALE" 1)
            (SETVAR "HPANG" 0)
            (SETVAR "HPDOUBLE" 0)
            (BHATCH)
            (PRINC)
)

;GYPSUM
(DEFUN C:HG ()
            (PROMPT "Render gypsum")
            (SETVAR "CMDECHO" 0)
            (COMMAND "LAYER" 
                     "M" "GXHADE_A______"
                     "C" "86" "" ""
            )
            (SETVAR "HPNAME" "AR-SAND")
            (SETVAR "HPSCALE" 0.25)
            (SETVAR "HPANG" 0)
            (SETVAR "HPDOUBLE" 0)
            (BHATCH)
            (PRINC)
)

;PLASTER
(DEFUN C:HP ()
            (PROMPT "Render plaster")
            (SETVAR "CMDECHO" 0)
            (COMMAND "LAYER" 
                     "M" "GXHADE_A______"
                     "C" "86" "" ""
            )
            (SETVAR "HPNAME" "AR-SAND")
            (SETVAR "HPSCALE" 0.35)
            (SETVAR "HPANG" 0)
            (SETVAR "HPDOUBLE" 0)
            (BHATCH)
            (PRINC)
)

;PLYWOOD
(DEFUN C:HPD ()
            (PROMPT "Render plywood")
            (SETVAR "CMDECHO" 0)
            (COMMAND "LAYER" 
                     "M" "GXHADE_A______"
                     "C" "86" "" ""
            )
            (SETVAR "HPNAME" "_U")
            (SETVAR "HPSCALE" 1)
            (SETVAR "HPSPACE" 0.5)
            (SETVAR "HPANG" (/ PI 4))
            (SETVAR "HPDOUBLE" 0)
            (BHATCH)
            (PRINC)
)

;INSULATION
(DEFUN C:HI ()
            (PROMPT "Render insulation")
            (SETVAR "CMDECHO" 0)
            (COMMAND "LAYER" 
                     "M" "GXHADE_A______"
                     "C" "86" "" ""
            )
            (SETVAR "HPNAME" "_U")
            (SETVAR "HPSCALE" 1)
            (SETVAR "HPSPACE" 0.5)
            (SETVAR "HPANG" (/ PI 4))
            (SETVAR "HPDOUBLE" 1)
            (BHATCH)
            (PRINC)
)
