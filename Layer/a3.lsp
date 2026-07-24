;A3-toggles third floor area layers  Scott E. Burke 12-15-00

(defun c:a3 (/ lyrlst)
            (setq lyrlst '("4XARP_3TBLFCLV" "4AA-P_3TBLFCLV" 
                           "2XARP_3TBLPLBO" "2AA-P_3TBLPLBO"
                           "2XARP_3TBLFCPC" "2AA-P_3TBLFCPC" 
                          )
            )
            (toglyr)
            (princ)
)