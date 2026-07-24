;A1-toggles first floor area layers  Scott E. Burke 12-15-00

(defun c:a1 (/ lyrlst)
            (setq lyrlst '("4XARP__TBLFCLV" "4AA-P__TBLFCLV" 
                           "2XARP__TBLPLBO" "2AA-P__TBLPLBO"
                           "2XARP__TBLFCPC" "2AA-P__TBLFCPC" 
                           "5XARP__TBLFCNV" "5AA-P__TBLFCNV"
                           "3XARP__TBLSLBO" "3AA-P__TBLSLBO"
                          )
            )
            (toglyr)
            (princ)
)