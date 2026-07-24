;A2-toggles second floor area layers  Scott E. Burke 12-15-00

(defun c:a2 (/ lyrlst)
            (setq lyrlst '("4XARP_2TBLFCLV" "4AA-P_2TBLFCLV" 
                           "2XARP_2TBLPLBO" "2AA-P_2TBLPLBO"
                           "2XARP_2TBLFCPC" "2AA-P_2TBLFCPC" 
                          )
            )
            (toglyr)
            (princ)
)