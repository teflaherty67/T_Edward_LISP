;EDX-sets working drawing (wd) layers properly when Xrefs are
;        in use.                    Scott E. Burke 7-12-01

(defun c:edx ()
  (setvar "CMDECHO" 0)
  (setvar "EXPERT" 1)
  (command 
    ".LAYER"
      "ON" "*"
      "OFF" 
        "4*,*|4*,B*,*|B*,C$OTP__P*,*|C$OTP__P*,C0*,*|C0*,CX__P*,
        ,*|CX__P*,CXI*,*|CXI*,CXS*,*|CXS*,DEFPOINTS,*|DEFPOINTS,
        ,GXDIP__A*,*|GXDIP__A*,GXDIP__S*,*|GXDIP__S*,GXHAP__A*,
        ,*|GXHAP__A*,GXSYP__1*,*|GXSYP__1*,GXSYP__A*,*|GXSYP__A*,
        ,GXSYP__S*,*|GXSYP__S*,M*,*|M*,R0__P__S*,*|R0__P__S*,
        ,R0NOC*,*|R0NOC*,R0TG*,*|R0TG*,R0TTC*,*|R0TTC*,R1__C*,
        ,*|R1__C*,RA*,*|RA*,RXS*,*|RXS*,
        ,RXTOP__S*,*|RXTOP__S*,W0NOP*,*|W0NOP*,W0S*,*|W0S*,
        ,W0TTC*,*|W0TTC*,W2__C*,*|W2__C*,WX__P__AA*,*|WX__P__AA*,
        ,WXNOP__A_*,*|WXNOP__A_*,WXNOP__AC*,*|WXNOP__AC*,
        ,WXNOP__AD*,*|WXNOP__AD*,WXNOP__AF*,*|WXNOP__AF*,
        ,WXNOP__AG*,*|WXNOP__AG*,WXNOP__AS*,*|WXNOP__AS*,
        ,WXNOP__AT*,*|WXNOP__AT*,WXNOP__P_*,*|WXNOP__P_*,
        ,WXNOP__S*,*|WXNOP__S*,WXSYP__1*,*|WXSYP__1*,WXSYP__A*,
        ,*|WXSYP__A*,WXSYP__S*,*|WXSYP__S*
        "
     ""
  )
  (upd1)(upd2)
  (princ)
)