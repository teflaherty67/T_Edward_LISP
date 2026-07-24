;BROCHLAYER.lsp-sets layers for brochure drawings.  Scott E. Burke 10-11-99

(defun brochlayer ()
                  (command "layer" "s" "0"
                                   "off" "*" "y"
                                   "on" "*bord*,*|g$__p__eli*,*|g$otp__pfi*,*|g0__p*,*|g0hap__afl*,
                                          ,*|g1mhp__aap*,*|g2__p__aap*,*|g2otp__aap*,
                                          ,*|r0__de_a_*,*|r0__le_a_*,*|r0__p__a*,r0nop__a_*,
                                          ,*|r0tgsh_a_*,*|r0ttle_a_*,*|r0ttp__a_*,*|r0ttsh_a_*,
                                          ,*|w,*|w$__p__pfi*,*|w$otp__pfi*,*|w0__ca__a_*,*|w0__p*,
                                          ,*|w0nole_a_*,w0nop__a_*,*|w0tgsh_a_*,*|w0ttp__a_*,
                                          ,*|w0ttsh_a_*,*|w1__p*,*|w1mop__ado_*,*|w2__ca__acadv__,
                                          ,*|wo__p__a_*,*|g$otp__aap*,*|gx__p__awaglsi,*|g$__p__pfi*, 
                                          ,*|wslab,*|g0_____a______,*|r0_____a______,
                                          ,*|w0_____a______,*|g1_____a______,*|w1_____a______,         ;plan;

                                          ,front*|g*,front*|r*,front*|w*,0,                            ;elev;

                                          ,rsheet_text,wsheet_text,gsheet_text,defpoints"              ;sheet;

                                  "off" "*|w1__p__a______,*|g1__spanel"

                                  "c" "red" "*|r0__p__awa____" ""
                  )
                 (princ)
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;PR.lsp-modification of Americad PR command  Scott E. Burke 12/7/99

(defun c:pr ()
            (setvar "cmdecho" 0)
            (pres)
            (command "layer" "on" "gx__p__awaglsi"
                             "off" "r1__p__a______,w0__p__eli____,w1vent,w1__p__a______,
                                    ,R0planote,R1planote,R2spanel,G1__spanel"
                             ""
            )
            (princ)
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;BTXT.lsp-wblocks text from plan drawings for use in brochure drawings.
;Scott E. Burke  10-11-99

(defun c:btxt (/ ss uname name)
              (setvar "cmdecho" 0)
              (prompt "Pick text for brochure: ")
              (setq ss (ssget '((0 . "text") (8 . "r0nop*,w0nop*"))))
              (setq uname (getstring "\nProvide name for text selection-6 characters or less: "))
              (setq name (strcat "BT" uname ".dwg"))
              (if (findfile name)
                                (command "wblock" name "y" "" "0,0" ss "")
                                (command "wblock" name "" "0,0" ss "")
              )
              (command "oops")
              (princ)
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;BELEV.lsp-wblocks front elevation from elevation drawings for brochure drawings.
;Scott E. Burke 10-21-99

(defun c:belev (/ name)
               (setvar "cmdecho" 0)
               (setq name (strcat "front" (getstring "Elevation letter: ") ".dwg"))
               (if (findfile name)
                                (command "wblock" name "y" "front")
                                (command "wblock" name "front")
               )
               (princ)
)
                                        
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;THT.lsp-size text on brochure drawings  Scott E. Burke 10-21-99

(defun c:tht ()
             (setvar "cmdecho" 0)
       (defun btxtsize ()
                       (setq index (- index 1))
                       (setq textent (ssname ss index))
                       (setq tlist (entget textent)) 
                       (setq tlist (subst (cons 40 tsize) (assoc 40 tlist) tlist))
                       (entmod tlist)
       )
       (defun chtext ()
                     (setq tsize (getreal "Desired text size: "))
                     (setq index (sslength ss))
                     (repeat index (btxtsize))
                     (chtext)
       )
             (initget 1 "Roomname roomSize")
             (setq rmtext (getkword "Text to edit: Roomname/roomSize: "))
             (cond ((= rmtext "Roomname") (setq ss (ssget '((0 . "text") (8 . "r0nop*"))))) 
                   ((= rmtext "roomSize") (setq ss (ssget '((0 . "text") (8 . "w0nop*")))))
             )
             (chtext)
             (princ)
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;SID.lsp-sets layers for brochure insert  Scott E. Burke 10-12-99

(defun c:sid ()
             (setvar "cmdecho" 0)
             (prompt "\nSales Insert Drawing")
             (brochlayer)
             (princ)
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;BSET.lsp-utility to add drawings to brochure insert  Scott E. Burke 10-14-99

(defun c:bset (/ btype brochfile fbroch copyflr textcon ss fllst index flrent flrlt flrpt curosmode)
              (setq curosmode (getvar "OSMODE"))
							(setvar "OSMODE" 0)
              (setvar "cmdecho" 0)
       (defun fbroch ()
                     (initget 1 "1story 2story")
                     (setq housetype (getkword "\nHouse configuration: \n1story/2story: "))
                     (setq bscalef (cond ((= housetype "1story") 0.008)
                                         ((= housetype "2story") 0.006)
                                   )
                     )
       )
       (defun fbrochfile ()
                         (setq brochfile (getfiled "Select file for Brochure" "" "dwg" 8))
       )
       (defun elevscale ()
                        (setq elevcount (getint "Total number of elevations: "))
                        (if (< elevcount 3) (setq bscalee 0.008) (setq bscalee (* 3 (/ 0.008 elevcount))))
       )
       ;|(defun copyflr () 
                      (setq ssck  (ssget "C" '(9 0) '(17 10.5) '((2 . "plan?")))
                            fllst '((0 . "insert,text") 
                                    (-4 . "<not") (2 . "*bro") (-4 . "not>")
                                   )
                      )
                      (if (or (and (= housetype "1story") ssck)
                              (and (= housetype "2story") (>= (sslength ssck) 2))
                          )
                          (progn (setq ss (ssget "C" '(9 0) '(17 10.5) fllst))
                                 (command "copy" ss "" "9,0" "0,0")
                                 (setq ss     (ssget "C" '(0 0) '(8 10.5) 
                                                                '((0 . "insert")
                                                                  (-4 . "<not") 
                                                                  (2 . "*bro") 
                                                                  (-4 . "not>")
                                                                  )
                                                           )
                                       index  (- (sslength ss) 1)
                                       flrent (ssname ss index)
                                       flrlt  (entget flrent)
                                       flrpt  (cdr (assoc 10 flrlt))
                                       ss     (ssget "C" '(0 0) '(8 10.5) fllst)
                                 )
                                 (command "rotate" ss "" flrpt "-5")
                          )
                          (prompt "\nComplete execution of Floor and floorText prior to Lastflr!!")
                      )
       )|;
       (defun textcon ()
                      (setq ss (ssget "X" '((0 . "text") (8 . "w0nop*") (-4 . "<not") (1 . "*x*,*X*") (-4 . "not>"))))
                      (if ss (command "erase" ss ""))
                      (setq ss    (ssget "C" '(9 0) '(17 10.5) '((0 . "text") (8 . "r0nop*,w0nop*")))
                            index (sslength ss)
                      )
                      (if ss (repeat index (progn (setq index   (- index 1)
                                                        textent (ssname ss index)
                                                        tlist   (entget textent) 
                                                        tlist   (progn (cond ((= housetype "1story") 
                                                                              (if (wcmatch (cdr (assoc 8 tlist))
                                                                                           "R0NOP*"
                                                                                  )
                                                                                  (setq tsize (/ 3.0 32.0))
                                                                                  (setq tsize (/ 1.0 16.0))
                                                                              )
                                                                             )
                                                                             ((= housetype "2story") 
                                                                              (if (wcmatch (cdr (assoc 8 tlist))
                                                                                           "R0NOP*"
                                                                                  )
                                                                                  (setq tsize (/ 1.0 16.0))
                                                                                  (setq tsize (/ 3.0 64.0))
                                                                              )
                                                                             )
                                                                       )
                                                                       (subst (cons 40 tsize) (assoc 40 tlist) tlist)
                                                                )
                                                  )
                                                  (entmod tlist)
                                           )
                             )
                      )
                      (setq ss    (ssget "C" '(18 0) '(26 10.5) '((0 . "text") (8 . "r0nop*,w0nop*")))
                            index (sslength ss)
                      )
                      (if ss (repeat index (progn (setq index   (- index 1)
                                                        textent (ssname ss index)
                                                        tlist   (entget textent) 
                                                        tlist   (progn (if (wcmatch (cdr (assoc 8 tlist))
                                                                                    "R0NOP*"
                                                                           )
                                                                           (setq tsize (/ 3.0 32.0))
                                                                           (setq tsize (/ 1.0 16.0))
                                                                        )
                                                                        (subst (cons 40 tsize) (assoc 40 tlist) tlist)
                                                                )
                                                  )
                                                  (entmod tlist)
                                           )
                             )
                      )
       )                          
              (initget  "Floor Option floorText opTText Elevation Lastflr textConfig Reset")
              (setq btype (getkword "\n    Object to add: Floor/floorText/Option/opTText/Elevation 
                                     \nAction to perform: textConfig/Reset   "
                          )
              )
              (cond ((= btype "Floor") (progn (if (= housetype nil)(fbroch))
                                              (fbrochfile)
                                              (prompt "\nInsertion point: ")
                                              (command "xref" "a" brochfile "scale" bscalef "rotate" "0" pause)
                                              (brochlayer)
                                              (c:bset)
                                       )
                    )     
                    ((= btype "Option")(progn (fbrochfile)
                                              (prompt "\nInsertion point: ")
                                              (setq bscaleo 0.008)
                                              (command "xref" "a" brochfile "scale" bscaleo "rotate" "0" pause)
                                              (brochlayer)
                                              (c:bset)
                                       )
                    )
                    ((= btype "floorText")(progn (if (= housetype nil)(fbroch))
                                                 (fbrochfile)
                                                 (setq brochfile (strcat "*" brochfile)
                                                       pt (osnap (getpoint "Indicate Floor entity: ") "insert")
                                                 )
                                                 (command "insert" brochfile pt bscalef "0")
                                                 (c:bset)
                                          )
                    )
                    ((= btype "opTText")(progn (fbrochfile)
                                               (setq brochfile (strcat "*" brochfile)
                                                     bscaleo 0.008
                                                     pt (osnap (getpoint "Indicate Floor entity: ") "insert")
                                                )
                                                (command "insert" brochfile pt bscaleo "0")
                                                (c:bset)
                                        )
                    )
                    ((= btype "Elevation")(progn (if (= elevcount nil) (elevscale))
                                                 (fbrochfile)
                                                 (command "xref" "a" brochfile "scale" bscalee "rotate" "0" pause)
                                                 (brochlayer)
                                                 (c:bset)
                                          )
                    )
                    ((= btype "Lastflr") (progn (if (= housetype nil)
                                                      (progn (prompt "\nHouse configuration must be set!!")
                                                             (fbroch)
                                                             (copyflr)
                                                      )
                                                      (copyflr)
                                                  ) 
                                                  (c:bset)
                                         )
                   )
                   ((= btype "textConfig") (progn (if (= housetype nil)
                                                      (progn (prompt "\nHouse configuration must be set!!")
                                                             (fbroch)
                                                             (textcon)
                                                      )
                                                      (textcon)
                                                  )
                                                  (c:bset)
                                           )
                   )
                   ((= btype "Reset") (progn (fbroch) (c:bset)))
              )
							(setvar "OMSMODE" curosmode)
              (princ)
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


;BREX-exports brochure to dxf format  Scott E. Burke  10-3-00

(defun c:brex (/ index ent str strl schr str)
              (setvar "cmdecho" 0)
        (defun multexp ()
                       (setq index (sslength ss))
                       (while (> index 0)
                              (setq index (- index 1)
                                    ent   (ssname ss index)
                              )
                              (command "EXPLODE" ent)
                       )
        )
              (command "XREF" "B" "*")
              (setq ss (ssget "X" '((0 . "INSERT"))))
              (while ss 
                     (multexp)
                     (setq ss (ssget "X" '((0 . "INSERT,HATCH"))))
              )
              (setq ss   (ssget "X" '((0 . "ATTDEF") (8 . "0,PLAN*")))
                    str  (getvar "DWGNAME")
                    strl (strlen str)
                    schr (- strl 3)
                    str  (substr str 1 schr)
                    str  (strcat str "dxf")
              )
              (if ss (command "ERASE" ss ""))
              (command "dxfout" str "6")
              (command "QUIT" "y")
              (princ)
)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;       