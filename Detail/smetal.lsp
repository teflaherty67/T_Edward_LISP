;SMETAL-Draw metal skins, straps, flashing, etc.   Scott E. Burke 4-6-97

(DEFUN C:SMETAL (/ P)
                (SETVAR "CMDECHO" 0)
                (COMMAND "LAYER" 
                         "M" "GSHEET_METAL"
                         "C" "GREEN" "" ""
                )
                (SETQ P (GETPOINT "Indicate start point: "))
                (COMMAND "PLINE" P
                         "W" "1/8" ""
                )
                (PRINC)
)