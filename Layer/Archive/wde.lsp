;WDE.lsp-modification for Americad wde command 
;Scott E. Burke 8-26-99

(defun c:wde ()
             (setvar "cmdecho" 0)
             (command "layer" "c" "white" "w0__p__aap____"
                              "c" "green" "g0__p__aap____,g2otp__aap____,g0__p__pfi____"
                              "c" "86" "gx__p__aap____"
                              "l" "continuous" "w0__p__aap____,g0__p__aap____,
                                               ,gx__p__aap____,g0__p__pfi____"
                              "l" "hidden" "g2otp__aap____" ""
             )
             (wde)
             (command "layer" "on" "R0planote,R1planote,R2spanel" "")
             (upd1) (upd2)
             (princ)
)