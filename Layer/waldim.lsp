;;;WALDIM-layer state routine: Wall dimension Drawing
;;;Scott E. Burke

(defun c:waldim ()
  (setvar "CMDECHO" 0)
  (setvar "EXPERT" 1)
  (princ "\nWall dimension Drawing")
  (command ".LAYER"
            "ON" "CXOTP*,*|CXOTP*,GXDIP__A_*,*|GXDIP__A_*"
            "OFF" "0,*|0,B*,*|B*,C$*,*|C$*,C0*,*|C0*,C1*,*|C1*,CX_*,*|CX_*,CXI*,*|CXI*"
            "OFF" "CXOTE*,*|CXOTE*,CXS*,*|CXS*,D*,*|D*,G$*,*|G$*,G0*,*|G0*,G1*,*|G1*"
            "OFF" "G2*,*|G2*,GC*,*|GC*,GEX,*|GEX,GEX3,*|GEX3,GP*,*|GP*,GPX,*|GPX,GX_*,*|GX_*"
            "OFF" "GXDIC*,*|GXDIC*,GXDIP__AF*,*|GXDIP__AF*,GXH*,*|GXH*,GXN*,*|GXN*"
            "OFF" "GXS*,*|GXS*,GXT*,*|GXT*,M*,*|M*,R*,*|R*,W*,*|W*,W,*|W,WNX,*|WNX"
            "C" "1" "CXOTP*,*|CXOTP*"
            "C" "3" "GXDIP__A_*,*|GXDIP__A_*"
            "L" "CONTINUOUS" "0,*|0,B*,*|B*,C$OTP__*,*|C$OTP__*,C0*,*|C0*,CX*,*|CX*,D*,*|D*"
            "L" "CONTINUOUS" "G$__P__*,*|G$__P__*,G$OTP__E*,*|G$OTP__E*,G$SYP__*,*|G$SYP__*,G0*,*|G0*"
            "L" "CONTINUOUS" "GEX,*|GEX,GP*,*|GP*,GPX,*|GPX,GX*,*|GX*,M*,*|M*,R0*,*|R0*,RX*,*|RX*"
            "L" "CONTINUOUS" "W$__P__*,*|W$__P__*,W$O*,*|W$O*,W,*|W,W0*,*|W0*,WNX,*|WNX,WO*,*|WO*"
            "L" "CONTINUOUS" "WX_*,*|WX_*,WXNOC*,*|WXNOC*,WXNOE*,*|WXNOE*,WXNOP__*,*|WXNOP__*"
            "L" "CONTINUOUS" "WXNOR*,*|WXNOR*,WXO*,*|WXO*,WXS*,*|WXS*"
            "L" "DASHED" "C$OTP_O*,*|C$OTP_O*,C1*,*|C1*,G$__P_O*,*|G$__P_O*,G$SYP_O*,*|G$SYP_O*"
            "L" "DASHED" "G1*,*|G1*,R1*,*|R1*,W$__P_O*,*|W$__P_O*,W$N*,*|W$N*,W1*,*|W1*,WA*,*|WA*"
            "L" "DASHED" "WXNOP_O*,*|WXNOP_O*"
            "L" "HIDDEN" "G$OTP__A*,*|G$OTP__A*,G2*,*|G2*,W2*,*|W2*"
            "L" "CENTER" "GC*,*|GC*,GEX3,*|GEX3"
            ""
  )
  (setvar "EXPERT" 0)
  (princ)
)
