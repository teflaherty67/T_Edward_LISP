;RUBLK-Creates unit template as block                  Scott E. Burke 8-22-97
;      in multi-unit building plan.
(DEFUN C:RUBLK (/ name ss pt blkname)
               (SETQ NAME (GETSTRING "Unit: "))
               (COMMAND "LAYER" "S" "0" 
                        "OFF" "*" "Y" 
                        "ON" "C0__P__A_*,G$OTP__A*,G$__P__P*,G0*,G1*,G2*,GXH*,
                             ,GXST*,GX__P*,R0*,RXTOP__A*,W$*,W0*,W1*,W2*,WA*"
                        "ON"  "R___P__AWA____,WO*,WXOT*,WX_*,CXOTP__AWA____,wslab" 
                        "OFF" "GXHAP__AWABRSI,GX__P__E*,R0S*,R0NOP*,W0NOP*,
                              ,W0S*,W0__P__E*,r0__p__sslfr*" "" 
               )
               (SETQ SS (SSGET)) 
               (SETQ PT (GETPOINT "Reference point: "))
               (SETQ blkNAME (tblsearch "block" name))
  (DEFUN F1 () 
            (COMMAND "BLOCK" NAME PT SS "")
  )
  (DEFUN F2 () 
            (COMMAND "BLOCK" NAME "Y" PT SS "")
  )
            (IF (= blkNAME nil) (F1) (F2))
            (COMMAND "oops")
            (COMMAND "LAYER" "ON" "*" "")
            (command "regen")
            (PRINC)
)