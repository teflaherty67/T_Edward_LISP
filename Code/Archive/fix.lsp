(DEFUN C:ED (/)
  (WD)
)

(defun ED (/)				; ELECTRICAL DRAWING, PLAN ONLY

  (menucmd "s=ac_elect-1")
  (setvar "EXPERT" 0)
  (SETVAR "CMDECHO" 0)
  (LYRMNU)				; Sets CMNLY
  (if (not wall_1)
    (load "plan7")
  )
  (cond
    ((or				;wall_1
       (= GWA_T_ nil)
       (= GWA_T_ 1.0)
     )
     (command
       "LAYER"		      "M"
       "GC__P__E__WI__"	      "C"
       "86"		      ""
       "LT"		      "CENTER"
       ""		      "LT"
       "CONTINUOUS"	      "?$????_*"; change all toggle linetypes to continuous, (ex plumbing)
       "LT"		      "DASHED"
       "?$????O*"			; change option toggle linetypes to dashed, (ex plumbing)
       "LT"		      "HIDDEN"
       "G$OTP__AAP____"			; washer outline
       "C"		      "W"
       "W$*"		      "C"
       "C"		      "C$*"
       "C"		      "G"
       "G$*"		      "C"
       "253"		      "W2MHP__PFI____"
					; change color of toggles
					; colorize for "ED"
       "C"		      "7"
       "G???P??E*"	      "C"
       "3"		      "G?DIP*"
       "C"		      "86"
       "W???P??ADO*,R???P??ADO*,W???P??P*,W???P??AGL*,W???P??ACA*,W?__P??A*"
       "C"		      "86"
       "R???P??AWA*,CXOTP__AWA____"
       "c"		      "86"
       "G$__P_?PFI____"	      "off"
       "*"		      "y"
       "on"		      "R*,W*,G*,0" ; eliminate need for colors
       "off"
       "??DI*,??SY???A*,??NO*,??SC*,??TG*,??LE*,????LE*,??HAP??AWA*,???????AAC*,GX__P__PFI*"
       "on"		      "R??????E*,W??????E*,G??????E*,R0NOP__A*"
       "on"		      "WA__P__AAC____" ; ironing board
       "on"		      "WXNOP__AAP____" ; appliance notes
       "on"		      "GX__P__PFI____" ; gas
       "on"		      "WXNOP__PFI____" ; hose bib note
       "off"		      "????CA*,????E*,????DE*,???????s*"
					; cabinet elevs,elevations,details,structural
       "on"		      "*|r*,*|w*,*|g*" ; xref borders
       "off"		      "??TGSH_A*,??TGSH_P*" ; border #s
       "off"		      "????E*"	; ELEVATION
					;          "on" "RX__R?_SFROH*"                     ; overhang with pitches
       "on"		      "???????Z*"
					; notes for WD and ED ex:"WXNOP__Z______"
       "on"		      "??????O*" ; options
					;wall_1 solid interior walls
					;UPD7              "M" "CXOTP__AWA____" "C" "1" ""  ; ED ONLY
       "M"		      "R0__P__AWA____"
       "C"		      "135"
       ""				; ED ONLY
       "ON"		      "R0__P??AWA____"
       "OFF"		      "CXOTP__AWA*"
       "on"		      "R???E*,W???E*,G???E*"
					; Elevation (plan skylights)
       "off"		      "???????1*" ; Arch/Struc combo
       "M"		      CMNLY
       ""
      )
    )					;wall_1
    ((= GWA_T_ 2.0)			;wall_2
     (command
       "LAYER"		       "M"
       "GC__P__E__WI__"	       "C"
       "86"		       ""
       "LT"		       "CENTER"
       ""		       "LT"
       "CONTINUOUS"	       "?$????_*"
					; change all toggle linetypes to continuous, (ex plumbing)
       "LT"		       "DASHED"
       "?$????O*"			; change option toggle linetypes to dashed, (ex plumbing)
       "LT"		       "HIDDEN"
       "G$OTP__AAP____"			; washer outline
       "C"		       "W"
       "W$*"		       "C"
       "C"		       "C$*"
       "C"		       "G"
       "G$*"		       "C"
       "253"		       "W2MHP__PFI____"
					; change color of toggles
					; colorize for "ED"
       "C"		       "7"
       "G???P??E*"	       "C"
       "3"		       "G?DIP*"
       "C"		       "86"
       "W???P??ADO*,R???P??ADO*,W???P??P*,W???P??AGL*,W???P??ACA*,W?__P??A*"
       "C"		       "86"
       "R???P??AWA*,CXOTP__AWA____"
       "c"		       "86"
       "G$__P_?PFI____"	       "off"
       "*"		       "y"
       "on"		       "R*,W*,G*,0" ; eliminate need for colors
       "off"
       "??DI*,??SY???A*,??NO*,??SC*,??TG*,??LE*,????LE*,??HAP??AWA*,???????AAC*,GX__P__PFI*"
       "on"		       "R??????E*,W??????E*,G??????E*,R0NOP__A*"
       "on"		       "WA__P__AAC____" ; ironing board
       "on"		       "WXNOP__AAP____" ; appliance notes
       "on"		       "GX__P__PFI____" ; gas
       "on"		       "WXNOP__PFI____" ; hose bib note
       "off"		       "????CA*,????E*,????DE*,???????s*"
					; cabinet elevs,elevations,details,structural
       "on"		       "*|r*,*|w*,*|g*" ; xref borders
       "off"		       "??TGSH_A*,??TGSH_P*" ; border #s
       "off"		       "????E*"	; ELEVATION
       "on"		       "??????O*" ; options
					;wall_2, outline of walls
       "M"		       "R0__P__AWA____" ;"C" "24" "" ; ED ONLY
       "M"		       "CXOTP__AWA____" ;"C" "1" "" ; ED ONLY
       "ON"		       "CXOTP__AWA*"
       "OFF"		       "R0__P??AWA____"
       "on"		       "R???E*,W???E*,G???E*"
					; Elevation (plan skylights)
       "off"		       "???????1*" ; Arch/Struc combo
       "M"		       CMNLY
       ""
      )
    )					;wall_2
    ((= GWA_T_ 3.0)			;wall_3
     (command
       "LAYER"		      "M"
       "GC__P__E__WI__"	      "C"
       "86"		      ""
       "LT"		      "CENTER"
       ""		      "LT"
       "CONTINUOUS"	      "?$????_*"; change all toggle linetypes to continuous, (ex plumbing)
       "LT"		      "DASHED"
       "?$????O*"			; change option toggle linetypes to dashed, (ex plumbing)
       "LT"		      "HIDDEN"
       "G$OTP__AAP____"			; washer outline
       "C"		      "W"
       "W$*"		      "C"
       "C"		      "C$*"
       "C"		      "G"
       "G$*"		      "C"
       "253"		      "W2MHP__PFI____"
					; change color of toggles
					; colorize for "ED"
       "C"		      "7"
       "G???P??E*"	      "C"
       "3"		      "G?DIP*"
       "C"		      "86"
       "W???P??ADO*,R???P??ADO*,W???P??P*,W???P??AGL*,W???P??ACA*,W?__P??A*"
       "C"		      "86"
       "R???P??AWA*,CXOTP__AWA____"
       "c"		      "86"
       "G$__P_?PFI____"	      "off"
       "*"		      "y"
       "on"		      "R*,W*,G*,0" ; eliminate need for colors
       "off"
       "??DI*,??SY???A*,??NO*,??SC*,??TG*,??LE*,????LE*,??HAP??AWA*,???????AAC*,GX__P__PFI*"
       "on"		      "R??????E*,W??????E*,G??????E*,R0NOP__A*"
       "on"		      "WA__P__AAC____" ; ironing board
       "on"		      "WXNOP__AAP____" ; appliance notes
       "on"		      "GX__P__PFI____" ; gas
       "on"		      "WXNOP__PFI____" ; hose bib note
       "off"		      "????CA*,????E*,????DE*,???????s*"
					; cabinet elevs,elevations,details,structural
       "on"		      "*|r*,*|w*,*|g*" ; xref borders
       "off"		      "??TGSH_A*,??TGSH_P*" ; border #s
       "off"		      "????E*"	; ELEVATION
       "on"		      "??????O*" ; options
					;wall_3, solid interior and outlines
       "M"		      "CXOTP__AWA____"
       "C"		      "1"
       ""				; ED ONLY
       "M"		      "R0__P__AWA____"
       "C"		      "135"
       ""				; ED ONLY
       "ON"		      "CXOTP__AWA*,R0__P??AWA____"
       "on"		      "R???E*,W???E*,G???E*"
					; Elevation (plan skylights)
       "off"		      "???????1*" ; Arch/Struc combo
       "M"		      CMNLY
       ""
      )
    )					;wall_3
  )					;cond
  (princ "\n ")
  (princ "\nElectrical Drawing")
					;  (if (= G_FDTG "FD") ; if Foundation Drawing was last setting
					;    (UPDFDP)   ;update foundation plumbing fixtures
					;  );if

					;if CBNT is primary menu must turn off cabinett layers for ED mode
  (if (= CMNLY "W0__CA_A______")
    (command "LAYER" "OFF" "W0__CA_A______" "Y" "")
  )


					;KMI special request for window printout
  (if (= G_CLNT "KMI")
    (command "LAYER"		   "OFF"
	     "W0__P__AGL____,WX__P__AGL____"
	     "ON"		   "GX__P__AWAGLSI"
	     ""
	    )
  )

  (setq G_FDTG "ED")
  (updall)				;r13-iron
  (updfdp)
  (prin1)
)

(defun c:wde ()
 (wde)
)

(defun WDE ()				; PLAN ONLY
  (setvar "EXPERT" 0)
  (SETVAR "CMDECHO" 0)
  (LYRMNU)				; Sets CMNLY
  (if (not wall_1)
    (load "plan7")
  )
  (cond
    ((or				;wall_1
       (= GWA_T_ nil)
       (= GWA_T_ 1.0)
     )
     (command "LAYER"		"M"		  CMNLY
	      "LT"		"CONTINUOUS"	  "?$????_*"
					; change all toggle linetypes to continuous, (ex plumbing)
	      "LT"		"DASHED"	  "?$????O*"
					; change option toggle linetypes to dashed, (ex plumbing)
	      "LT"		"HIDDEN"	  "G$OTP__AAP____"
	      "C"		"W"		  "W$*"
	      "C"		"C"		  "C$*"
	      "C"		"G"		  "G$*"
	      "C"		"253"		  "W2MHP__PFI____"
					; change color of toggles
					; colorize for "ED"
	      "C"		"3"		  "G??????E*"
	      "C"		"86"
	      "GC?????E??????,G1?????E*"	  "C"
	      "1"		"R??????ADO*,R??????AWA*"
	      "C"		"7"
	      "W??????ADO*,W??????P*,W??????AGL*,W??????ACA*,W?__???A*"
	      "C"		"253"		  "W1*,W2*"
	      "off"		"*"		  "y"
	      "on"		"R*,W*,G*,0"
					; eliminate need for colors
	      "on"		"*|r*,*|w*,*|g*" ; xref borders
	      "off"		"???????S*" ; structural
	      "off"		"??TGSH_E______,??TGSH_P*,??TGSH_ACA*"
					; Elec titleblock sheet #,etc.
	      "on"		"C0__P__AFL____" ;cyan wall    8-23-95
	      "on"		"RX__R?_SFROH*" ; overhang with pitches
					;wall_1 solid interior walls
	      "M"		"CXOTP__AWA____"  "C"
	      "4"		""		  "M"
	      "R0__P__AWA____"	"C"		  "24"
	      ""		"ON"		  "R0__P??AWA____"
	      "OFF"		"R0TGP__AWA____"
					; electrical panel toggle
	      "OFF"		"CXOTP__AWA*"	  "on"
	      "???????SFR*"		;struc framing 1-18-95
	      "off"		"M??????SFR*,C??????SFR*"
					;                   "off" "CCIDE__SFRPL*"
	      "on"		"R???E*,W???E*,G???E*"
					; Elevation (plan skylights)
	      "M"		CMNLY		  ""
	     )
    )					;wall_1
    ((= GWA_T_ 2.0)			;wall_2
     (command "LAYER"		"M"		  CMNLY
	      "LT"		"CONTINUOUS"	  "?$????_*"
					; change all toggle linetypes to continuous, (ex plumbing)
	      "LT"		"DASHED"	  "?$????O*"
					; change option toggle linetypes to dashed, (ex plumbing)
	      "LT"		"HIDDEN"	  "G$OTP__AAP____"
	      "C"		"W"		  "W$*"
	      "C"		"C"		  "C$*"
	      "C"		"G"		  "G$*"
	      "C"		"253"		  "W2MHP__PFI____"
					; change color of toggles
					; colorize for "ED"
	      "C"		"3"		  "G??????E*"
	      "C"		"86"		  "GC?????E*,G1?????E*"
	      "C"		"1"
	      "R??????ADO*,R??????AWA*"		  "C"
	      "7"
	      "W??????ADO*,W??????P*,W??????AGL*,W??????ACA*,W?__???A*"
	      "C"		"253"		  "W1*,W2*"
	      "off"		"*"		  "y"
	      "on"		"R*,W*,G*,0"
					; eliminate need for colors
	      "on"		"*|r*,*|w*,*|g*" ; xref borders
	      "off"		"???????S*" ; structural
	      "off"		"??TGSH_E______,??TGSH_P*,??TGSH_ACA*"
					; Elec titleblock sheet #,etc.
	      "OFF"		"R0TGP__AWA____" ; elec panel toggle
	      "on"		"C0__P__AFL____" ;cyan wall 8-23-95
					;wall_2, outline of walls
	      "M"		"R0__P__AWA____"  "C"
	      "24"		""		  "M"
	      "CXOTP__AWA____"	"C"		  "1"
	      ""		"ON"		  "CXOTP__AWA*"
	      "OFF"		"R0__P??AWA____"  "on"
	      "???????sfr*"		;struc framing
	      "off"		"M??????SFR*,C??????SFR*"
					;                   "off" "CCIDE__SFRPL*"
	      "on"		"R???E*,W???E*,G???E*"
					; Elevation (plan skylights)
	      "M"		CMNLY		  ""
	     )
    )					;wall_2
    ((= GWA_T_ 3.0)			;wall_3
     (command "LAYER"		 "M"		    CMNLY
	      "LT"		 "CONTINUOUS"	    "?$????_*"
					; change all toggle linetypes to continuous, (ex plumbing)
	      "LT"		 "DASHED"	    "?$????O*"
					; change option toggle linetypes to dashed, (ex plumbing)
	      "LT"		 "HIDDEN"	    "G$OTP__AAP____"
	      "C"		 "W"		    "W$*"
	      "C"		 "C"		    "C$*"
	      "C"		 "G"		    "G$*"
	      "C"		 "253"		    "W2MHP__PFI____"
					; change color of toggles
					; colorize for "ED"
	      "C"		 "3"		    "G??????E*"
	      "C"		 "86"
	      "GC?????E??????,G1?????E*"	    "C"
	      "1"		 "R??????ADO*,R??????AWA*"
	      "C"		 "7"
	      "W??????ADO*,W??????P*,W??????AGL*,W??????ACA*,W?__???A*"
	      "C"		 "253"		    "W1*,W2*"
	      "off"		 "*"		    "y"
	      "on"		 "R*,W*,G*,0"
					; eliminate need for colors
	      "on"		 "*|r*,*|w*,*|g*" ; xref borders
	      "off"		 "???????S*" ; structural
	      "off"		 "??TGSH_E______,??TGSH_P*,??TGSH_ACA*"
					; Elec titleblock sheet #,etc.
	      "OFF"		 "R0TGP__AWA____"
					; electrical panel toggle
	      "on"		 "C0__P__AFL____" ;cyan wall    8-23-95
					;wall_3, solid interior and outlines
	      "M"		 "CXOTP__AWA____"   "C"
	      "1"		 ""		    "M"
	      "R0__P__AWA____"	 "C"		    "135"
	      ""		 "ON"
	      "CXOTP__AWA*,R0__P??AWA____"	    "on"
	      "???????sfr*"		;struc framing
	      "off"		 "M??????SFR*,C??????SFR*"
					;                   "off" "CCIDE__SFRPL*"
	      "on"		 "R???E*,W???E*,G???E*"
					; Elevation (plan skylights)
	      "M"		 CMNLY		    ""
	     )
    )					;wall_3
  )					;cond
  (princ "\n ")
  (princ "\nWorking Drawing with Electrical")
					;  (if (or
					;        (= G_FDTG "FD") ; if Foundation Drawing was last setting
					;        (= G_FDTG "ED")
					;      )
					;    (UPDFDP)   ;update foundation plumbing fixtures
					;  );if

  (cond

					;KMI special request for window printout
    ((= G_CLNT "KMI")
     (command "LAYER"			 "OFF"
	      "W0__P__AGL____,WX__P__AGL____"
	      "ON"			 "GX__P__AWAGLSI,r3ide__sfrpl__"
					;2-22-95 john
	      ""
	     )
    )

					;GLANTZ special request - structural printout
    ((= G_CLNT "GLANTZ")
     (command "LAYER"
	      "ON"
	      "???????SFR*"
	      ""
     )
    )
  )					;cond

  (setq G_FDTG "WDE")
  (updall)				;r13-iron
  (updfdp)
  (prin1)
)

(defun C:PR ()
  (PRES)
  (princ "\n ")
  (princ "\nPResentation drawing")
  (prin1)
)

(defun PRES ()				; PResentation drawings
  (setvar "EXPERT" 0)
  (SETVAR "CMDECHO" 0)
  (LYRMNU)				; Sets CMNLY
  (if (not wall_1)
    (load "plan7")
  )
  (cond
    ((or				;wall_1
       (= GWA_T_ nil)
       (= GWA_T_ 1.0)
     )
     (command "LAYER"		  "M"
	      CMNLY		  "LT"
	      "CONTINUOUS"	  "?$????_*"
					; change all toggle linetypes to continuous, (ex plumbing)
	      "LT"		  "DASHED"
	      "?$????O*"		; change option toggle linetypes to dashed, (ex plumbing)
	      "LT"		  "HIDDEN"
	      "G$OTP__AAP____"		; washer outline
	      "C"		  "W"
	      "W$*"		  "C"
	      "C"		  "C$*"
	      "C"		  "G"
	      "G$*"		  "C"
	      "253"		  "W2MHP__PFI____"
					; change color of toggles
					; colorize for "ED"
	      "C"		  "3"
	      "G??????E*"	  "C"
	      "86"		  "GC?????E*,G1?????E*"
	      "C"		  "1"
	      "R??????ADO*,R??????AWA*"
	      "C"		  "7"
	      "W??????ADO*,W??????P*,W??????AGL*,W??????ACA*,W?__???A*"
	      "C"		  "253"
	      "W1*,W2*"		  "off"
	      "*"		  "y"
	      "on"		  "R*,W*,G*,0"
					; eliminate need for colors
	      "off"		  "???????E*,???????S*"
	      "on"		  "?0?????e*" ; ceiling fans
	      "off"
	      "?x*,?a*,?b*,?c*,?d*,?e*,?f*,?g*,?h*,??sy*"
					;beware of ??sy*!
	      "on"		  "*|r*,*|w*,*|g*"
	      "off"		  "??TGSH_P*,??TGSH_E*,??TGSH_ACA*"
					; border
	      "on"		  "W0SYSH*,G0SYSH*,R0SYSH*" ;3-16-95
					;                   "on"  "RX__R?_SFROH*"                   ; overhang with pitches
	      "off"		  "G0HAP__ACL??__,G0OTP__ACL____"
					; Plantledge/furrdown
	      "on"		  "WA__P__AAC____" ; ironing board
	      "off"		  "?1nop_oado*" ; optional door notes
					;wall_1 solid interior walls
	      "M"		  "CXOTP__AWA____"
	      "C"		  "4"
	      ""		  "M"
	      "R0__P__AWA____"	  "C"
	      "24"		  ""
	      "ON"		  "R0__P??AWA____"
	      "OFF"		  "CXOTP__AWA*"
	      "M"		  CMNLY
	      ""
	     )
    )					;wall_1
    ((= GWA_T_ 2.0)			;wall_2
     (command "LAYER"		 "M"		    CMNLY
	      "LT"		 "CONTINUOUS"	    "?$????_*"
					; change all toggle linetypes to continuous, (ex plumbing)
	      "LT"		 "DASHED"	    "?$????O*"
					; change option toggle linetypes to dashed, (ex plumbing)
	      "LT"		 "HIDDEN"	    "G$OTP__AAP____"
					; washer outline
	      "C"		 "W"		    "W$*"
	      "C"		 "C"		    "C$*"
	      "C"		 "G"		    "G$*"
	      "C"		 "253"		    "W2MHP__PFI____"
					; change color of toggles
					; colorize for "ED"
	      "C"		 "3"		    "G??????E*"
	      "C"		 "86"
	      "GC?????E*,G1?????E*"		    "C"
	      "1"		 "R??????ADO*,R??????AWA*"
	      "C"		 "7"
	      "W??????ADO*,W??????P*,W??????AGL*,W??????ACA*,W?__???A*"
	      "C"		 "253"		    "W1*,W2*"
	      "off"		 "*"		    "y"
	      "on"		 "R*,W*,G*,0"
					; eliminate need for colors
	      "off"		 "???????E*,???????S*"
	      "on"		 "?0?????e*" ; ceiling fans
	      "off"
	      "?x*,?a*,?b*,?c*,?d*,?e*,?f*,?g*,?h*,??sy*"
					;beware of ??sy*!
	      "on"		 "*|r*,*|w*,*|g*"   "off"
	      "??TGSH_P*,??TGSH_E*,??TGSH_ACA*" ; border
	      "on"		 "W0SYSH*,G0SYSH*,R0SYSH*" ;3-16-95
	      "on"		 "WA__P__AAC____" ; ironing board
	      "off"		 "?1nop_oado*" ; optional door notes
					;wall_2, outline of walls
	      "M"		 "R0__P__AWA____"   "C"
	      "24"		 ""		    "M"
	      "CXOTP__AWA____"	 "C"		    "1"
	      ""		 "ON"		    "CXOTP__AWA*"
	      "OFF"		 "R0__P??AWA____"   "M"
	      CMNLY		 ""
	     )
    )					;wall_2
    ((= GWA_T_ 3.0)			;wall_3
     (command "LAYER"		  "M"
	      CMNLY		  "LT"
	      "CONTINUOUS"	  "?$????_*"
					; change all toggle linetypes to continuous, (ex plumbing)
	      "LT"		  "DASHED"
	      "?$????O*"		; change option toggle linetypes to dashed, (ex plumbing)
	      "LT"		  "HIDDEN"
	      "G$OTP__AAP____"		; washer outline
	      "C"		  "W"
	      "W$*"		  "C"
	      "C"		  "C$*"
	      "C"		  "G"
	      "G$*"		  "C"
	      "253"		  "W2MHP__PFI____"
					; change color of toggles
					; colorize for "ED"
	      "C"		  "3"
	      "G??????E*"	  "C"
	      "86"		  "GC?????E*,G1?????E*"
	      "C"		  "1"
	      "R??????ADO*,R??????AWA*"
	      "C"		  "7"
	      "W??????ADO*,W??????P*,W??????AGL*,W??????ACA*,W?__???A*"
	      "C"		  "253"
	      "W1*,W2*"		  "off"
	      "*"		  "y"
	      "on"		  "R*,W*,G*,0"
					; eliminate need for colors
	      "off"		  "???????E*,???????S*"
	      "on"		  "?0?????e*" ; ceiling fans
	      "off"
	      "?x*,?a*,?b*,?c*,?d*,?e*,?f*,?g*,?h*,??sy*"
					;beware of ??sy*!
	      "on"		  "*|r*,*|w*,*|g*"
	      "off"		  "??TGSH_P*,??TGSH_E*,??TGSH_ACA*"
					; border
	      "on"		  "W0SYSH*,G0SYSH*,R0SYSH*" ;3-16-95
	      "on"		  "WA__P__AAC____" ; ironing board
	      "off"		  "?1nop_oado*" ; optional door notes
					;wall_3, solid interior and outlines
	      "M"		  "CXOTP__AWA____"
	      "C"		  "1"
	      ""		  "M"
	      "R0__P__AWA____"	  "C"
	      "135"		  ""
	      "ON"		  "CXOTP__AWA*,R0__P??AWA____"
	      "M"		  CMNLY
	      ""
	     )
    )					;wall_3
  )					;cond

					;  (if (= G_FDTG "FD") ; if Foundation Drawing was last setting
					;    (UPDFDP)   ;update foundation plumbing fixtures
					;  );if

  (FRNTGL)				;furniture/landscape toggle

					;KMI special request for window printout
  (if (= G_CLNT "KMI")
    (command "LAYER"		   "OFF"
	     "W0__P__AGL____,WX__P__AGL____"
	     "ON"		   "GX__P__AWAGLSI"
	     ""
	    )
  )

					;CNT special request for window printout
  (if (= G_CLNT "CNT")
    (command "LAYER"
	     "ON"
	     "GX__P__AWAGLSI"
	     ""
    )
  )


  (setq G_FDTG "PL")
  (updall)				;r13-iron
  (updfdp)
)