(defun c:tto (/ lyrnam newnam newclr newlin ent entl)
  (setvar "EXPERT" 3)

;;;  Linetypes
  (command
    "._LINETYPE"
    "L"
    "DASHED"
    ""
    "L"
    "CENTER"
    ""
    "L"
    "PHANTOM"
    ""
    ""
    (command)
  ) ;_ end of command

;;;  Text Styles
  (foreach n '(("HELVETIC" "HELVETIC")
	       ("ROOMNAME" "HAND")
	       ("SIMPLEX" "HAND")
	       ("TITLE" "HELVETIC")
	       ("TITLETXT" "SIMPLEX")
	       ("TITLE-SML" "HAND")
	       ("NOTE" "HAND")
	      )
    (if	(setq ent (tblobjname "STYLE" (car n)))
      (entmod (setq entl (entget ent)
		    entl (subst (cons 3 (cadr n)) (assoc 3 entl) entl)
		    entl (subst '(40 . 0) (assoc 40 entl) entl)
	      ) ;_ end of setq
      ) ;_ end of entmod
      (entmake (list '(0 . "STYLE")
		     '(100 . "AcDbSymbolTableRecord")
		     '(100 . "AcDbTextStyleTableRecord")
		     (cons 2 (car n))
		     '(70 . 0)
		     '(40 . 0.0)
		     '(41 . 1.0)
		     '(50 . 0.0)
		     '(71 . 0)
		     (cons 3 (cadr n))
		     '(4 . "")
	       ) ;_ end of list
      ) ;_ end of entmake
    ) ;_ end of if
  ) ;_ end of foreach

;;;  Dimension Styles
  (setq ss (ssget "X" '((0 . "DIMENSION"))))
  (if ss
    (progn (entmod (setq stylst	(entget	(tblobjname
					  "DIMSTYLE"
					  (cdr (assoc 3 (entget (ssname ss 0))))
					) ;_ end of tblobjname
				) ;_ end of entget
			 stylst	(subst '(178 . 7) (assoc 178 stylst) stylst)
			 stylst	(subst '(176 . 7) (assoc 176 stylst) stylst)
		   ) ;_ end of setq
	   ) ;_ end of entmod
	   (setq index (sslength ss))
	   (while (> index 0)
	     (setq index (- index 1)
		   entl	 (entget (ssname ss index))
	     ) ;_ end of setq
	     (entmod (subst (cons 3 (cdr (assoc 2 stylst)))
			    (assoc 3 entl)
			    entl
		     ) ;_ end of subst
	     ) ;_ end of entmod
	   ) ;_ end of while
    ) ;_ end of progn
  ) ;_ end of if

;;;Entities
  (setq ss (ssget "X"))
  (if ss
    (progn (setq index (sslength ss))
	   (while (> index 0)
	     (setq index (- index 1)
		   entl	 (entget (ssname ss index))
	     ) ;_ end of setq
	     (if (assoc 62 entl)
	       (entmod (subst '(62 . 256) (assoc 62 entl) entl))
	     ) ;_ end of if
	   ) ;_ end of while
    ) ;_ end of progn
  ) ;_ end of if
  
  (setq ss (ssget "X" '((8 . "DEFPOINTS,STAIR,A-STRS-HDDN"))))
  (if ss
    (command "._ERASE" ss "")
  ) ;_ end of if

  (setq ss (ssget "X" '((62 . 4))))
  (if ss
    (progn
      (setq index (sslength ss))
      (while (> index 0)
	(setq index (- index 1))
	(entmod
	  (subst '(62 . 256)
		 (assoc 62 (setq entl (entget (ssname ss index))))
		 entl
	  ) ;_ end of subst
	) ;_ end of entmod
      ) ;_ end of while
    ) ;_ end of progn
  ) ;_ end of if

  (foreach n '("WN_TAGR" "WN_TAGL")
    (if	(setq entl (tblsearch "BLOCK" n))
      (progn
	(setq ent (cdr (assoc -2 entl)))
	(while ent
	  (if (wcmatch (cdr (assoc 0 (setq entl (entget ent))))
		       "POLYLINE,LINE"
	      ) ;_ end of wcmatch
	    (entmod (append '((62 . 3)) entl))
	  ) ;_ end of if
	  (setq ent (entnext ent))
	) ;_ end of while
      ) ;_ end of progn
    ) ;_ end of if
  ) ;_ end of foreach

  (setq	ss (ssget "X"
		  '((-4 . "<OR")
		    (-4 . "<AND")
		    (0 . "INSERT")
		    (2 . "SY00*")
		    (-4 . "AND>")
		    (-4 . "<AND")
		    (0 . "LINE")
		    (8 . "WXNOP__A______")
		    (-4 . "AND>")
		    (-4 . "OR>")
		   )
	   ) ;_ end of ssget
  ) ;_ end of setq
  (if ss
    (progn (setq index (sslength ss))
	   (while (> index 0)
	     (setq index (- index 1)
		   ent	 (ssname ss index)
		   entl	 (entget ent)
		   entl	 (subst '(8 . "RXSYSH_A______") (assoc 8 entl) entl)
	     ) ;_ end of setq
	     (entmod entl)
	     (if (and (assoc 2 entl)
		      (wcmatch (cdr (assoc 2 entl)) "SY001")
		 ) ;_ end of and
	       (setq attblk-lst
		      (if attblk-lst
			(cons ent attblk-lst)
			(list ent)
		      ) ;_ end of if
	       ) ;_ end of setq
	     ) ;_ end of if
	   ) ;_ end of while
    ) ;_ end of progn
  ) ;_ end of if
  (if attblk-lst
    (foreach n attblk-lst
      (setq ent n)
      (while
	(wcmatch
	  (cdr (assoc 0 (setq entl (entget (setq ent (entnext ent)))))
	  ) ;_ end of cdr
	  "ATTRIB"
	) ;_ end of wcmatch
	 (entmod (subst '(8 . "WXSYSH_A______") (assoc 8 entl) entl))
      ) ;_ end of while
    ) ;_ end of foreach
  ) ;_ end of if

  (setq ss (ssget "X" '((0 . "LINE,LWPOLYLINE") (8 . "A-DETL-IDEN"))))
  (if ss
    (progn (setq index (sslength ss))
	   (while (> index 0)
	     (setq index (- index 1)
		   entl	 (entget (ssname ss index))
	     ) ;_ end of setq
	     (entmod (subst '(8 . "RXSYSH_A______") (assoc 8 entl) entl))
	   ) ;_ end of while
    ) ;_ end of progn
  ) ;_ end of if


  (setq	ss (ssget "X"
		  '((-4 . "<OR")
		    (-4 . "<AND")
		    (0 . "LINE,LWPOLYLINE")
		    (8 . "A-AREA-IDEN")
		    (-4 . "AND>")
		    (-4 . "<AND")
		    (0 . "TEXT")
		    (8 . "A-AREA-IDEN")
		    (7 . "TITLE-SML")
		    (-4 . "AND>")
		    (-4 . "OR>")
		   )
	   ) ;_ end of ssget
  ) ;_ end of setq
  (if ss
    (progn (setq index (sslength ss))
	   (while (> index 0)
	     (setq index (- index 1)
		   entl	 (entget (ssname ss index))
		   entl	 (subst	(if (= (cdr (assoc 0 entl)) "TEXT")
				  '(8 . "R0TTLE_A______")
				  '(8 . "R0__LE_A______")
				) ;_ end of if
				(assoc 8 entl)
				entl
			 ) ;_ end of subst
	     ) ;_ end of setq
	     (entmod entl)
	   ) ;_ end of while
    ) ;_ end of progn
  ) ;_ end of if

  (setq ss (ssget "X" '((0 . "HATCH") (8 . "A-WALL"))))
  (if ss
    (progn (setq index (sslength ss))
	   (while (> index 0)
	     (setq index (- index 1)
		   entl	 (entget (ssname ss index))
	     ) ;_ end of setq
	     (entmod (subst '(8 . "G0HAP__AFP____") (assoc 8 entl) entl))
	   ) ;_ end of while
    ) ;_ end of progn
  ) ;_ end of if

 (setq ss (ssget "X" '((0 . "INSERT") (2 . "SSS,SLOPE"))))
 (if ss
   (foreach n '("SSS" "SLOPE")
     (if
       (setq ent (cdr (assoc -2 (tblsearch "BLOCK" n))))
	(while ent
	  (setq entl (entget ent))
	  (entmod (subst '(8 . "WXNOP__SFN____") (assoc 8 entl) entl))
	  (setq ent (entnext ent))
	) ;_ end of while
     ) ;_ end of if
   ) ;_ end of foreach
 ) ;_ end of if


  
															     
;;;  Layers
  (foreach n '(
;;;	       Floor Plan
	       ("A-WALL" "CXOTP__AWA____" 1 "CONTINUOUS")
	       ("P-FIXT" "W$OTP__PFI____" 7 "CONTINUOUS")
	       ("A_APPLIANCE" "W0__P__AAP____" 7 "CONTINUOUS")
	       ("A-CSWK-OVHD" "W1__P__ACAUP__" 253 "DASHED")
	       ("A-CSWK-BASE" "W0__P__ACALW__" 7 "CONTINUOUS")
	       ("A-WALL-LOW" "W1__P__AWA____" 253 "DASHED")
	       ("A-CSWK-ELEV" "W0__P__AWA____" 7 "CONTINUOUS")
	       ("A-FLOORING" "G0HAP__AFL____" 86 "CONTINUOUS")
	       ("A-GLAZ-IDEN" "WXSYP__AGL____" 7 "CONTINUOUS")
	       ("A-GLAZ" "WX__P__AGL____" 7 "CONTINUOUS")
	       ("SFLR-OUTLINE-OVRHD" "W1__P__ACL____" 253 "DASHED")
	       ("A-DOOR" "G0__P__ADOSW__" 3 "CONTINUOUS")
	       ("A-FLOR-APPL-OPTN" "G$OTP__AAP____" 3 "HIDDEN")
	       ("A-DIMS" "GXDIP__A______" 3 "CONTINUOUS")
	       ("A-FLOR-DIMS" "GXDIP__A______" 3 "CONTINUOUS")
	       ("A-FLOR-OVHD" "W1__P__ACL____" 253 "DASHED")
	       ("A-WALL-PRHT" "W0__P__AWA____" 7 "CONTINUOUS")
	       ("A-STRS-TRDS" "W0__P__A______" 7 "CONTINUOUS")
	       ("A-FLOR-SHLF" "W0__P__ATMSV__" 7 "CONTINUOUS")
	       ("A-FLOR-ROD" "W1__P__ATMRD__" 253 "DASHED")
	       ("A-FFIN-MEDM" "W0__P__A______" 7 "CONTINUOUS")
	       ("A-CLNG-LITE" "W1__P__ACL____" 253 "DASHED")
	       ("A-ROOM-NAME" "R0NOP__A______" 1 "CONTINUOUS")
	       ("A-AREA-IDEN" "W0NOP__A______" 7 "CONTINUOUS")
	       ("A-CLNG-NOTE" "WXNOP__ACL____" 7 "CONTINUOUS")
	       ("A-FLOR-MATL" "WXNOP__AFL____" 7 "CONTINUOUS")
	       ("A-FLOR-NOTE" "WXNOP__A______" 7 "CONTINUOUS")
	       ("A-ELEV-IDEN" "WXNOP__A______" 7 "CONTINUOUS")
	       ("A-BLOW-BLDG" "W1__R__ARO____" 253 "DASHED")
	       ("A-BLOW-ROOF" "G0__P__A______" 3 "CONTINUOUS")
	       ("A-DOOR-IDEN" "WXNOP__ADO____" 7 "CONTINUOUS")
	       ("A-FLOR-BLOW" "W1__P__AWA____" 253 "DASHED")
	       ("A-DETL-IDEN" "WXSYSH_A______" 7 "CONTINUOUS")
	       ("1FLR-OUTLINE-BELOW" "W1__P__AWA____" 253 "DASHED")
	       ("A-CLG-SOFFIT" "W1__P__ACL____" 253 "DASHED")
	       ("A-STRS-HRAL" "W0__P__A______" 7 "CONTINUOUS")
	       ("A-CLG-OTLN" "W1__P__ACL____" 253 "DASHED")
	       ("A-SCUTTLE" "W1__P__ACL____" 253 "DASHED")
	       ("A-CLNG-HGHT" "WXNOP__ACL____" 7 "CONTINUOUS")
	       ("TEXT" "WXNOP__A______" 7 "CONTINUOUS")
	       ("A-DETL-SYMB" "WXSYSH_A______" 7 "CONTINUOUS")
	       ("M-HVAC-EQPM" "W1__P__A______" 253 "DASHED")
	       ("A-BASE-HDDN" "W1__P__A______" 253 "DASHED")
	       ("A-FFIN-FINE" "W1__P__A______" 253 "DASHED")
	       ("RXSYSH_A______" "RXSYSH_A______" 1 "CONTINUOUS")
	       ("P-GAS-NOTE" "WXNOP__A______" 7 "CONTINUOUS")
	       ("A-FLOR-TEXT" "WXNOP__A______" 7 "CONTINUOUS")
	       ("R0TTLE_A______" "R0TTLE_A______" 1 "CONTINUOUS")
	       ("R0__LE_A______" "R0__LE_A______" 1 "CONTINUOUS")
	       ("A-FLOR-DIM" "GXDIP__A______" 3 "CONTINUOUS")
	       ("A-FLOR-SYMB" "RXSYSH_A______" 1 "CONTINUOUS")
	       ("A-FLOR-APPL" "G2OTP__AAP____" 3 "DASHED")
	       ("A-FLOR-APPL-NOTE" "WXNOP__AAP____" 7 "CONTINUOUS")
	       ("P-FIXT-NOTE" "WXNOP__AAP____" 7 "CONTINUOUS")
	       ("A-CLNG-FURR" "W1__P__ACL____" 253 "DASHED")
	       ("P-NOTE" "WXNOP__PFI____" 7 "CONTINUOUS")
	       ("P-DOMW-PIPE" "G$SYP__PFI____" 3 "CONTINUOUS")
	       ("A-FLOR-CURB" "W0__P__A______" 7 "CONTINUOUS")
	       ("A-ROOM-AREA" "W0NOP__A______" 7 "CONTINUOUS")
	       ("A-FLOR-FP-HRTH" "W0OTP__AFPBRHT" 7 "CONTINUOUS")
	       ("A-FLOR-FP" "W0__P__AFP____" 7 "CONTINUOUS")
	       ("A-AREA-NOTE" "W0NOP__A______" 7 "CONTINUOUS")
	       ("A-STRS-NOTE" "W0__P__AST____" 7 "CONTINUOUS")
	       ("S-COLS" "CXOTP__AWA____" 1 "CONTINUOUS")
	       ("A-WALL-ABOVE" "W1__P__ACL____" 253 "DASHED")
	       ("P-FIX-OPTN" "W$OTP__PFI____" 253 "DASHED")

;;;	       Electrical Plan
	       ("E-POWR-WIRE" "GC__P__E__WI__" 86 "CENTER")
	       ("E-POWR-CLNG" "GXSYP__ELI____" 3 "CONTINUOUS")
	       ("E-POWR-WALL" "GXSYP__E______" 3 "CONTINUOUS")

;;;	       Foundation
	       ("S-SLAB-DIMS" "GXDIP__SFN____" 3 "CONTINUOUS")
	       ("S-NOTE" "WXNOP__SFN____" 7 "CONTINUOUS")

;;;	       Areas
	       ("A-AREA-OTLN-FRAMING" "2XARP__TBLPLBO" 2 "CONTINUOUS")
	       ("A-AREA-OTLN-LIVING" "4XARP__TBLFCLV" 4 "CONTINUOUS")
	       ("A-AREA-OTLN-SLAB" "3XARP__TBLSLBO" 3 "CONTINUOUS")
	       ("A-AREA-OTLN-GARAGE" "5XARP__TBLFCNV" 5 "CONTINUOUS")
	       ("A-AREA-OTLN-PATIO" "2XARP__TBLFCPC" 2 "CONTINUOUS")

;;;	       Roof
	       ("A-ROOF-BLDG-OUTL" "W1__R__ARO____" 253 "DASHED")
	       ("A-ROOF-OTLN" "R0__R__ARO____" 1 "CONTINUOUS")
	       ("A-ROOF-RIDGE" "W0__R__ARO____" 7 "CONTINUOUS")
	       ("A-ROOF-NOTE" "WXNOR__ARO____" 7 "CONTINUOUS")

;;;	       Elevation
	       ("A-ELEV-BOLD" "R0__E__A______" 1 "CONTINUOUS")
	       ("A-ELEV-HEVY" "W0__E__A______" 7 "CONTINUOUS")
	       ("A-ELEV-MEDM" "G0__E__A______" 3 "CONTINUOUS")
	       ("A-ELEV-FINE" "G0__E__A______" 3 "CONTINUOUS")
	       ("A-SECT-SYMB" "RXSYSH_A_____" 1 "CONTINUOUS")
	       ("A-ELEVSYMB" "WXNOE__A______" 7 "CONTINUOUS")
	      )

    (setq lyrnam (nth 0 n)
	  newnam (nth 1 n)
	  newclr (nth 2 n)
	  newlin (nth 3 n)
    ) ;_ end of setq
    (setq ent (tblobjname "LAYER" lyrnam))
    (if	ent
      (progn
	(setq entl (entget ent)
	      entl (subst (cons	2
				(if (tblsearch "LAYER" newnam)
				  (while (tblsearch "LAYER" newnam)
				    (setq newnam (substr newnam
							 1
							 (- (strlen newnam) 1)
						 ) ;_ end of substr
				    ) ;_ end of setq
				  ) ;_ end of while
				  newnam
				) ;_ end of if
			  ) ;_ end of cons
			  (assoc 2 entl)
			  entl
		   ) ;_ end of subst
	      entl (subst (cons 62 newclr) (assoc 62 entl) entl)
	      entl (subst (cons 6 newlin) (assoc 6 entl) entl)
	) ;_ end of setq
	(entmod entl)
      ) ;_ end of progn
    ) ;_ end of if
  ) ;_ end of foreach

  (setvar "EXPERT" 0)
  (command ".REGEN")
  (princ)
) ;_ end of defun
