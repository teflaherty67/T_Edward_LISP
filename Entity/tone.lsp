;TONE-sets up layers and initiates hatch for solid tone.  Scott E. Burke 9-30-97

(defun c:tone ()
              (setvar "cmdecho" 0)
              (command "layer" "m" "gtone" "c" "25" "" "")
              (prompt "\nDefine boundary for tone application:")
              (command "hatch" "solid" "" "n")
              (princ)
)