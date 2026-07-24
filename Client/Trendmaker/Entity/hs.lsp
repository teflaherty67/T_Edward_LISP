;HATCHSLAB-sets up layers and initiates hatch for slab recess.  Scott E. Burke 9-30-97 modified by R. Gaines 8-21-02

(defun c:hs ()
            (setvar "cmdecho" 0)
            (command "layer" "m" "W9__P__SSLLE__" "c" "253" "" "l" "DASHED3" "" "")
            (prompt "\nDefine boundary for slab recess hatch:")
            (command "hatch" "dots" "24" "45" "" "n")
            (princ)
)










