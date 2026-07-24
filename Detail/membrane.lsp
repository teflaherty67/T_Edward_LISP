;MEMBRANE-Draw membranes,waterproofing, etc.   Scott E. Burke 4-6-97

(DEFUN C:MEMBRANE (/ P)
                  (SETVAR "CMDECHO" 0)
                  (COMMAND "LAYER" 
                           "M" "RMEMBRANE"
                           "L" "CENTER" ""
                           "C" "RED" "" ""
                  )
                  (SETQ P (GETPOINT "Indicate start point: "))
                  (COMMAND "PLINE" P
                           "W" "0" ""
                  )
                  (PRINC)
)