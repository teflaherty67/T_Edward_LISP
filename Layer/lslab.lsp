;LSLAB-creates layer for foundation lines.
;Scott E. Burke 3-1-99

(defun c:lslab ()
               (setvar "cmdecho" 0)
               (command "layer" "m" "W0__P__AFLSL__" "")
               (princ)
)