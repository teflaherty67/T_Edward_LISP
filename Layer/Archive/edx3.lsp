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
      "C" "86"
        "G$__P__PFI____,*|G$__P__PFI____,G$__P_OPFI____,*|G$__P_OPFI____,G0HAP__ACLFD__,
        ,*|G0HAP__ACLFD__,G0HAP__AFL____,*|G0HAP__AFL____,G0HAP__AFP____,*|G0HAP__AFP____,
        ,G1__P__A______,*|G1__P__A______,G1__P_OADOSW__,*|G1__P_OADOSW__,G1__P_OAFP____,
        ,*|G1__P_OAFP____,G1__P_OPFI____,*|G1__P_OPFI____,G1MHP__AAP____,*|G1MHP__AAP____,
        ,G1SYP_OADO____,*|G1SYP_OADO____,G2__P__AAP____,*|G2__P__AAP____,G2__P__ADOSW__,
        ,*|G2__P__ADOSW__,GA1,*|GA1,GAX,*|GAX,GEX3,*|GEX3,GX__P__AAP____,*|GX__P__AAP____,
        ,GX__P__PFI____,*|GX__P__PFI____,GXHAP__AFPBR__,*|GXHAP__AFPBR__,GXHAP__AFPBRHT,
        ,*|GXHAP__AFPBRHT,R0__P__ADO____,*|R0__P__ADO____,R0__P__AWABR__,*|R0__P__AWABR__,
        ,R1__P_OADO____,*|R1__P_OADO____,R1__P_OAWA____,*|R1__P_OAWA____,RXTOP__AWA____,
        ,*|RXTOP__AWA____,W$__P__PFI____,*|W$__P__PFI____,W$__P_OPFI____,*|W$__P_OPFI____,
        ,W$OTP__PFI____,*|W$OTP__PFI____,W0__P__A______,*|W0__P__A______,W0__P__AAP____,
        ,*|W0__P__AAP____,W0__P__ACALW__,*|W0__P__ACALW__,W0__P__ADO____,*|W0__P__ADO____,
        ,W0__P__ADO__SI,*|W0__P__ADO__SI,W0__P__AFP____,*|W0__P__AFP____,W0__P__AGL____,
        ,*|W0__P__AGL____,W0__P__AST____,*|W0__P__AST____,W0__P__ATMSV__,*|W0__P__ATMSV__,
        ,W0__P__AWAGLJA,*|W0__P__AWAGLJA,W0__P__PGL____,*|W0__P__PGL____,W0__P__PTM____,
        ,*|W0__P__PTM____,W1__P__A______,*|W1__P__A______,W1__P__ACAUP__,*|W1__P__ACAUP__,
        ,W1__P__ACAUPFT,*|W1__P__ACAUPFT,W1__P__ACL____,*|W1__P__ACL____,W1__P__AFP____,
        ,*|W1__P__AFP____,W1__P__ATMRD__,*|W1__P__ATMRD__,W1__P__AWA____,*|W1__P__AWA____,
        ,W1__P_OADO____,*|W1__P_OADO____,W1__P_OAFP____,*|W1__P_OAFP____,W1NOP_OADO____,
        ,*|W1NOP_OADO____,W2__P__AAP____,*|W2__P__AAP____,W2MHP__PFI____,*|W2MHP__PFI____,
        ,WA__P__AAC____,*|WA__P__AAC____,WAOTP__PFI____,*|WAOTP__PFI____,WX__P__AGL____,
        ,*|WX__P__AGL____,WX__P_OA______,*|WX__P_OA______,WXNOP__PFI____,*|WXNOP__PFI____,
        ,WXNOP_OPFI____,*|WXNOP_OPFI____,WXOTP__ACALW__,*|WXOTP__ACALW__
        "
      "C" "WHITE"
        "0,*|0,G$__P__ELI____,*|G$__P__ELI____,G$OTP__ELI____,*|G$OTP__ELI____,
        ,G1SYP_OE______,*|G1SYP_OE______,GC__P__E__WI__,*|GC__P__E__WI__,GPSTP__E______,
        ,*|GPSTP__E______,GX__P__E______,*|GX__P__E______,GXNOP__ELI____,*|GXNOP__ELI____,
        ,GXSTP__E______,*|GXSTP__E______,GXSYP__E______,*|GXSYP__E______,GXSYP__ELI____,
        ,*|GXSYP__ELI____,W,*|W,W$NOP_OFI____,*|W$NOP_OFI____,W0__E__A______,
        ,*|W0__E__A______,W0__E__AWF____,*|W0__E__AWF____,W0__P__ELI____,*|W0__P__ELI____,
        ,W0OTP__A______,*|W0OTP__A______,W0OTP__AAP____,*|W0OTP__AAP____,W0OTP__AFPBRHT,
        ,*|W0OTP__AFPBRHT,W0TTE_________,*|W0TTE_________,W0TTE__A______,*|W0TTE__A______,
        ,W0TTP__A______,*|W0TTP__A______,W0TTR_________,*|W0TTR_________,W0TTR__A______,
        ,*|W0TTR__A______,WA,*|WA,WAO,*|WAO,WNX,*|WNX,WP,*|WP,WXNOE__A______,
        ,*|WXNOE__A______,WXNOP__AAP____,*|WXNOP__AAP____,WXNOP__E______,*|WXNOP__E______,
        ,WXNOP__ELI____,*|WXNOP__ELI____,WXSYP__E______,*|WXSYP__E______
        "
      ""
  )
  ;(upd1)(upd2)
  (princ)
)