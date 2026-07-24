;HATCHFURR-sets up layers and initiates hatch for furr down.  Scott E. Burke 9-30-97 modified by R. Gaines 8-21-02

(defun c:hf ()
            (setvar "cmdecho" 0)
            (command "layer" "m" "G0HAP__ACLFD__" "c" "86" "" "")
            (prompt "\nDefine boundary for furr down hatch:")
            (command "hatch" "dots" "24" "45" "" "n")
            (princ)
)