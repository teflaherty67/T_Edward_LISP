;WDX-sets working drawing (wd) layers properly when Xrefs are
;        in use.                    Scott E. Burke 4-17-98

(defun c:wdx ()
             (setvar "cmdecho" 0)
             (c:wd)
             (command "layer" "on" "*cxotp__awa____,*c0__p__afl____" "")
             (princ)
)