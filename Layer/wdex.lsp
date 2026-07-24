;WDEX-sets working drawingelectrical (wd) layers properly when Xrefs
;         are in use.                    Scott E. Burke 4-17-98

(defun c:wdex ()
              (setvar "cmdecho" 0)
              (c:wde)
              (command "layer" "on" "*cxotp__awa____,*c0__p__afl____" "") 
              (princ)
)