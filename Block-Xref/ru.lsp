;RU-Creates unit template for XREF                    Scott E. Burke 6-22-95
;   in multi-unit building plan.
(DEFUN C:RU ()
            (SETQ NAME (GETSTRING "Unit: "))
            (COMMAND "LAYER" "S" "0" 
                     "OFF" "*" "Y" 
                     "ON" "C0__P__A_*,G$OTP__A*,G$__P__P*,G0*,G1*,G2*,GXH*,
                           ,GXST*,GX__P*,R0*,RXTOP__A*,W$*,W0*,W1*,W2*,WA*"
                     "ON"  "R___P__AWA____,WO*,WXOT*,WX_*,Cxotp__awa____" 
                     "OFF" "GXHAP__AWABRSI,GX__P__E*,R0S*,R0NOP*,W0NOP*,W0S*,
                            ,W0__P__E*" "" 
            )
            (SETQ SS (SSGET)) 
            (SETQ PT (GETPOINT "Reference point: "))
            (SETQ FILENAME (FINDFILE (STRCAT NAME ".DWG")))
  (DEFUN F1 () 
            (COMMAND "WBLOCK" NAME "" PT SS "")
  )
  (DEFUN F2 () 
            (COMMAND "WBLOCK" NAME "Y" "" PT SS "")
  )
            (IF (= FILENAME nil) (F1) (F2))
            (COMMAND "UNDO" "2")
            (COMMAND "LAYER" "ON" "*" "")
            (PRINC)
)