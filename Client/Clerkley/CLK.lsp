;FWALL.lsp-solid hatch for double line walls.  Scott E. Burke  7-11-00

(defun c:fwall ()
               (setvar "cmdecho" 0)
               (command "layer"  "off" "*" "y" 
                                 "on" "*fp-wall,*fp-wind,*fp-plmb,*fp-cabb,*fp-stair,*fp-ac,*cxotp*,Gx__p__awaglsi"
                                 "m" "fp-shad"
                                 "c" "11" "" ""
               )
               (prompt "\nIndicate area for solid wall fill:  ")
               (command "bhatch" "a" "a" "n" "x" "p" "s")
               (princ)
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


;FBRK.lsp-brick hatch.  Scott E. Burke  7-11-00

(defun c:fbrk ()
              (setvar "cmdecho" 0)
              (command "layer"  "off" "*" "y" 
                                "on" "*fp-wall,*fp-wind,*fp-drsill,*cxotp*,Gx__p__awaglsi"
                                "m" "fp-hatch"
                                "c" "blue" "" ""
              )
              (prompt "\nIndicate area for brick hatch:  ")
              (command "bhatch" "a" "a" "y" "x" "p" "ANSI31" "2'6" "0")
              (princ)
)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


;WF.lsp-toggle wall hatch layer on/off  Scott E. Burke 7-11-00

(defun c:wf (/ entl colr)
            (setq entl (entget (tblobjname "layer" "fp-shad"))
                  colr (cdr (assoc 62 entl))
                  colr (- 0 colr)
                  entl (subst (cons 62 colr) (assoc 62 entl) entl)
            )
            (entmod entl)
            (princ)
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


;TL.lsp-toggles text layers  Scott E. Burke 7-11-00

(defun c:tl (/ lst entl colr )
            (setvar "blipmode" 0)
            (setvar "gridmode" 0)
            (if (tblsearch "layer" "fp-txlite") (setq lst (list "fp-txlite")))
            (if (tblsearch "layer" "fp-txthin") (setq lst (append lst (list "fp-txthin"))))
            (if (tblsearch "layer" "fp-txmed")  (setq lst (append lst (list "fp-txmed"))))
            (if (tblsearch "layer" "ev-txthin") (setq lst (append lst (list "ev-txthin"))))
            (foreach lyr lst
                         (progn (setq entl (entget (tblobjname "layer" lyr))
                                      colr (cdr (assoc 62 entl))
                                      colr (- 0 colr)
                                      entl (subst (cons 62 colr) (assoc 62 entl) entl)
                                )
                                (entmod entl)
                         )
            )
            (princ)
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


(defun laymk ()
             (setvar "cmdecho" 0)
             (command "layer" "m" newlay "c" lclr "" "lt" ltyp "" "")
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


(defun ssets ()
             (setq ss (ssget "X" edata))
)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


(defun chlay (/ index ent entl)
             (setq index (sslength ss))
             (while (> index 0)
                    (progn (setq index (- index 1)
                                 ent   (ssname ss index)
                                 entl  (entget ent)
                                 entl  (subst (cons 8 newlay) 
                                              (assoc 8 entl) 
                                              entl
                                       )
                           )
                           (entmod entl)
                    )
             )
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


(defun finup ()
             (laymk) (ssets) 
             (if ss (chlay))
)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


(defun laymod ()
              (if (tblsearch "layer" oldlay)
                  (progn (setq ent  (tblobjname "layer" oldlay)
                               entl (entget ent)
                               entl (subst (cons 2 newlay)
                                           (assoc 2 entl)
                                           entl
                                    )
                               entl (subst (cons 62 lclr) 
                                           (assoc 62 entl) 
                                           entl
                                    )
                         )
                         (entmod entl)
                  )
               )
)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
               

(defun c:layup ()
               (setvar "cmdecho" 0)
               (setvar "gridmode" 0)
               (setvar "blipmode" 0)
   ;FLOOR PLAN
         ;DIMENSIONS
               (setq newlay "Gxdip__a______" 
                     lclr   "3"
                     ltyp   "continuous"
                     edata  (list '(0 . "dimension"))
               )
               (finup)
               (if ss (progn (setvar "dimclre" 256)
                             (setvar "dimclrt" 7)
                             (setvar "dimse1" 0)
                             (setvar "dimse2" 0)
                             (command "dimstyle" "a" ss "")
                      )
               )
         ;FLOOR ANNOTATION
               (setq newlay "Wxnop__a______" 
                     lclr   "7"
                     ltyp   "continuous"
                     edata  (list '(8 . "Fp-txthin,Fp-txlite"))
               )
               (finup)
         ;ROOM TITLES
               (setq newlay "R0nop__a______" 
                     lclr   "1"
                     ltyp   "continuous"
                     edata  (list '(8 . "Fp-txmed"))
               )
               (finup)
         ;CEILING LINES
               (setq newlay "W1__p__acl____" 
                     lclr   "253"
                     ltyp   "dashed"
                     edata  (list '(8 . "Fp-cbrk"))
               )
               (finup)
         ;WINDOWS
               (setq newlay "Gx__p__awaglsi" 
                     lclr   "3"
                     ltyp   "continuous"
                     edata  (list '(8 . "Fp-wind"))
               )
               (finup)
               (setq newlay "Wx__p__agl____" 
                     lclr   "7"
                     ltyp   "continuous"
                     edata  (list '(8 . "Fp-glaz"))
               )
               (finup)
         ;PLUMBING FIXTURES
               (setq newlay "W$otp__pfi____" 
                     lclr   "7"
                     ltyp   "continuous"
                     edata  (list '(8 . "Fp-plmb"))
               )
               (finup)
         ;OPTIONAL FIXTURES
               (setq newlay "G1__p__a______" 
                     lclr   "86"
                     ltyp   "hidden"
                     edata  (list '(8 . "Fp-lthidd"))
               )
               (finup)
         ;APPLIANCES
               (setq newlay "G$otp__aap____" 
                     lclr   "3"
                     ltyp   "hidden"
                     edata  (list '(8 . "Fp-appl"))
               )
               (finup)
         ;MILLWORK
               (setq newlay "W0__p__a______" 
                     lclr   "7"
                     ltyp   "continuous"
                     edata  (list '(8 . "Fp-cabb"))
               )
               (finup)
               (setq newlay "W1__p__a______" 
                     lclr   "253"
                     ltyp   "dashed"
                     edata  (list '(8 . "Fp-cabu"))
               )
               (finup)
         ;STAIRS
               (setq newlay "W0__p__a______" 
                     lclr   "7"
                     ltyp   "continuous"
                     edata  (list '(8 . "Fp-stair"))
               )
               (finup)
         ;DOORS
               (setq newlay "G0__p__adosw__" 
                     lclr   "3"
                     ltyp   "continuous"
                     edata  (list '(8 . "Fp-door"))
               )
               (finup)
         ;MATERIAL TRANSITION
               (setq newlay "G0hap__afl____" 
                     lclr   "86"
                     ltyp   "continuous"
                     edata  (list '(8 . "Fp-flrm"))
               )
               (finup)
         ;DOOR SILL
               (setq newlay "W0__p__ado__si" 
                     lclr   "7"
                     ltyp   "continuous"
                     edata  (list '(8 . "Fp-drsill"))
               )
               (finup)
         ;FLATWORK
               (setq newlay "W0__p__a______" 
                     lclr   "7"
                     ltyp   "continuous"
                     edata  (list '(8 . "Fp-fltwk"))
               )
               (finup)
         ;FIREPLACE
               (setq newlay "W0__p__afp____" 
                     lclr   "7"
                     ltyp   "continuous"
                     edata  (list '(8 . "Fp-firep"))
               )
               (finup)
         ;BRICK HATCH
               (setq newlay "Gxhap__awabr__" 
                     lclr   "86"
                     ltyp   "continuous"
                     edata  (list '(8 . "Fp-hatch"))
               )
               (finup)
         ;WALL FILL
               (setq newlay "R0__p__awa____" 
                     lclr   "135"
                     ltyp   "continuous"
                     edata  (list '(8 . "Fp-shad"))
               )
               (finup)
         ;WALL LINES
               (setq newlay "Cxotp__awa____" 
                     lclr   "1"
                     ltyp   "continuous"
                     edata  (list '(8 . "Fp-wall"))
               )
               (finup)
         ;WALL OPTION
               (setq newlay "W1__p__a______" 
                     lclr   "253"
                     ltyp   "dashed"
                     edata  (list '(8 . "Fp-thidd"))
               )
               (finup)
         ;OTHER
               (setq newlay "W0__p__a______" 
                     lclr   "7"
                     ltyp   "continuous"
                     edata  (list '(8 . "Fp-ac"))
               )
               (finup)
         ;SHEET TITLES
               (setq newlay "R0ttp__a______" 
                     lclr   "1"
                     ltyp   "continuous"
                     edata  (list '(8 . "Fp-txthk"))
               )
               (finup)
   ;ELECTRICAL PLAN
         ;ANNOTATION
               (setq newlay "Wxnop__e______" 
                     lclr   "7"
                     ltyp   "continuous"
                     edata  (list '(8 . "El-txthin,El-txlite"))
               )
               (finup)
         ;WIRING
               (setq newlay "Gc__p__e__wi__" 
                     lclr   "7"
                     ltyp   "center"
                     edata  (list '(8 . "El-wire"))
               )
               (finup)
         ;FIXTURES
               (setq newlay "Gxsyp__eli____" 
                     lclr   "3"
                     ltyp   "continuous"
                     edata  (list '(8 . "El-fixt"))
               )
               (finup)
               (setq newlay "G1__p_oe______" 
                     lclr   "86"
                     ltyp   "dashed"
                     edata  (list '(8 . "El-thid"))
               )
               (finup)
         ;TITLES
               (setq newlay "Rx__le_e______" 
                     lclr   "1"
                     ltyp   "continuous"
                     edata  (list '(8 . "El-txmed"))
               )
               (finup)
         ;SHEET TITLES
               (setq newlay "Rxttp__e______" 
                     lclr   "1"
                     ltyp   "continuous"
                     edata  (list '(8 . "El-txthk"))
               )
               (finup)
         ;OTHER
               (setq newlay "Rx__le_e______" 
                     lclr   "1"
                     ltyp   "continuous"
                     edata  (list '(62 . 3))
               )
               (finup)
   ;CABINET
         ;DIMENSIONS
               (setq newlay "Gxdica_a______" 
                     lclr   "3"
                     ltyp   "continuous"
                     edata  (list '(0 . "dimension"))
               )
               (finup)
               (if ss (progn (setvar "dimclre" 256)
                             (setvar "dimclrt" 7)
                             (command "dimstyle" "a" ss "")
                      )
               )
         ;ANNOTATION
               (setq newlay "Wxnoca_a______" 
                     lclr   "7"
                     ltyp   "continuous"
                     edata  (list '(8 . "Ie-txthin,Ie-txlite"))
               )
               (finup)
         ;PROFILE
               (setq newlay "R0__ca_a______" 
                     lclr   "1"
                     ltyp   "continuous"
                     edata  (list '(8 . "Ie-prof"))
               )
               (finup)
         ;APPLIANCES
               (setq newlay "W1__ca_a______" 
                     lclr   "253"
                     ltyp   "dashed"
                     edata  (list '(8 . "Ie-apphid"))
               )
               (finup)
         ;FIXTURES
               (setq newlay "G0__ca_a______" 
                     lclr   "3"
                     ltyp   "continuous"
                     edata  (list '(8 . "Ie-cab,Ie-mirtil"))
               )
               (finup)
         ;THINLINE
               (setq newlay "G0hap__afl____" 
                     lclr   "86"
                     ltyp   "continuous"
                     edata  (list '(8 . "Ie-xlite"))
               )
               (finup)
         ;MEDIUMLINE
               (setq newlay "G0__ca_a______" 
                     lclr   "3"
                     ltyp   "continuous"
                     edata  (list '(8 . "Ie-med"))
               )
               (finup)
         ;TITLES
               (setq newlay "R0syca_a_____" 
                     lclr   "1"
                     ltyp   "continuous"
                     edata  (list '(8 . "Ie-txmed"))
               )
               (finup)
         ;SHEET TITLES
               (setq newlay "R0ttca_a______" 
                     lclr   "1"
                     ltyp   "continuous"
                     edata  (list '(8 . "Ie-txthk"))
               )
               (finup)
   ;SECTION
         ;ANNOTATION
               (setq newlay "Wxnoca_a______" 
                     lclr   "7"
                     ltyp   "continuous"
                     edata  (list '(8 . "Cs-txthin,Cs-txlite"))
               )
               (finup)
         ;PROFILE
               (setq newlay "R0__ca_a______" 
                     lclr   "1"
                     ltyp   "continuous"
                     edata  (list '(8 . "Cs-prof"))
               )
               (finup)
         ;BACKGROUND
               (setq newlay "G0__ca_a______" 
                     lclr   "3"
                     ltyp   "continuous"
                     edata  (list '(8 . "Cs-xlite"))
               )
               (finup)
         ;OTHER
               (setq newlay "G0__ca_a______" 
                     lclr   "3"
                     ltyp   "continuous"
                     edata  (list '(8 . "Cs-fram,Cs-bkgd"))
               )
               (finup)
         ;HIDDEN
               (setq newlay "G1__ca_a______" 
                     lclr   "86"
                     ltyp   "dashed"
                     edata  (list '(8 . "Cs-lthid"))
               )
               (finup)
         ;TITLES
               (setq newlay "R0noca_a_____" 
                     lclr   "1"
                     ltyp   "continuous"
                     edata  (list '(8 . "Cs-txmed"))
               )
               (finup)
         ;SHEET TITLES
               (setq newlay "R0ttca_a______" 
                     lclr   "1"
                     ltyp   "continuous"
                     edata  (list '(8 . "Cs-txthk"))
               )
               (finup)
   ;ROOF
         ;ANNOTATION
               (setq newlay "Wxnor__aro____" 
                     lclr   "7"
                     ltyp   "continuous"
                     edata  (list '(8 . "Fr-txthin,Fr-txlite"))
               )
               (finup)
         ;FOOTPRINT
               (setq newlay "W1__r__aro____" 
                     lclr   "253"
                     ltyp   "dashed"
                     edata  (list '(8 . "Fr-thid"))
               )
               (finup)
         ;OVERHANG
               (setq newlay "R0__r__aro____" 
                     lclr   "1"
                     ltyp   "continuous"
                     edata  (list '(8 . "Fr-roof"))
               )
               (finup)
         ;SHEET TITLE
               (setq newlay "R0ttr_________" 
                     lclr   "1"
                     ltyp   "continuous"
                     edata  (list '(8 . "Fr-txthk"))
               )
               (finup)
         ;OTHER
               (setq newlay "G0__e__a______"
                     lclr   "3"
                     ltyp   "continuous"
                     edata  (list '(8 . "Fr-thin"))
               )
               (finup)
   ;ELEVATION
         ;ANNOTATION
               (setq newlay "Wxnoe__a______" 
                     lclr   "7"
                     ltyp   "continuous"
                     edata  (list '(8 . "Ev-txthin,Ev-txlite"))
               )
               (finup)
         ;HATCH
               (setq newlay "G0hap__afl____" 
                     lclr   "86"
                     ltyp   "continuous"
                     edata  (list '(8 . "Ev-xlite,Ev-rend"))
               )
               (finup)
         ;THINLINE
               (setq newlay "G0__e__a______" 
                     lclr   "3"
                     ltyp   "continuous"
                     edata  (list '(8 . "Ev-thin"))
               )
               (finup)
         ;MEDIUMLINE
               (setq newlay "W0__e__a______" 
                     lclr   "7"
                     ltyp   "continuous"
                     edata  (list '(8 . "Ev-med"))
               )
               (finup)
         ;THICKLINE
               (setq newlay "R0__e__a______" 
                     lclr   "1"
                     ltyp   "continuous"
                     edata  (list '(8 . "Ev-prof"))
               )
               (finup)
         ;LITELINE
               (setq newlay "G0hap__afl____"
                     lclr   "86"
                     ltyp   "continuous"
                     edata  (list '(8 . "Ev-lite"))
               )
               (finup)
         ;SHEET TITLE
               (setq newlay "R0tte__a______" 
                     lclr   "1"
                     ltyp   "continuous"
                     edata  (list '(8 . "Ev-txthk"))
               )
               (finup) 
               
;MISC
         ;FLOOR
               (setq oldlay "fp-txlite"
                     newlay "Wxnop__a______" 
                     lclr   7
               )
               (laymod)

               (setq oldlay "fp-cabb"
                     newlay "Wxnop__a______" 
                     lclr   7
               )
               (laymod)
         
         ;ELECTRICAL
               (setq oldlay "el-txlite"
                     newlay "Wxnop__e______" 
                     lclr   7
               )
               (laymod)

               (setq oldlay "el-txthin"
                     newlay "Wxnop__e______" 
                     lclr   7
               )
               (laymod)

               (setq oldlay "el-fixt"
                     newlay "Gxsyp__e______" 
                     lclr   3
               )
               (laymod)

               (setq oldlay "el-thid"
                     newlay "Wxnop__e______" 
                     lclr   3
               )
               (laymod)

               (setq oldlay "el-lthid"
                     newlay "Wxnop__e______" 
                     lclr   3
               )
               (laymod)

               (setq oldlay "el-txmed"
                     newlay "Rx__le_e______" 
                     lclr   1
               )
               (laymod)

               (setq oldlay nil
                     newlay nil
                     lclr   nil
               )
               (princ)
)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


(defun c:ed ()
            (setvar "cmdecho" 0)
            (ed)
            (command "layer" "f"
                             "*|B*,*|C0*,*|Gxdi*,*|Gxhap_aw*,*|Gxsyp__1*,
                             ,*|Gxsyp__a*,*|Gxsyp__s*,*|M*,*|R0noc*,
                             ,*|R0tg*,*|R0ttc*,*|Ra*,*|Rxs*,*|Rxtop__s*,
                             ,*|W0hc*,*|W2__c*,*|Wx__p__aa*,
                             ,*|Wxnop__a______,*|Wxnop__acl*,
                             ,*|Wxnop__ado*,*|Wxnop__afl*,*|Wxnop__agl*,
                             ,*|Wxnop__sfn*,*|Wxsyp__1fn*,*|Wxsyp__a*,
                             ,*|Wxsyp__aac*,*|Wxsyp__acl*,*|Wxsyp__sfr*"

                             "on" "*|Cxotp__awa____"

                             "off" "*|R0nop__a______"
                             
                             ""
            )
            (princ)
)

               





