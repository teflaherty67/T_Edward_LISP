;WDX-sets working drawing (wd) layers properly when Xrefs are
;        in use.                    Scott E. Burke 7-18-01

(defun c:wdx ()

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
      "C" "RED"
        "R0__P__ADO____,*|R0__P__ADO____,R0__P__AWABR__,*|R0__P__AWABR__,
        ,R1__P_OADO____,*|R1__P_OADO____,R1__P_OAWA____,*|R1__P_OAWA____,
        ,RXTOP__AWA____,*|RXTOP__AWA____,
        "
      "C" "GREEN"
        "G$__P__PFI____,*|G$__P__PFI____,G$__P_OPFI____,*|G$__P_OPFI____,
        ,G$__P__ELI____,*|G$__P__ELI____,G$OTP__ELI____,*|G$OTP__ELI____,
        ,G1__P_OE______,*|G1__P_OE______,G1SYP_OE______,*|G1SYP_OE______,
        ,GC__P__E__WI__,*|GC__P__E__WI__,GPSTP__E______,*|GPSTP__E______,
        ,GX__P__E______,*|GX__P__E______,GXNOP__ELI____,*|GXNOP__ELI____,
        ,GXSTP__E______,*|GXSTP__E______,GXSYP__E______,*|GXSYP__E______,
        ,GXSYP__E______2,*|GXSYP__E______2,
        ,GXSYP__ELI____,*|GXSYP__ELI____,
        "
      "C" "WHITE"
        "W$__P__PFI____,*|W$__P__PFI____,W$__P_OPFI____,*|W$__P_OPFI____,
        ,W$OTP__PFI____,*|W$OTP__PFI____,W0__P__A______,*|W0__P__A______,
        ,W0__P__AAP____,*|W0__P__AAP____,W0__P__ACALW__,*|W0__P__ACALW__,
        ,W0__P__ADO____,*|W0__P__ADO____,W0__P__ADO__SI,*|W0__P__ADO__SI,
        ,W0__P__AFP____,*|W0__P__AFP____,W0__P__AGL____,*|W0__P__AGL____,
        ,W0__P__AST____,*|W0__P__AST____,W0__P__ATMSV__,*|W0__P__ATMSV__,
        ,W0__P__AWAGLJA,*|W0__P__AWAGLJA,WA__P__AAC____,*|WA__P__AAC____,
        ,WAOTP__PFI____,*|WAOTP__PFI____,
        ,WSLAB,*|WSLAB,
        ,WX__P__AGL____,*|WX__P__AGL____,WX__P_OA______,*|WX__P_OA______,
        ,WXNOP__PFI____,*|WXNOP__PFI____,WXNOP_OPFI____,*|WXNOP_OPFI____,
        ,WXOTP__ACALW__,*|WXOTP__ACALW__,
        "
      "C" "86"
        "G1__P_OE______,*|G1__P_OE______,G1SYP_OE______,*|G1SYP_OE______,
        ,GC__P__E__WI__,*|GC__P__E__WI__,
        "
      "C" "253"
        "W1__P__A______,*|W1__P__A______,W1__P__ACAUP__,*|W1__P__ACAUP__,
        ,W1__P__ACAUPFT,*|W1__P__ACAUPFT,W1__P__ACL____,*|W1__P__ACL____,
        ,W1__P__AFP____,*|W1__P__AFP____,W1__P__ATMRD__,*|W1__P__ATMRD__,
        ,W1__P__AWA____,*|W1__P__AWA____,W1__P_OADO____,*|W1__P_OADO____,
        ,W1__P_OAFP____,*|W1__P_OAFP____,W1NOP_OADO____,*|W1NOP_OADO____,
        ,W2__P__AAP____,*|W2__P__AAP____,W2MHP__PFI____,*|W2MHP__PFI____,
        "
      "L" "CONTINUOUS"
        "G$__P__PFI____,*|G$__P__PFI____,G$__P__PFISP__,*|G$__P__PFISP__,
        ,G0__P__AAP____,*|G0__P__AAP____,G0__P__PFI____,*|G0__P__PFI____,
        ,GX__P__AAP____,*|GX__P__AAP____,W$__P__PFI____,*|W$__P__PFI____,
        ,W$OTP__PFI____,*|W$OTP__PFI____,W0__P__AAP____,*|W0__P__AAP____,
        "
      "OFF" "*"
      "ON" 
        "0,*|0,C0__P__AFL____,*|C0__P__AFL____,G*,*|G*,R*,*|R*,W*,*|W*,
        ,BORD-GREEN,*|BORD-GREEN,BORD-WHITE,*|BORD-WHITE,
        ,BORD-RED,*|BORD-RED,BORD-YELLOW,*|BORD-YELLOW,
        "
      "OFF"
        "G$__P__ELI____,*|G$__P__ELI____,G$OTP__ELI____,*|G$OTP__ELI____,
        ,G1__P_OE______,*|G1__P_OE______,G1SYP_OE______,*|G1SYP_OE______,
        ,GC__P__E__WI__,*|GC__P__E__WI__,GPSTP__E______,*|GPSTP__E______,
        ,GX__P__E______,*|GX__P__E______,GXDIP__E______,*|GXDIP__E______,
        ,GXDIP__SFN____,*|GXDIP__SFN____,GXNOP__ELI____,*|GXNOP__ELI____,
        ,GXSTP__E______,*|GXSTP__E______,GXSYLE_E______,*|GXSYLE_E______,
        ,GXSYP__E______,*|GXSYP__E______,
        ,GXSYP__E______2,*|GXSYP__E______2,
        ,GXSYP__ELI____,*|GXSYP__ELI____,
        ,GXSYP__SFN____,*|GXSYP__SFN____,R0__P__SSLFR__,*|R0__P__SSLFR__,
        ,R0TGSH_E______,*|R0TGSH_E______,RX__LE_E______,*|RX__LE_E______,
        ,RXTTP__E______,*|RXTTP__E______,W0__P__ELI____,*|W0__P__ELI____,
        ,W0__P__SSLLE__,*|W0__P__SSLLE__,W0TGSH_E______,*|W0TGSH_E______,
        ,WX__LE_E______,*|WX__LE_E______,WXNOLE_E______,*|WXNOLE_E______,
        ,WXNOP__E______,*|WXNOP__E______,WXNOP__ELI____,*|WXNOP__ELI____,
        ,WXNOP__SFN____,*|WXNOP__SFN____,WXSYP__E______,*|WXSYP__E______,
        ,W1VENT,*|W1VENT,
        "
      ""
  )
  (cond
    ((or (null GWA_T_) (= GWA_T_ 1.0))
     (command 
       ".LAYER" 
         "C" "24" "R0__P__AWA____,*|R0__P__AWA____"
         "OFF"    "CXOTP__AWA____,*|CXOTP__AWA____"
         ""
     )
    )
    ((= GWA_T_ 2.0)
     (command
       ".LAYER"
         "C" "RED" "CXOTP__AWA____,*|CXOTP__AWA____"
         "ON"      "CXOTP__AWA____,*|CXOTP__AWA____"
         "OFF"     "R0__P__AWA____,*|R0__P__AWA____"
         ""
     )
    )
    ((= GWA_T_ 3.0)
     (command
       ".LAYER"
         "C" "RED" "CXOTP__AWA____,*|CXOTP__AWA____"
         "C" "135" "R0__P__AWA____,*|R0__P__AWA____"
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