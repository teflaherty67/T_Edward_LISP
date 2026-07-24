;LOPT-creates layer for vent penetrations in foundation.
;Scott E. Burke 3-1-99

(defun c:lopt ()
              (setvar "cmdecho" 0)
              (command "layer" "m" "w1opt" "c" "253" "" "l" "hidden" "" "")
              (princ)
)