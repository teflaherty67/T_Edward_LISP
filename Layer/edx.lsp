;EDX-sets working drawing (wd) layers properly when Xrefs are
;        in use.                    Scott E. Burke 7-12-01

(defun c:edx ()

 (defun *error* (msg)
    (setvar "EXPERT" 0)
    (princ msg)
    (olderr)
    (princ)
 )

  (setvar "CMDECHO" 0)
  (setvar "EXPERT" 1)
  (setvar "REGENMODE" 0)
  (command 
    ".LAYER"
       "C" "WHITE"
        "G$__P__ELI____,*|G$__P__ELI____,G$OTP__ELI____,*|G$OTP__ELI____,
        ,G1__P_OE______,*|G1__P_OE______,G1SYP_OE______,*|G1SYP_OE______,
        ,GC__P__E__WI__,*|GC__P__E__WI__,GPSTP__E______,*|GPSTP__E______,
        ,GX__P__E______,*|GX__P__E______,GXNOP__ELI____,*|GXNOP__ELI____,
        ,GXSTP__E______,*|GXSTP__E______,GXSYP__E______,*|GXSYP__E______,
        ,GXSYP__E______2,*|GXSYP__E______2,
        ,GXSYP__ELI____,*|GXSYP__ELI____,
        ,WSLAB,*|WSLAB,
        "
      "C" "86"
        "G$__P__PFI____,*|G$__P__PFI____,G$__P_OPFI____,*|G$__P_OPFI____,
        ,R0__P__ADO____,*|R0__P__ADO____,R0__P__AWABR__,*|R0__P__AWABR__,
        ,R1__P_OADO____,*|R1__P_OADO____,R1__P_OAWA____,*|R1__P_OAWA____,
        ,RXTOP__AWA____,*|RXTOP__AWA____,W$__P__PFI____,*|W$__P__PFI____,
        ,W$__P_OPFI____,*|W$__P_OPFI____,W$OTP__PFI____,*|W$OTP__PFI____,
        ,W0__P__A______,*|W0__P__A______,W0__P__AAP____,*|W0__P__AAP____,
        ,W0__P__ACALW__,*|W0__P__ACALW__,W0__P__ADO____,*|W0__P__ADO____,
        ,W0__P__ADO__SI,*|W0__P__ADO__SI,W0__P__AFP____,*|W0__P__AFP____,
        ,W0__P__AGL____,*|W0__P__AGL____,W0__P__AST____,*|W0__P__AST____,
        ,W0__P__ATMSV__,*|W0__P__ATMSV__,W0__P__AWAGLJA,*|W0__P__AWAGLJA,
        "
      "C" "86"
        "W0__P__PGL____,*|W0__P__PGL____,W0__P__PTM____,*|W0__P__PTM____,
        ,W1__P__A______,*|W1__P__A______,W1__P__ACAUP__,*|W1__P__ACAUP__,
        ,W1__P__ACAUPFT,*|W1__P__ACAUPFT,W1__P__ACL____,*|W1__P__ACL____,
        ,W1__P__AFP____,*|W1__P__AFP____,W1__P__ATMRD__,*|W1__P__ATMRD__,
        ,W1__P__AWA____,*|W1__P__AWA____,W1__P_OADO____,*|W1__P_OADO____,
        ,W1__P_OAFP____,*|W1__P_OAFP____,W1NOP_OADO____,*|W1NOP_OADO____,
        ,W2__P__AAP____,*|W2__P__AAP____,W2MHP__PFI____,*|W2MHP__PFI____,
        ,WA__P__AAC____,*|WA__P__AAC____,WAOTP__PFI____,*|WAOTP__PFI____,
        ,WX__P__AGL____,*|WX__P__AGL____,WX__P_OA______,*|WX__P_OA______,
        ,WXNOP__PFI____,*|WXNOP__PFI____,WXNOP_OPFI____,*|WXNOP_OPFI____,
        ,WXOTP__ACALW__,*|WXOTP__ACALW__,
        "
      "C" "135"
        "R0__P__AWA____,*|R0__P__AWA____,
      "
      "L" "CONTINUOUS"
        "G$__P__PFI____,*|G$__P__PFI____,G$__P__PFISP__,*|G$__P__PFISP__,
        ,G0__P__AAP____,*|G0__P__AAP____,G0__P__PFI____,*|G0__P__PFI____,
        ,GX__P__AAP____,*|GX__P__AAP____,W$__P__PFI____,*|W$__P__PFI____,
        ,W$OTP__PFI____,*|W$OTP__PFI____,W0__P__AAP____,*|W0__P__AAP____,
        "
      "OFF" "*"
      "ON" 
        "0,*|0,C0__P__AFL____,*|C0__P__AFL____,CXOTP__AWA____,
        ,*|CXOTP__AWA____,G*,*|G*,R*,*|R*,W*,*|W*,
        ,BORD-GREEN,*|BORD-GREEN,BORD-WHITE,*|BORD-WHITE,
        ,BORD-RED,*|BORD-RED,BORD-YELLOW,*|BORD-YELLOW,
        " 
      "OFF"
        "G0__CA_A______,*|G0__CA_A______,G0__CA_ACACTLW,*|G0__CA_ACACTLW,
        ,G0__CA_ACATKUP,*|G0__CA_ACATKUP,G0__CA_ATM____,*|G0__CA_ATM____,
        ,G0HACA_A______,*|G0HACA_A______,G0HACA_ACA____,*|G0HACA_ACA____,
        ,G0OTCA_A______,*|G0OTCA_A______,G0OTCA_APL____,*|G0OTCA_APL____,
        ,G1__CA_A______,*|G1__CA_A______,G1MHCA_PFI____,*|G1MHCA_PFI____,
        ,G1SYR__SFRSU__,*|G1SYR__SFRSU__,GA__P__SFRBG__,*|GA__P__SFRBG__,
        ,GD__P__SFRJO00,*|GD__P__SFRJO00,GD__P__SFRJO06,*|GD__P__SFRJO06,
        ,GD__P__SFRJO08,*|GD__P__SFRJO08,GD__P__SFRJOCL,*|GD__P__SFRJOCL,
        ,GD__R__SFRRA__,*|GD__R__SFRRA__,GD__R__SFRRA06,*|GD__R__SFRRA06,
        ,GD__R__SFRRA08,*|GD__R__SFRRA08,GD__R__SFRRA12,*|GD__R__SFRRA12,
        "
      "OFF"
        "GXDICA_A______,*|GXDICA_A______,GXDIP__A______,*|GXDIP__A______,
        ,GXDIP__AFL____,*|GXDIP__AFL____,GXDIP__SFN____,*|GXDIP__SFN____,
        ,GXHACA_A______,*|GXHACA_A______,GXHAP__AWABR__,*|GXHAP__AWABR__,
        ,GXHAP__AWABRSI,*|GXHAP__AWABRSI,GXSYP__1FN____,*|GXSYP__1FN____,
        ,GXSYP__ADO____,*|GXSYP__ADO____,GXSYP__AGL____,*|GXSYP__AGL____,
        ,GXSYP__SFN____,*|GXSYP__SFN____,GXTOP__SWA____,*|GXTOP__SWA____,
        ,R0__CA_A______,*|R0__CA_A______,R0__CA_ACL____,*|R0__CA_ACL____,
        ,R0__CA_AFL____,*|R0__CA_AFL____,R0__CA_ATM____,*|R0__CA_ATM____,
        ,R0__CA_AWA____,*|R0__CA_AWA____,R0__LE_A______,*|R0__LE_A______,
        ,R0__P__SSLFR__,*|R0__P__SSLFR__,R0NOCA_A______,*|R0NOCA_A______,
        "
      "OFF"
        "R0SYCA_A______,*|R0SYCA_A______,R0TGP__AWA____,*|R0TGP__AWA____,
        ,R0TGSH_A______,*|R0TGSH_A______,R0TTCA_A______,*|R0TTCA_A______,
        ,R0TTLE_A______,*|R0TTLE_A______,R1__CA_A______,*|R1__CA_A______,
        ,RA__P__SFRBE__,*|RA__P__SFRBE__,RA__P__SFRHD__,*|RA__P__SFRHD__,
        ,RA__R__SFRPU__,*|RA__R__SFRPU__,RX__R__SFRRG00,*|RX__R__SFRRG00,
        ,RX__R__SFRRG04,*|RX__R__SFRRG04,RX__R__SFRRG06,*|RX__R__SFRRG06,
        ,RX__R__SFRRG07,*|RX__R__SFRRG07,RX__R__SFRVA04,*|RX__R__SFRVA04,
        ,RX__R__SFRVA05,*|RX__R__SFRVA05,RX__R__SFRVA06,*|RX__R__SFRVA06,
        ,RX__R__SFRVA07,*|RX__R__SFRVA07,RXNOP__A______,*|RXNOP__A______,
        ,RXSYP__A______,*|RXSYP__A______,RXSYR__SFRSU__,*|RXSYR__SFRSU__,
        "
      "OFF"
        "RXSYSH_A______,*|RXSYSH_A______,RXTOP__SWA____,*|RXTOP__SWA____,
        ,W0__CA_A______,*|W0__CA_A______,W0__CA_ACA____,*|W0__CA_ACA____,
        ,W0__CA_ACABS__,*|W0__CA_ACABS__,W0__CA_ACACTUP,*|W0__CA_ACACTUP,
        ,W0__P__SSLLE__,*|W0__P__SSLLE__,W0NOLE_A______,*|W0NOLE_A______,
        ,W0NOP__A______,*|W0NOP__A______,W0NOP__ADO____,*|W0NOP__ADO____,
        ,W0SYCA_A______,*|W0SYCA_A______,W0TGSH_A______,*|W0TGSH_A______,
        ,W0TTCA_A______,*|W0TTCA_A______,W1__CA_A______,*|W1__CA_A______,
        ,W1__R__SFRCT__,*|W1__R__SFRCT__,W1MHCA_ACASV__,*|W1MHCA_ACASV__,
        ,W2__CA_ACADV__,*|W2__CA_ACADV__,WC__P__SFRJOFL,*|WC__P__SFRJOFL,
        ,WM__P__SFRSB__,*|WM__P__SFRSB__,WX__P__AAC____,*|WX__P__AAC____,
        ,WXNOCA_A______,*|WXNOCA_A______,
        "
      "OFF"
        "WXNOCA_T______,*|WXNOCA_T______,WXNOP__A______,*|WXNOP__A______,
        ,WXNOP__ACA____,*|WXNOP__ACA____,WXNOP__ACL____,*|WXNOP__ACL____,
        ,WXNOP__ADO____,*|WXNOP__ADO____,
        ,WXNOP__ADO____2,*|WXNOP__ADO____2,
        ,WXNOP__AFL____,*|WXNOP__AFL____,
        ,WXNOP__AGL____,*|WXNOP__AGL____,WXNOP__AST____,*|WXNOP__AST____,
        ,WXNOP__ATM____,*|WXNOP__ATM____,WXNOP__P______,*|WXNOP__P______,
        ,WXNOP__SFN____,*|WXNOP__SFN____,WXNOP__SFRBE__,*|WXNOP__SFRBE__,
        ,WXNOP__SFRJO__,*|WXNOP__SFRJO__,WXNOP__SFRJO00,*|WXNOP__SFRJO00,
        ,WXNOP__SFRJO06,*|WXNOP__SFRJO06,WXNOP__SFRJO08,*|WXNOP__SFRJO08,
        ,WXNOP__SFRJOFL,*|WXNOP__SFRJOFL,WXNOR__ARO____,*|WXNOR__ARO____,
        ,WXNOR__SFRCT__,*|WXNOR__SFRCT__,WXNOR__SFRRA06,*|WXNOR__SFRRA06,
        "
      "OFF"
        "WXNOR__SFRRA08,*|WXNOR__SFRRA08,WXNOR__SFRRA12,*|WXNOR__SFRRA12,
        ,WXNOR__SFRRG00,*|WXNOR__SFRRG00,WXNOR__SFRRG04,*|WXNOR__SFRRG04,
        ,WXNOR__SFRRG06,*|WXNOR__SFRRG06,WXNOR__SFRRG07,*|WXNOR__SFRRG07,
        ,WXNOR__SFRSU__,*|WXNOR__SFRSU__,WXNOR__SFRVA04,*|WXNOR__SFRVA04,
        ,WXNOR__SFRVA05,*|WXNOR__SFRVA05,WXNOR__SFRVA06,*|WXNOR__SFRVA06,
        ,WXNOR__SFRVA07,*|WXNOR__SFRVA07,WXSYP__1FN____,*|WXSYP__1FN____,
        ,WXSYP__A______,*|WXSYP__A______,WXSYP__AAC____,*|WXSYP__AAC____,
        ,WXSYP__ACL____,*|WXSYP__ACL____,WXSYP__AGL____,*|WXSYP__AGL____,
        ,WXSYP__AIN____,*|WXSYP__AIN____,WXSYP__SFR____,*|WXSYP__SFR____,
        ,WXSYSH_A______,*|WXSYSH_A______,
        "
      ""
  )
  (cond
    ((or (null GWA_T_) (= GWA_T_ 1.0))
     (command 
       ".LAYER" 
         "OFF"    "CXOTP__AWA____,*|CXOTP__AWA____"
         ""
     )
    )
    ((= GWA_T_ 2.0)
     (command
       ".LAYER"
         "ON"      "CXOTP__AWA____,*|CXOTP__AWA____"
         "OFF"     "R0__P__AWA____,*|R0__P__AWA____"
         ""
     )
    )
    ((= GWA_T_ 3.0)
     (command
       ".LAYER"
         "ON"      "CXOTP__AWA____,*|CXOTP__AWA____,
                   ,R0__P__AWA____,*|R0__P__AWA____,
                   "
         ""
     )
    )
    (T nil)
  )
  (setvar "EXPERT" 0) 
  (princ)
)