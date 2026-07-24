;PRX-sets presentation drawing (pr) layers properly when Xrefs are
;    in use.                    Scott E. Burke 7-18-01

(defun c:prx ()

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
        "R0__P__ADO____,*|R0__P__ADO____,*$#$R0__P__ADO____,
        ,R0__P__AWABR__,*|R0__P__AWABR__,*$#$R0__P__AWABR__,
        ,R1__P_OADO____,*|R1__P_OADO____,*$#$R1__P_OADO____,
        ,R1__P_OAWA____,*|R1__P_OAWA____,*$#$R1__P_OAWA____,
        ,RXTOP__AWA____,*|RXTOP__AWA____,*$#$RXTOP__AWA____,
        "
      "C" "GREEN"
        "G$__P__PFI____,*|G$__P__PFI____,*$#$G$__P__PFI____,
        ,G$__P_OPFI____,*|G$__P_OPFI____,*$#$G$__P_OPFI____,
        ,G$__P__ELI____,*|G$__P__ELI____,*$#$G$__P__ELI____,
        ,G$OTP__ELI____,*|G$OTP__ELI____,*$#$G$OTP__ELI____,
        ,G1__P_OE______,*|G1__P_OE______,*$#$G1__P_OE______,
        ,G1SYP_OE______,*|G1SYP_OE______,*$#$G1SYP_OE______,
        ,GC__P__E__WI__,*|GC__P__E__WI__,*$#$GC__P__E__WI__,
        ,GPSTP__E______,*|GPSTP__E______,*$#$GPSTP__E______,
        ,GX__P__E______,*|GX__P__E______,*$#$GX__P__E______,
        ,GXNOP__ELI____,*|GXNOP__ELI____,*$#$GXNOP__ELI____,
        ,GXSTP__E______,*|GXSTP__E______,*$#$GXSTP__E______,
        ,GXSYP__E______,*|GXSYP__E______,*$#$GXSYP__E______,
        ,GXSYP__ELI____,*|GXSYP__ELI____,*$#$GXSYP__ELI____,
        "
      "C" "WHITE"
        "W$__P__PFI____,*|W$__P__PFI____,*$#$W$__P__PFI____,
        ,W$__P_OPFI____,*|W$__P_OPFI____,*$#$W$__P_OPFI____,
        ,W$OTP__PFI____,*|W$OTP__PFI____,*$#$W$OTP__PFI____,
        ,W0__P__A______,*|W0__P__A______,*$#$W0__P__A______,
        ,W0__P__AAP____,*|W0__P__AAP____,*$#$W0__P__AAP____,
        ,W0__P__ACALW__,*|W0__P__ACALW__,*$#$W0__P__ACALW__,
        ,W0__P__ADO____,*|W0__P__ADO____,*$#$W0__P__ADO____,
        ,W0__P__ADO__SI,*|W0__P__ADO__SI,*$#$W0__P__ADO__SI,
        ,W0__P__AFP____,*|W0__P__AFP____,*$#$W0__P__AFP____,
        ,W0__P__AGL____,*|W0__P__AGL____,*$#$W0__P__AGL____,
        ,W0__P__AST____,*|W0__P__AST____,*$#$W0__P__AST____,
        ,W0__P__ATMSV__,*|W0__P__ATMSV__,*$#$W0__P__ATMSV__,
        ,W0__P__AWAGLJA,*|W0__P__AWAGLJA,*$#$W0__P__AWAGLJA,
        ,WA__P__AAC____,*|WA__P__AAC____,*$#$WA__P__AAC____,
        ,WAOTP__PFI____,*|WAOTP__PFI____,*$#$WAOTP__PFI____,
        ,WSLAB,*|WSLAB,$#$WSLAB,
        ,WX__P__AGL____,*|WX__P__AGL____,*$#$WX__P__AGL____,
        ,WX__P_OA______,*|WX__P_OA______,*$#$WX__P_OA______,
        ,WXNOP__PFI____,*|WXNOP__PFI____,*$#$WXNOP__PFI____,
        ,WXNOP_OPFI____,*|WXNOP_OPFI____,*$#$WXNOP_OPFI____,
        ,WXOTP__ACALW__,*|WXOTP__ACALW__,*$#$WXOTP__ACALW__,
        "
      "C" "86"
        "G1__P_OE______,*|G1__P_OE______,*$#$G1__P_OE______,
        ,G1SYP_OE______,*|G1SYP_OE______,*$#$G1SYP_OE______,
        ,GC__P__E__WI__,*|GC__P__E__WI__,*$#$GC__P__E__WI__,
        "
      "C" "253"
        "W1__P__A______,*|W1__P__A______,*$#$W1__P__A______,
        ,W1__P__ACAUP__,*|W1__P__ACAUP__,*$#$W1__P__ACAUP__,
        ,W1__P__ACAUPFT,*|W1__P__ACAUPFT,*$#$W1__P__ACAUPFT,
        ,W1__P__ACL____,*|W1__P__ACL____,*$#$W1__P__ACL____,
        ,W1__P__AFP____,*|W1__P__AFP____,*$#$W1__P__AFP____,
        ,W1__P__ATMRD__,*|W1__P__ATMRD__,*$#$W1__P__ATMRD__,
        ,W1__P__AWA____,*|W1__P__AWA____,*$#$W1__P__AWA____,
        ,W1__P_OADO____,*|W1__P_OADO____,*$#$W1__P_OADO____,
        ,W1__P_OAFP____,*|W1__P_OAFP____,*$#$W1__P_OAFP____,
        ,W1NOP_OADO____,*|W1NOP_OADO____,*$#$W1NOP_OADO____,
        ,W2__P__AAP____,*|W2__P__AAP____,*$#$W2__P__AAP____,
        ,W2MHP__PFI____,*|W2MHP__PFI____,*$#$W2MHP__PFI____,
        "
      "L" "CONTINUOUS"
        "G$__P__PFI____,*|G$__P__PFI____,*$#$G$__P__PFI____,
        ,G$__P__PFISP__,*|G$__P__PFISP__,*$#$G$__P__PFISP__,
        ,G0__P__AAP____,*|G0__P__AAP____,*$#$G0__P__AAP____,
        ,G0__P__PFI____,*|G0__P__PFI____,*$#$G0__P__PFI____,
        ,GX__P__AAP____,*|GX__P__AAP____,*$#$GX__P__AAP____,
        ,W$__P__PFI____,*|W$__P__PFI____,*$#$W$__P__PFI____,
        ,W$OTP__PFI____,*|W$OTP__PFI____,*$#$W$OTP__PFI____,
        ,W0__P__AAP____,*|W0__P__AAP____,*$#$W0__P__AAP____,
        "
      "OFF" "*"
      "ON" 
        "0,*|0,*$#$0,
        ,CXOTP__AWA____,*|CXOTP__AWA____,*$#$CXOTP__AWA____,
        ,G$__P__P______,*|G$__P__P______,*$#$G$__P__P______,
        ,G$__P__PFI____,*|G$__P__PFI____,*$#$G$__P__PFI____,
        ,G$__P__PFISP__,*|G$__P__PFISP__,*$#$G$__P__PFISP__,
        ,G$__P_OP____,*|G$__P_OP____,*$#$G$__P_OP____,
        ,G$__P_OPFI____,*|G$__P_OPFI____,*$#$G$__P_OPFI____,
        ,G$__P_OPFISP__,*|G$__P_OPFISP__,*$#$G$__P_OPFISP__,
        ,G$OTP__AAP____,*|G$OTP__AAP____,*$#$G$OTP__AAP____,
        ,G0_____A______,*|G0_____A______,*$#$G0_____A______,
        "
      "ON"
        "G0__P__A______,*|G0__P__A______,*$#$G0__P__A______,
        ,G0__P__AAP____,*|G0__P__AAP____,*$#$G0__P__AAP____,
        ,G0__P__ADOSW__,*|G0__P__ADOSW__,*$#$G0__P__ADOSW__,
        ,G0__P__AFP____,*|G0__P__AFP____,*$#$G0__P__AFP____,
        ,G0__P__AWABRSI,*|G0__P__AWABRSI,*$#$G0__P__AWABRSI,
        ,G0__P__PFI____,*|G0__P__PFI____,*$#$G0__P__PFI____,
        ,G0HAP__ACLFD__,*|G0HAP__ACLFD__,*$#$G0HAP__ACLFD__,
        ,G0HAP__AFP____,*|G0HAP__AFP____,*$#$G0HAP__AFP____,
        ,G1__P__A______,*|G1__P__A______,*$#$G1__P__A______,
        "
      "ON"
        "G1__P_OADOSW__,*|G1__P_OADOSW__,*$#$G1__P_OADOSW__,
        ,G1__P_OADRSW__,*|G1__P_OADRSW__,*$#$G1__P_OADRSW__,
        ,G1__P_OAFP____,*|G1__P_OAFP____,*$#$G1__P_OAFP____,
        ,G1__P_OPFI____,*|G1__P_OPFI____,*$#$G1__P_OPFI____,
        ,G1MHP__AAP____,*|G1MHP__AAP____,*$#$G1MHP__AAP____,
        ,G2__P__AAP____,*|G2__P__AAP____,*$#$G2__P__AAP____,
        ,G2__P__ADOSW__,*|G2__P__ADOSW__,*$#$G2__P__ADOSW__,
        ,G2OTP__AAP____,*|G2OTP__AAP____,*$#$G2OTP__AAP____,
        ,GP,*|GP,*$#$GP,GPX,*|GPX,*$#$GPX,
        ,R0__P__ADO____,*|R0__P__ADO____,*$#$R0__P__ADO____,
        "
      "ON"
        "R0__P__AFPBR__,*|R0__P__AFPBR__,*$#$R0__P__AFPBR__,
        ,R0__P__AWA____,*|R0__P__AWA____,*$#$R0__P__AWA____,
        ,R0__P__AWABR__,*|R0__P__AWABR__,*$#$R0__P__AWABR__,
        ,R0NOCA_A______,*|R0NOCA_A______,*$#$R0NOCA_A______,
        ,R0NOP__A______,*|R0NOP__A______,*$#$R0NOP__A______,
        ,R0TGP__AWA____,*|R0TGP__AWA____,*$#$R0TGP__AWA____,
        ,R0TTCA_A______,*|R0TTCA_A______,*$#$R0TTCA_A______,
        ,R0TTE__A______,*|R0TTE__A______,*$#$R0TTE__A______,
        ,R0TTP__A______,*|R0TTP__A______,*$#$R0TTP__A______,
        ,R0TTR_________,*|R0TTR_________,*$#$R0TTR_________,
        "
      "ON"
        "R1__CA_A______,*|R1__CA_A______,*$#$R1__CA_A______,
        ,R1__P_OADO____,*|R1__P_OADO____,*$#$R1__P_OADO____,
        ,R1__P_OAFPBR__,*|R1__P_OAFPBR__,*$#$R1__P_OAFPBR__,
        ,R1__P_OAWA____,*|R1__P_OAWA____,*$#$R1__P_OAWA____,
        ,RW,*|RW,*$#$RW,W,*|W,*$#$W,
        ,W$__P__PFI____,*|W$__P__PFI____,*$#$W$__P__PFI____,
        ,W$__P_OPFI____,*|W$__P_OPFI____,*$#$W$__P_OPFI____,
        ,W$NOP_OFI____,*|W$NOP_OFI____,*$#$W$NOP_OFI____,
        ,W$OTP__PFI____,*|W$OTP__PFI____,*$#$W$OTP__PFI____,
        ,W0__E__A______,*|W0__E__A______,*$#$W0__E__A______,
        "
      "ON"
        "W0__E__AWF____,*|W0__E__AWF____,*$#$W0__E__AWF____,
        ,W0__P__A______,*|W0__P__A______,*$#$W0__P__A______,
        ,W0__P__AAP____,*|W0__P__AAP____,*$#$W0__P__AAP____,
        ,W0__P__ACALW__,*|W0__P__ACALW__,*$#$W0__P__ACALW__,
        ,W0__P__ADO____,*|W0__P__ADO____,*$#$W0__P__ADO____,
        ,W0__P__ADO__SI,*|W0__P__ADO__SI,*$#$W0__P__ADO__SI,
        ,W0__P__AFP____,*|W0__P__AFP____,*$#$W0__P__AFP____,
        ,W0__P__AGL____,*|W0__P__AGL____,*$#$W0__P__AGL____,
        ,W0__P__AST____,*|W0__P__AST____,*$#$W0__P__AST____,
        ,W0__P__ATMSV__,*|W0__P__ATMSV__,*$#$W0__P__ATMSV__,
        "
      "ON"
        "W0__P__AWAGLJA,*|W0__P__AWAGLJA,*$#$W0__P__AWAGLJA,
        ,W0__P__PGL____,*|W0__P__PGL____,*$#$W0__P__PGL____,
        ,W0__P__PTM____,*|W0__P__PTM____,*$#$W0__P__PTM____,
        ,W0NOP__A______,*|W0NOP__A______,*$#$W0NOP__A______,
        ,W0NOP__ADO____,*|W0NOP__ADO____,*$#$W0NOP__ADO____,
        ,W0OTP__A______,*|W0OTP__A______,*$#$W0OTP__A______,
        ,W0OTP__AAP____,*|W0OTP__AAP____,*$#$W0OTP__AAP____,
        ,W0OTP__AFPBRHT,*|W0OTP__AFPBRHT,*$#$W0OTP__AFPBRHT,
        ,W0TTCA_A______,*|W0TTCA_A______,*$#$W0TTCA_A______,
        "
      "ON"
        "W0TTE_________,*|W0TTE_________,*$#$W0TTE_________,
        ,W0TTE__A______,*|W0TTE__A______,*$#$W0TTE__A______,
        ,W0TTP__A______,*|W0TTP__A______,*$#$W0TTP__A______,
        ,W0TTR_________,*|W0TTR_________,*$#$W0TTR_________,
        ,W0TTR__A______,*|W0TTR__A______,*$#$W0TTR__A______,
        ,W1__P__A______,*|W1__P__A______,*$#$W1__P__A______,
        ,W1__P__ACAUP__,*|W1__P__ACAUP__,*$#$W1__P__ACAUP__,
        ,W1__P__ACAUPFT,*|W1__P__ACAUPFT,*$#$W1__P__ACAUPFT,
        ,W1__P__ACL____,*|W1__P__ACL____,*$#$W1__P__ACL____,
        ,W1__P__AFP____,*|W1__P__AFP____,*$#$W1__P__AFP____,
        "
      "ON"
        "W1__P__ATMRD__,*|W1__P__ATMRD__,*$#$W1__P__ATMRD__,
        ,W1__P__AWA____,*|W1__P__AWA____,*$#$W1__P__AWA____,
        ,W1__P_OADO____,*|W1__P_OADO____,*$#$W1__P_OADO____,
        ,W1__P_OAFP____,*|W1__P_OAFP____,*$#$W1__P_OAFP____,
        ,W1NOP_OAAP____,*|W1NOP_OAAP____,*$#$W1NOP_OAAP____,
        ,W1OTP_OAFPBRHT,*|W1OTP_OAFPBRHT,*$#$W1OTP_OAFPBRHT,
        ,W2__CA_ACADV__,*|W2__CA_ACADV__,*$#$W2__CA_ACADV__,
        ,W2__P__AAP____,*|W2__P__AAP____,*$#$W2__P__AAP____,
        ,W2MHP__PFI____,*|W2MHP__PFI____,*$#$W2MHP__PFI____,
        ,WA__P__AAC____,*|WA__P__AAC____,*$#$WA__P__AAC____,
        ,WNX,*|WNX,*$#$WNX,WP,*|WP,*$#$WP,
        ,WSLAB,*|WSLAB,*$#$WSLAB,
        "
      ""
  )
  (cond
    ((or (null GWA_T_) (= GWA_T_ 1.0))
     (command 
       ".LAYER" 
         "C" "24" "R0__P__AWA____,*|R0__P__AWA____,*$#$R0__P__AWA____"
         "OFF"    "CXOTP__AWA____,*|CXOTP__AWA____,*$#$CXOTP__AWA____"
         ""
     )
    )
    ((= GWA_T_ 2.0)
     (command
       ".LAYER"
         "C" "RED" "CXOTP__AWA____,*|CXOTP__AWA____,*$#$CXOTP__AWA____"
         "ON"      "CXOTP__AWA____,*|CXOTP__AWA____,*$#$CXOTP__AWA____"
         "OFF"     "R0__P__AWA____,*|R0__P__AWA____,*$#$R0__P__AWA____"
         ""
     )
    )
    ((= GWA_T_ 3.0)
     (command
       ".LAYER"
         "C" "RED" "CXOTP__AWA____,*|CXOTP__AWA____,*$#$CXOTP__AWA____"
         "C" "135" "R0__P__AWA____,*|R0__P__AWA____,*$#$R0__P__AWA____"
         "ON"      "CXOTP__AWA____,*|CXOTP__AWA____,*$#$CXOTP__AWA____,
                   ,R0__P__AWA____,*|R0__P__AWA____,*$#$R0__P__AWA____,
                   "
         ""
     )
    )
    (T nil)
  )
  (setvar "EXPERT" 0)
  (princ)
)