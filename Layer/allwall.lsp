;;;ALLWALL-layer state routine: All Wall Drawing
;;;Scott E. Burke

(defun c:allwall ()
  (setvar "CMDECHO" 0)
  (setvar "EXPERT" 1)
  (princ "\nAll Wall Drawing")
  (command ".LAYER"
            "ON" "CXOTP*,*|CXOTP*,GXHAP__AWABR_*,*|GXHAP__AWABR_*,R0__P__AW*,*|R0__P__AW*"
            "OFF" "*|G0*,G1*,*|G1*,G2*,*|G2*,GC*,*|GC*,GEX,*|GEX,GEX3,*|GEX3,GP*,*|GP*,GPX"
            "OFF" "*|GPX,GX_*,*|GX_*,GXD*,*|GXD*,GXHAC*,*|GXHAC*,GXHAE*,*|GXHAE*,GXHAP__AF*"
            "OFF" "*|GXHAP__AF*,GXHAP__AWABRS*,*|GXHAP__AWABRS*,GXN*,*|GXN*,GXS*,*|GXS*,GXT*"
            "OFF" "*|GXT*,M*,*|M*,R0__C*,*|R0__C*,R0__E*,*|R0__E*,R0__L*,*|R0__L*,R0__P__AD*"
            "OFF" "*|R0__P__AD*,R0__P__AF*,*|R0__P__AF*,R0__P__S*,*|R0__P__S*,R0N*,*|R0N*"
            "OFF" "0,*|0,2*,*|2*,4*,*|4*,B*,*|B*,C$*,*|C$*,C0*,*|C0*,C1*,*|C1*,CX_*,*|CX_*"
            "OFF" "CXI*,*|CXI*,CXOTE*,*|CXOTE*,CXS*,*|CXS*,D*,*|D*,DIM,*|DIM,G$*,*|G$*,G0*"
            "OFF" "R0O*,*|R0O*,R0P*,*|R0P*,R0T*,*|R0T*,R1*,*|R1*,RA*,*|RA*,RX*,*|RX*,T*,*|T*"
            "OFF" "W*,*|W*,W,*|W,WNX,*|WNX,WP,*|WP,Y*,*|Y*"
            "C" "1" "CXOTP*,*|CXOTP*,R0__P__AWAB*,*|R0__P__AWAB*"
            "C" "86" "GXHAP__AWABR_*,*|GXHAP__AWABR_*"
            "C" "135" "R0__P__AWA_*,*|R0__P__AWA_*"
            "L" "CONTINUOUS" "*|D*,DIM,*|DIM,G$__P__*,*|G$__P__*,G$OTP__E*,*|G$OTP__E*,G$SYP__*"
            "L" "CONTINUOUS" "*|G$SYP__*,G0___*,*|G0___*,G0__C*,*|G0__C*,G0__E*,*|G0__E*,G0__P__A_*"
            "L" "CONTINUOUS" "*|G0__P__A_*,G0__P__AD*,*|G0__P__AD*,G0__P__AF*,*|G0__P__AF*,G0__P__AW*"
            "L" "CONTINUOUS" "*|G0__P__AW*,G0D*,*|G0D*,G0H*,*|G0H*,G0O*,*|G0O*,GEX,*|GEX,GP*,*|GP*,GPX"
            "L" "CONTINUOUS" "*|GPX,GX__P__AW*,*|GX__P__AW*,GX__P__E*,*|GX__P__E*,GX__P__P*,*|GX__P__P*"
            "L" "CONTINUOUS" "*|R0*,RX*,*|RX*,T*,*|T*,W$__P__*,*|W$__P__*,W$O*,*|W$O*,W,*|W,W0___*"
            "L" "CONTINUOUS" "*|W0___*,W0__C*,*|W0__C*,W0__E*,*|W0__E*,W0__P__A_*,*|W0__P__A_*"
            "L" "CONTINUOUS" "*|WNX,WO*,*|WO*,WP,*|WP,WS*,*|WS*,WX_*,*|WX_*,WXNOC*,*|WXNOC*,WXNOE*"
            "L" "CONTINUOUS" "*|WXNOE*,WXNOL*,*|WXNOL*,WXNOP__A_*,*|WXNOP__A_*,WXNOP__AC*,*|WXNOP__AC*"
            "L" "CONTINUOUS" "0,*|0,2*,*|2*,4*,*|4*,B*,*|B*,C$OTP__*,*|C$OTP__*,C0*,*|C0*,CX*,*|CX*,D*"
            "L" "CONTINUOUS" "GXD*,*|GXD*,GXH*,*|GXH*,GXN*,*|GXN*,GXS*,*|GXS*,GXT*,*|GXT*,M*,*|M*,R0*"
            "L" "CONTINUOUS" "W0__P__AC*,*|W0__P__AC*,W0__P__AD*,*|W0__P__AD*,W0__P__AF*,*|W0__P__AF*"
            "L" "CONTINUOUS" "W0__P__AG*,*|W0__P__AG*,W0__P__AS*,*|W0__P__AS*,W0__P__AT*,*|W0__P__AT*"
            "L" "CONTINUOUS" "W0__P__AW*,*|W0__P__AW*,W0__P__E*,*|W0__P__E*,W0__P__P*,*|W0__P__P*"
            "L" "CONTINUOUS" "W0__P__S*,*|W0__P__S*,W0N*,*|W0N*,W0O*,*|W0O*,W0S*,*|W0S*,W0T*,*|W0T*,WNX"
            "L" "CONTINUOUS" "WXNOP__AD*,*|WXNOP__AD*,WXNOP__AF*,*|WXNOP__AF*,WXNOP__AG*,*|WXNOP__AG*"
            "L" "CONTINUOUS" "WXNOP__AS*,*|WXNOP__AS*,WXNOP__AT*,*|WXNOP__AT*,WXNOP__E*,*|WXNOP__E*"
            "L" "CONTINUOUS" "WXNOP__S*,*|WXNOP__S*,WXNOR*,*|WXNOR*,WXO*,*|WXO*,WXS*,*|WXS*,Y*,*|Y*"
            "L" "DASHED" "*|G1_*,G1MHC*,*|G1MHC*,G1S*,*|G1S*,R1_*,*|R1_*,R1P*,*|R1P*,RA*,*|RA*"
            "L" "DASHED" "*|W1O*,WA*,*|WA*,WXNOP_O*,*|WXNOP_O*"
            "L" "DASHED" "C$OTP_O*,*|C$OTP_O*,C1*,*|C1*,G$__P_O*,*|G$__P_O*,G$SYP_O*,*|G$SYP_O*,G1_*"
            "L" "DASHED" "W$__P_O*,*|W$__P_O*,W$N*,*|W$N*,W1_*,*|W1_*,W1M*,*|W1M*,W1N*,*|W1N*,W1O*"
            "L" "HIDDEN" "*|G1MHP*,G2*,*|G2*,GX__P__AA*,*|GX__P__AA*,R1N*,*|R1N*,W0__P__AA*"
            "L" "HIDDEN" "*|W0__P__AA*,W1V*,*|W1V*,W2*,*|W2*,WXNOP__AA*,*|WXNOP__AA*,WXNOP__P*"
            "L" "HIDDEN" "*|WXNOP__P*"
            "L" "HIDDEN" "G$OTP__A*,*|G$OTP__A*,G0__P__AA*,*|G0__P__AA*,G0__P__P*,*|G0__P__P*,G1MHP*"
            "L" "CENTER" "GC*,*|GC*,GEX3,*|GEX3"
            ""
  )
  (setvar "EXPERT" 0)
  (princ)
)
