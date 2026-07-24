;FBORD-insert border xref for Trendmaker foundation drawing.
;Scott E. Burke 3-1-99

(defun c:fbord (/ name)
               (setvar "cmdecho" 0)
               (setq name (strcat (getstring "\nPlan no:") "-bord"))
               (command "xref" "a" name "0,0" "1" "" "")
               (princ)
)
