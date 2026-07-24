;LVENT-creates layer for vent penetrations in foundation.
;Scott E. Burke 3-1-99

(defun c:lvent ()
               (setvar "cmdecho" 0)
               (command "layer" "m" "w1vent" "c" "253" "" "l" "hidden" "" "")
               (princ)
)