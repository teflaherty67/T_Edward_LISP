;ED.lsp-modification for Americad ed command 
;Scott E. Burke 8-26-99

(defun c:ed ()
            (setvar "cmdecho" 0)
            (command "layer" "c" "green" "g0__p__aap____,g2otp__aap____"
                             "l" "continuous" "w0__p__aap____,g0__p__aap____,
                                              ,gx__p__aap____,g0__p__pfi____"
                             "l" "hidden" "g2otp__aap____" ""
            )
            (ed)
            (command "layer" "off" "R0planote,R1planote,R2spanel" "")
            (upd1) (upd2)
            (princ)
)