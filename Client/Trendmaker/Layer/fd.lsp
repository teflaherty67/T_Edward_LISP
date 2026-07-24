;FD-sets foundation drawing (fd) layers properly in both non-Xref and
;   Xref drawings. Scott E. Burke 7-20-01 (modified by R. Gaines-10/02)

(defun c:fd ()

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
      "C" "135"
        "R0__P__AWA____,*|R0__P__AWA____,"
      "C" "86"
        "G$__P__PFI____,*|G$__P__PFI____,G$__P__PFISP__,*|G$__P__PFISP__,
        ,G$OTP__AAP____,*|G$OTP__AAP____,G0__P__AAP____,*|G0__P__AAP____,
        ,G0__P__PFI____,*|G0__P__PFI____,G1MHP__AAP____,*|G1MHP__AAP____,
        ,G2__P__AAP____,*|G2__P__AAP____,G2OTP__AAP____,*|G2OTP__AAP____,
        ,GX__P__AAP____,*|GX__P__AAP____,W$__P__PFI____,*|W$__P__PFI____,
        ,W$OTP__PFI____,*|W$OTP__PFI____,W0__P__AAP____,*|W0__P__AAP____,
        "
      "C" "RED"
        "WSLAB,*|WSLAB"
      "L" "HIDDEN"
        "G$__P__PFI____,*|G$__P__PFI____,G$__P__PFISP__,*|G$__P__PFISP__,
        ,G$OTP__AAP____,*|G$OTP__AAP____,G0__P__AAP____,*|G0__P__AAP____,
        ,G0__P__PFI____,*|G0__P__PFI____,G1MHP__AAP____,*|G1MHP__AAP____,
        ,G2__P__AAP____,*|G2__P__AAP____,G2OTP__AAP____,*|G2OTP__AAP____,
        ,GX__P__AAP____,*|GX__P__AAP____,W$__P__PFI____,*|W$__P__PFI____,
        ,W$OTP__PFI____,*|W$OTP__PFI____,W0__P__AAP____,*|W0__P__AAP____,
        "
      "OFF" "*"
      "ON"
        "G$__P__PFI____,*|G$__P__PFI____,
        ,G$__P__PFI____2,*|G$__P__PFI____2,
        ,G$__P__PFISP__,*|G$__P__PFISP__,
        ,G$OTP__AAP____,*|G$OTP__AAP____,G0__P__AAP____,*|G0__P__AAP____,
        ,G0__P__PFI____,*|G0__P__PFI____,G1MHP__AAP____,*|G1MHP__AAP____,
        ,G2__P__AAP____,*|G2__P__AAP____,G2OTP__AAP____,*|G2OTP__AAP____,
        ,GX__P__AAP____,*|GX__P__AAP____,GXDIE__A______,*|GXDIE__A______,
        ,GXDIP__SFN____,*|GXDIP__SFN____,GXSTP__P______,*|GXSTP__P______,
        ,GXSYP__1FN____,*|GXSYP__1FN____,R0__P__AWA____,*|R0__P__AWA____,
        ,R0__P__SSLFR__,*|R0__P__SSLFR__,R0TGSH_A______,*|R0TGSH_A______,
        ,R0TTP__A______,*|R0TTP__A______,R0TTP__AFN____,*|R0TTP__AFN____,
        ,R0TTSH_A______,*|R0TTSH_A______,W$__P__PFI____,*|W$__P__PFI____,
        ,W$OTP__PFI____,*|W$OTP__PFI____,W0_____A______2,*|W0_____A______2,
        ,W0__P__AAP____,*|W0__P__AAP____,W0__P__SSLLE__,*|W0__P__SSLLE__,
        ,W0TGSH_A______,*|W0TGSH_A______,W0TGSH_AFN____,*|W0TGSH_AFN____,
        ,W0TTP__A______,*|W0TTP__A______,W0TTSH_A______,*|W0TTSH_A______,
        ,W1__P__AWA____,*|W1__P__AWA____,W1VENT,*|W1VENT,
        ,W2__CA_ACADV__,*|W2__CA_ACADV__,W9__P__SSLLE__,*|W9__P__SSLLE__,
        ,WSLAB,*|WSLAB,
        ,WXNOP__SFN____,*|WXNOP__SFN____,WXSYP__1FN____,*|WXSYP__1FN____,
        ,*bord*,*|*bord*,*brdr*,*|*brdr*,*bdr*,*|*bdr*,
        ,r0plfnote,*|r0plfnote,r1plfnote,*|r1plfnote,
        "
      ""
  )
  (setvar "EXPERT" 0) 
  (princ)
)