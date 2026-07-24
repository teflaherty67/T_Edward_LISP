;;;ESD-layer state routine: Floor Areas for Estimating Drawing
;;;Scott E. Burke

(defun c:esd (/ lay-cue)
  (setvar "CMDECHO" 0)
  (setvar "EXPERT" 1)
  (princ "\nFloor Areas for Estimating Drawing")
  (command ".LAYER"
            "ON" "0,*|0,A*,*|A*,BO*,*|BO*,CXOTP*,*|CXOTP*,G$__P__PF*,*|G$__P__PF*"
            "ON" "G$OTP__A*,*|G$OTP__A*,G0___*,*|G0___*,G0__CA_ACAC*,*|G0__CA_ACAC*"
            "ON" "G0__P*,*|G0__P*,G0HAP__AFL*,*|G0HAP__AFL*,G1MHP*,*|G1MHP*"
            "ON" "G2__P__AA*,*|G2__P__AA*,G2O*,*|G2O*,GX__P__AW*,*|GX__P__AW*"
            "ON" "R0___*,*|R0___*,R0__L*,*|R0__L*,R0__P__A*,*|R0__P__A*,R0NOP*,*|R0NOP*"
            "ON" "R0TGSH_A_*,*|R0TGSH_A_*,R0TTL*,*|R0TTL*,R0TTP__A_*,*|R0TTP__A_*"
            "ON" "R0TTS*,*|R0TTS*,W$__P__*,*|W$__P__*,W$O*,*|W$O*,W,*|W,W0___*,*|W0___*"
            "ON" "W0__P__A*,*|W0__P__A*,W0__P__P*,*|W0__P__P*,W0__P__S*,*|W0__P__S*"
            "ON" "W0NOL*,*|W0NOL*,W0NOP__E*,*|W0NOP__E*,W0NOP__M*,*|W0NOP__M*"
            "ON" "W0OTP__AA*,*|W0OTP__AA*,W0TGSH_A_*,*|W0TGSH_A_*,W0TTP*,*|W0TTP*"
            "ON" "W0TTS*,*|W0TTS*,W1___*,*|W1___*,W1__P__AC*,*|W1__P__AC*"
            "ON" "W1__P__AF*,*|W1__P__AF*,W1__P__AT*,*|W1__P__AT*,W1__P__AW*,*|W1__P__AW*"
            "ON" "W1__P_O*,*|W1__P_O*,W1MOP__*,*|W1MOP__*,WSL*,*|WSL*"
            "OFF" "2*,*|2*,3*,*|3*,4*,*|4*,5*,*|5*,6*,*|6*,B0*,*|B0*,BA*,*|BA*,BD*,*|BD*"
            "OFF" "BX*,*|BX*,C$*,*|C$*,C0*,*|C0*,C1*,*|C1*,CA*,*|CA*,CABS,*|CABS,CC*,*|CC*"
            "OFF" "CX_*,*|CX_*,CXA*,*|CXA*,CXI*,*|CXI*,CXN*,*|CXN*,CXOTE*,*|CXOTE*"
            "OFF" "CXS*,*|CXS*,D*,*|D*,DIM,*|DIM,DIMS,*|DIMS,E*,*|E*,ELEV,*|ELEV,F*,*|F*"
            "OFF" "G$__P__E*,*|G$__P__E*,G$__P__P_*,*|G$__P__P_*,G$__P_O*,*|G$__P_O*"
            "OFF" "G$OTP__E*,*|G$OTP__E*,G$S*,*|G$S*,G,*|G,G0__CA_A_*,*|G0__CA_A_*"
            "OFF" "G0__CA_ACAT*,*|G0__CA_ACAT*,G0__CA_AT*,*|G0__CA_AT*,G0__E*,*|G0__E*"
            "OFF" "G0__R*,*|G0__R*,G0D*,*|G0D*,G0HAC*,*|G0HAC*,G0HAE*,*|G0HAE*"
            "OFF" "G0HAP__AC*,*|G0HAP__AC*,G0HAP__AFP*,*|G0HAP__AFP*,G0O*,*|G0O*,G1_*,*|G1_*"
            "OFF" "G1H*,*|G1H*,G1MHC*,*|G1MHC*,G1S*,*|G1S*,G2__P__AD*,*|G2__P__AD*,G4*,*|G4*"
            "OFF" "GA*,*|GA*,GB*,*|GB*,Gc*,*|Gc*,GC*,*|GC*,GD*,*|GD*,GEX,*|GEX,GEX3,*|GEX3"
            "OFF" "GP*,*|GP*,GPX,*|GPX,gt*,*|gt*,GX__P__AA*,*|GX__P__AA*"
            "OFF" "GX__P__E*,*|GX__P__E*,GX__P__P*,*|GX__P__P*,GXD*,*|GXD*,GXH*,*|GXH*"
            "OFF" "GXN*,*|GXN*,GXS*,*|GXS*,GXT*,*|GXT*,M*,*|M*,N*,*|N*,PLOT,*|PLOT,R,*|R"
            "OFF" "R0__C*,*|R0__C*,R0__E*,*|R0__E*,R0__P__S*,*|R0__P__S*,R0__R*,*|R0__R*"
            "OFF" "R0__S*,*|R0__S*,R0NOC*,*|R0NOC*,R0O*,*|R0O*,R0P*,*|R0P*,R0S*,*|R0S*"
            "OFF" "R0TB*,*|R0TB*,R0TGP*,*|R0TGP*,R0TGSH_AC*,*|R0TGSH_AC*"
            "OFF" "R0TGSH_E*,*|R0TGSH_E*,R0TTC*,*|R0TTC*,R0TTE*,*|R0TTE*"
            "OFF" "R0TTP__AF*,*|R0TTP__AF*,R0TTP__F*,*|R0TTP__F*,R0TTR*,*|R0TTR*,R1*,*|R1*"
            "OFF" "R3*,*|R3*,RA*,*|RA*,RC,*|RC,RD*,*|RD*,RNX,*|RNX,Rp*,*|Rp*,RS*,*|RS*"
            "OFF" "RX*,*|RX*,S*,*|S*,SEAL,*|SEAL,T*,*|T*,TEXT,*|TEXT,W$__P_O*,*|W$__P_O*"
            "OFF" "W$N*,*|W$N*,W0__C*,*|W0__C*,W0__D*,*|W0__D*,W0__E*,*|W0__E*"
            "OFF" "W0__P__E*,*|W0__P__E*,W0__R*,*|W0__R*,W0__S*,*|W0__S*,W0L*,*|W0L*"
            "OFF" "W0NOP__A*,*|W0NOP__A*,W0NOP__B*,*|W0NOP__B*,W0OTC*,*|W0OTC*"
            "OFF" "W0OTE*,*|W0OTE*,W0OTP__A_*,*|W0OTP__A_*,W0OTP__AF*,*|W0OTP__AF*"
            "OFF" "W0S*,*|W0S*,W0TB*,*|W0TB*,W0TGSH_AC*,*|W0TGSH_AC*,W0TGSH_AF*,*|W0TGSH_AF*"
            "OFF" "W0TGSH_E*,*|W0TGSH_E*,W0TTC*,*|W0TTC*,W0TTE*,*|W0TTE*,W0TTR*,*|W0TTR*"
            "OFF" "W1__C*,*|W1__C*,W1__E*,*|W1__E*,W1__P__A_*,*|W1__P__A_*,W1__R*,*|W1__R*"
            "OFF" "W1MH*,*|W1MH*,W1MOP_O*,*|W1MOP_O*,W1N*,*|W1N*,W1O*,*|W1O*,W1V*,*|W1V*"
            "OFF" "W2*,*|W2*,WA*,*|WA*,Wc*,*|Wc*,WC*,*|WC*,We*,*|We*,WIND,*|WIND,WL*,*|WL*"
            "OFF" "WM*,*|WM*,WNX,*|WNX,WO*,*|WO*,Wse*,*|Wse*,WSNX,*|WSNX,WST*,*|WST*"
            "OFF" "WX*,*|WX*,Y*,*|Y*"
            "C" "1" "BORD-R*,*|BORD-R*,CXOTP*,*|CXOTP*,R0___*,*|R0___*,R0__L*,*|R0__L*"
            "C" "1" "R0__P__A*,*|R0__P__A*,R0NOP*,*|R0NOP*,R0TGSH_A_*,*|R0TGSH_A_*"
            "C" "1" "R0TTL*,*|R0TTL*,R0TTP__A_*,*|R0TTP__A_*,R0TTS*,*|R0TTS*"
            "C" "3" "BORD-GRE*,*|BORD-GRE*,G$__P__PF*,*|G$__P__PF*,G$OTP__A*,*|G$OTP__A*"
            "C" "3" "G0___*,*|G0___*,G0__CA_ACAC*,*|G0__CA_ACAC*,G0__P__A_*,*|G0__P__A_*"
            "C" "3" "G0__P__AA*,*|G0__P__AA*,G0__P__AD*,*|G0__P__AD*,G0__P__AFP*,*|G0__P__AFP*"
            "C" "3" "G0__P__AW*,*|G0__P__AW*,G0__P__P*,*|G0__P__P*,G2O*,*|G2O*"
            "C" "3" "GX__P__AW*,*|GX__P__AW*"
            "C" "7" "0,*|0,BORD-W*,*|BORD-W*,W$__P__*,*|W$__P__*,W$O*,*|W$O*,W,*|W"
            "C" "7" "W0___*,*|W0___*,W0__P__A*,*|W0__P__A*,W0__P__P*,*|W0__P__P*"
            "C" "7" "W0__P__S*,*|W0__P__S*,W0NOL*,*|W0NOL*,W0NOP__E*,*|W0NOP__E*"
            "C" "7" "W0NOP__M*,*|W0NOP__M*,W0OTP__AA*,*|W0OTP__AA*,W0TGSH_A_*,*|W0TGSH_A_*"
            "C" "7" "W0TTP*,*|W0TTP*,W0TTS*,*|W0TTS*,WSL*,*|WSL*"
            "C" "86" "G0HAP__AFL*,*|G0HAP__AFL*,G1MHP*,*|G1MHP*,G2__P__AA*,*|G2__P__AA*"
            "C" "135" "G0__P__AFL*,*|G0__P__AFL*"
            "C" "253" "W1___*,*|W1___*,W1__P__AC*,*|W1__P__AC*,W1__P__AF*,*|W1__P__AF*"
            "C" "253" "W1__P__AT*,*|W1__P__AT*,W1__P__AW*,*|W1__P__AW*,W1__P_O*,*|W1__P_O*"
            "C" "253" "W1MOP__*,*|W1MOP__*"
            "L" "CONTINUOUS" "0,*|0,2*,*|2*,3X*,*|3X*,4*,*|4*,5X*,*|5X*,6X*,*|6X*,A*,*|A*,B*,*|B*"
            "L" "CONTINUOUS" "C$OTP__*,*|C$OTP__*,C0*,*|C0*,CA*,*|CA*,CABS,*|CABS,CX*,*|CX*,D*,*|D*"
            "L" "CONTINUOUS" "DIM,*|DIM,DIMS,*|DIMS,ED*,*|ED*,EF*,*|EF*,EI*,*|EI*,ELEV,*|ELEV,EP*,*|EP*"
            "L" "CONTINUOUS" "FP*,*|FP*,G$__P__*,*|G$__P__*,G$OTP__E*,*|G$OTP__E*,G$SYP__*,*|G$SYP__*"
            "L" "CONTINUOUS" "G,*|G,G0*,*|G0*,Gcu*,*|Gcu*,GEX,*|GEX,GP*,*|GP*,GPX,*|GPX,gt*,*|gt*"
            "L" "CONTINUOUS" "GX*,*|GX*,M*,*|M*,NX*,*|NX*,PLOT,*|PLOT,R,*|R,R0*,*|R0*,RC,*|RC,RNX,*|RNX"
            "L" "CONTINUOUS" "RS*,*|RS*,RX*,*|RX*,SEAL,*|SEAL,T*,*|T*,TEXT,*|TEXT,W$__P__*,*|W$__P__*"
            "L" "CONTINUOUS" "W$O*,*|W$O*,W,*|W,W0*,*|W0*,WAR*,*|WAR*,WIND,*|WIND,WL*,*|WL*,WNX,*|WNX"
            "L" "CONTINUOUS" "WO*,*|WO*,WSL*,*|WSL*,WSNX,*|WSNX,WST*,*|WST*,WX_*,*|WX_*,WXNOC*,*|WXNOC*"
            "L" "CONTINUOUS" "WXNOE*,*|WXNOE*,WXNOL*,*|WXNOL*,WXNOP__*,*|WXNOP__*,WXNOR*,*|WXNOR*"
            "L" "CONTINUOUS" "WXO*,*|WXO*,WXS*,*|WXS*,Y*,*|Y*"
            "L" "DASHED" "3A*,*|3A*,5A*,*|5A*,6A*,*|6A*,C$OTP_O*,*|C$OTP_O*,C1*,*|C1*"
            "L" "DASHED" "G$__P_O*,*|G$__P_O*,G$SYP_O*,*|G$SYP_O*,G1*,*|G1*,GA*,*|GA*,NA*,*|NA*"
            "L" "DASHED" "R1_*,*|R1_*,R1P*,*|R1P*,RA*,*|RA*,W$__P_O*,*|W$__P_O*,W$N*,*|W$N*"
            "L" "DASHED" "W1_*,*|W1_*,W1M*,*|W1M*,W1N*,*|W1N*,W1O*,*|W1O*,WA_*,*|WA_*,WAO*,*|WAO*"
            "L" "DASHED" "Wse*,*|Wse*,WXNOP_O*,*|WXNOP_O*"
            "L" "HIDDEN" "FU*,*|FU*,G$OTP__A*,*|G$OTP__A*,G2*,*|G2*,GB*,*|GB*,R1N*,*|R1N*"
            "L" "HIDDEN" "W1V*,*|W1V*,W2*,*|W2*,We*,*|We*"
            "L" "CENTER" "CC*,*|CC*,GC_*,*|GC_*,GEX3,*|GEX3,R3*,*|R3*,Wc*,*|Wc*,WC*,*|WC*"
            "L" "PHANTOM" "G4*,*|G4*,GD*,*|GD*,RD*,*|RD*,Rp*,*|Rp*"
            ""
  )
  (if
    (setq ss (ssget "X" '((2 . "PLAN*"))))
     (progn
       (setq index (sslength ss))
       (while (> index 1)
	 (setq index (- index 1))
	 (if
	   (=
	     (cdr
	       (assoc 70
		      (entget (tblobjname
				"BLOCK"
				(cdr (assoc 2 (entget (ssname ss index))))
			      ) ;_ end of tblobjname
		      ) ;_ end of entget
	       ) ;_ end of assoc
	     ) ;_ end of cdr
	     36
	   ) ;_ end of =
	    (setq lay-cue T)
	 ) ;_ end of if
       ) ;_ end of while
     ) ;_ end of progn
  ) ;_ end of if
  (if lay-cue
    (command "._LAYER" "OFF" "*|R0NOP__A______" "")
  ) ;_ end of if
  (setvar "EXPERT" 0)
  (princ)
)
