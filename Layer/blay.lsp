;;;BLAY-layer state routine: Brick LayerDrawing
;;;Scott E. Burke

(defun c:blay ()
  (setvar "CMDECHO" 0)
  (setvar "EXPERT" 1)
  (princ "\nBrick Layer Drawing")
  (command ".LAYER"
            "ON" "CX__P__AWAB*,*|CX__P__AWAB*,GXHAP__AWABR_*,*|GXHAP__AWABR_*,R0__P__AWAB*,*|R0__P__AWAB*"
            "OFF" "0,*|0,2*,*|2*,4*,*|4*,B*,*|B*,C0*,*|C0*,CX___*,*|CX___*,CX__P__AC*,*|CX__P__AC*,CX__P__AWA_*,*|CX__P__AWA_*,CXI*,*|CXI*,CXO*,*|CXO*,CXS*,*|CXS*,D*,*|D*,DIM,*|DIM,G$*,*|G$*,G0*,*|G0*,G1*,*|G1*,G2*,*|G2*,GC*,*|GC*,GP*,*|GP*,GPX,*|GPX,GX_*,*|GX_*,GXD*,*|GXD*,GXHAE*,*|GXHAE*,GXHAP__AWABRS*,*|GXHAP__AWABRS*,GXS*,*|GXS*,M*,*|M*,R0__L*,*|R0__L*,R0__P__AD*,*|R0__P__AD*,R0__P__AWA_*,*|R0__P__AWA_*,R0__P__S*,*|R0__P__S*,R0N*,*|R0N*,R0P*,*|R0P*,R0T*,*|R0T*,R1*,*|R1*,RA*,*|RA*,RX*,*|RX*,T*,*|T*,W*,*|W*,W,*|W,WNX,*|WNX,WP,*|WP,Y*,*|Y*"
            "C" "1" "R0__P__AWAB*,*|R0__P__AWAB*"
            "C" "86" "GXHAP__AWABR_*,*|GXHAP__AWABR_*"
            "L" "CONTINUOUS" "0,*|0,2*,*|2*,4*,*|4*,B*,*|B*,C*,*|C*,D*,*|D*,DIM,*|DIM,G$__P__E*,*|G$__P__E*,G$OTP__E*,*|G$OTP__E*,G$S*,*|G$S*,G0___*,*|G0___*,G0__P__A_*,*|G0__P__A_*,G0__P__AD*,*|G0__P__AD*,G0__P__AW*,*|G0__P__AW*,G0H*,*|G0H*,GP*,*|GP*,GPX,*|GPX,GX__P__AW*,*|GX__P__AW*,GXD*,*|GXD*,GXH*,*|GXH*,GXS*,*|GXS*,M*,*|M*,R0*,*|R0*,RX*,*|RX*,T*,*|T*,W,*|W,W0___*,*|W0___*,W0__E*,*|W0__E*,W0__P__A_*,*|W0__P__A_*,W0__P__AC*,*|W0__P__AC*,W0__P__AD*,*|W0__P__AD*,W0__P__AF*,*|W0__P__AF*,W0__P__AG*,*|W0__P__AG*,W0__P__AT*,*|W0__P__AT*,W0__P__AW*,*|W0__P__AW*,W0__P__E*,*|W0__P__E*,W0__P__P*,*|W0__P__P*,W0__P__S*,*|W0__P__S*,W0N*,*|W0N*,W0T*,*|W0T*,WNX,*|WNX,WP,*|WP,WS*,*|WS*,WX_*,*|WX_*,WXNOE*,*|WXNOE*,WXNOL*,*|WXNOL*,WXNOP__A_*,*|WXNOP__A_*,WXNOP__AC*,*|WXNOP__AC*,WXNOP__AD*,*|WXNOP__AD*,WXNOP__AF*,*|WXNOP__AF*,WXNOP__AS*,*|WXNOP__AS*,WXNOP__AT*,*|WXNOP__AT*,WXNOP__E*,*|WXNOP__E*,WXNOP__S*,*|WXNOP__S*,WXS*,*|WXS*,Y*,*|Y*"
            "L" "DASHED" "G1_*,*|G1_*,R1_*,*|R1_*,R1P*,*|R1P*,RA*,*|RA*,W1_*,*|W1_*,WA*,*|WA*"
            "L" "HIDDEN" "G$__P__P*,*|G$__P__P*,G$OTP__A*,*|G$OTP__A*,G0__P__AA*,*|G0__P__AA*,G0__P__P*,*|G0__P__P*,G1M*,*|G1M*,G2*,*|G2*,GX__P__AA*,*|GX__P__AA*,R1N*,*|R1N*,W$*,*|W$*,W0__P__AA*,*|W0__P__AA*,W1V*,*|W1V*,W2*,*|W2*,WXNOP__AA*,*|WXNOP__AA*,WXNOP__P*,*|WXNOP__P*"
            "L" "CENTER" "GC*,*|GC*"
            ""
  )
  (setvar "EXPERT" 0)
  (princ)
)
