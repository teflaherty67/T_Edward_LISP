;EDX-sets electrical drawing (ed) layers properly when Xrefs are
;        in use.                    Scott E. Burke 4-17-98

(defun c:edx ()
             (setvar "cmdecho" 0)
             (c:ed)
             (command "layer" "on" "*cxotp__awa____,*c0__p__afl____" "")
             (princ)
)