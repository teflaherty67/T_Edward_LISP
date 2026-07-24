;BROCHLAYER.lsp-sets layers for Beazer brochure drawings.  Scott E. Burke 1-7-00

(defun brochlayer ()
                  (command "layer" "s" "0"
                                   "off" "*" "y"
                                   "on" "0,*bord*,*g$__p__eli*,*g$otp__pfi*,*g0__p*,*g0hap__afl*,
                                          ,*g1mhp__aap*,*g2__p__aap*,*g2otp__aap*,
                                          ,*r0__de_a_*,*r0__le_a_*,*r0__p__a*,r0nop__a_*,
                                          ,*r0tgsh_a_*,*r0ttle_a_*,*r0ttp__a_*,*r0ttsh_a_*,
                                          ,*w,*w$__p__pfi*,*w$otp__pfi*,*w0__ca__a_*,*w0__p*,
                                          ,*w0nole_a_*,w0nop__a_*,*w0tgsh_a_*,*w0ttp__a_*,
                                          ,*w0otp__aap____,*w2__p__aap____,
                                          ,*w0ttsh_a_*,*w1__p*,*w1mop__ado_*,*w2__ca__acadv__,
                                          ,*wo__p__a_*,*g$otp__aap*,*gx__p__awaglsi,*g$__p__pfi*, 
                                          ,*wslab,*g0_____a______,*r0_____a______,
                                          ,*w0_____a______,*g1_____a______,*w1_____a______,            ;plan;

                                          ,front*|g*,front*|r*,front*|w*,0,                            ;elev;

                                          ,rsheet_text,wsheet_text,gsheet_text,defpoints"              ;sheet;

                                  "off" "*|w1__p__a______,*w0__p__eli____"

                                  "c" "red" "*|r0__p__awa____" ""
                  )
                  (princ)
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;PR.lsp-modification of Americad PR command  Scott E. Burke 12/7/99

(defun c:pr ()
            (setvar "cmdecho" 0)
            (brochlayer)
            (prompt "\nPresentation Drawing")
            (princ)
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


;BTXT.lsp-wblocks text from plan drawings for use in brochure drawings.
;Scott E. Burke  10-11-99

(defun c:btxt (/ ss uname name)
              (setvar "cmdecho" 0)
              (prompt "Pick text for brochure: ")
              (setq ss (ssget '((-4 . "<OR")
                                      (-4 . "<AND") (0 . "text") (8 . "r0nop*") (-4 . "AND>")
                   ;no room sizes     (-4 . "<AND") (0 . "text") (8 . "1text") (1 . "*-* X *-*") (-4 . "AND>")
                                (-4 . "OR>")
                               )
                       )
              )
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

(defun c:belev (/ name pt ss)
               (setvar "cmdecho" 0)
               (if (tblsearch "block" "front")
                   (progn (setq name (strcat "front" (getstring "Elevation letter: ") ".dwg"))
                          (if (findfile name) (command "wblock" name "y" "front")
                                              (command "wblock" name "front")
                          )
                   )
                   (progn (elevmod)
                          (brochlayer)
                          (setq name (strcat "front" (getstring "Elevation letter: ") ".dwg")
                                pt   (getpoint "\nIndicate reference point:  ")
                                ss   (ssget)
                          )
                          (if (findfile name) (command "wblock" name "y" "" pt ss "")
                                              (command "wblock" name "" pt ss "")
                          )
                          (command "oops")
                          (command "layer" "on" "*" "")
                   )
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
            ; (initget 1 "Roomname roomSize")
            ; (setq rmtext (getkword "Text to edit: Roomname/roomSize: "))
            ; (cond ((= rmtext "Roomname") (setq ss (ssget '((0 . "text") (8 . "1rmname")))))
              (setq ss (ssget '((0 . "text") (8 . "r0nop*")))) 
            ;       ((= rmtext "roomSize") (setq ss (ssget '((0 . "text") (8 . "1text")))))
            ; )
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

(defun c:bset (/ btype brochfile fbroch copyflr textcon ss fllst index flrent flrlt flrpt)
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
                        (setq bscalep (* 0.75 bscalee))
       )
;       (defun copyflr () 
;                      (setq ssck  (ssget "C" '(9 0) '(17 10.5) '((2 . "plan?")))
;                            fllst '((0 . "insert,text") 
;                                    (-4 . "<not") (2 . "*bro") (-4 . "not>")
;                                   )
;                      )
;                      (if (or (and (= housetype "1story") ssck)
;                              (and (= housetype "2story") (>= (sslength ssck) 2))
;                          )
;                          (progn (setq ss (ssget "C" '(9 0) '(17 10.5) fllst))
;                                 (command "copy" ss "" "9,0" "0,0")
;                                 (setq ss     (ssget "C" '(0 0) '(8 10.5) 
;                                                                '((0 . "insert")
;                                                                  (-4 . "<not") 
;                                                                  (2 . "*bro") 
;                                                                  (-4 . "not>")
;                                                                  )
;                                                           )
;                                       index  (- (sslength ss) 1)
;                                       flrent (ssname ss index)
;                                       flrlt  (entget flrent)
;                                       flrpt  (cdr (assoc 10 flrlt))
;                                       ss     (ssget "C" '(0 0) '(8 10.5) fllst)
;                                 )
;                                 (command "rotate" ss "" flrpt "-5")
;                          )
;                          (prompt "\nComplete execution of Floor and floorText prior to Lastflr!!")
;                      )
;       )
       (defun textcon ()
                      (setq ss (ssget "X" '((0 . "text") (8 . "w0nop*") (-4 . "<not") (1 . "*x*,*X*") (-4 . "not>"))))
                      (if ss (command "erase" ss ""))
                      (setq ss    (ssget "C" '(9 0) '(17 10.5) '((0 . "text") (8 . "*r0nop*")))
                            index (sslength ss)
                      )
                      (if ss (repeat index (progn (setq index   (- index 1)
                                                        textent (ssname ss index)
                                                        tlist   (entget textent) 
                                                        tlist   (progn (cond ((= housetype "1story") 
                                                                              (if (wcmatch (cdr (assoc 8 tlist))
                                                                                           "*R0NOP*"
                                                                                  )
                                                                                  (setq tsize (/ 3.0 32.0))
                                                                                  (setq tsize (/ 1.0 16.0))
                                                                              )
                                                                             )
                                                                             ((= housetype "2story") 
                                                                              (if (wcmatch (cdr (assoc 8 tlist))
                                                                                           "*R0NOP*"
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
                      ;(setq ss    (ssget "C" '(18 0) '(26 10.5) '((0 . "text") (8 . "?rmname,1text*")))
                      ;      index (sslength ss)
                      ;)
                      ;(if ss (repeat index (progn (setq index   (- index 1)
                      ;                                  textent (ssname ss index)
                      ;                                  tlist   (entget textent) 
                      ;                                  tlist   (progn (if (wcmatch (cdr (assoc 8 tlist))
                      ;                                                              "?RMNAME"
                      ;                                                     )
                      ;                                                     (setq tsize (/ 3.0 32.0))
                      ;                                                     (setq tsize (/ 1.0 16.0))
                      ;                                                  )
                      ;                                                  (subst (cons 40 tsize) (assoc 40 tlist) tlist)
                      ;                                          )
                      ;                            )
                      ;                            (entmod tlist)
                      ;                     )
                      ;       )
                      ;)
       )                          
              (initget  "Floor Option floorText opTText Elevation Partfloor partteXt textConfig Reset")
              (setq btype (getkword "\n    Object to add: Floor/floorText/Option/opTText/Elevation/Partfloor/partteXt 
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
                    ((= btype "Option")(progn (if (= housetype nil)(fbroch))
                                              (fbrochfile)
                                              (prompt "\nInsertion point: ")
                                              (setq bscaleo bscalef)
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
                    ((= btype "opTText")(progn (if (= housetype nil)(fbroch))
                                               (fbrochfile)
                                               (setq brochfile (strcat "*" brochfile)
                                                     bscaleo bscalef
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
                    ((= btype "Partfloor")(progn (if (= elevcount nil) (elevscale))
                                                 (fbrochfile)
                                                 (command "xref" "a" brochfile "scale" bscalep "rotate" "0" pause)
                                                 (brochlayer)
                                                 (c:bset)
                                          )
                    )
                    ((= btype "partteXt")(progn (if (= elevcount nil) (elevscale))
                                                (fbrochfile)
                                                (setq brochfile (strcat "*" brochfile)
                                                      pt (osnap (getpoint "Indicate Floor entity: ") "insert")
                                                 )
                                                 (command "insert" brochfile pt bscalep "0")
                                                 (c:bset)
                                          )
                    )
;                    ((= btype "Lastflr") (progn (if (= housetype nil)
;                                                      (progn (prompt "\nHouse configuration must be set!!")
;                                                             (fbroch)
;                                                             (copyflr)
;                                                      )
;                                                      (copyflr)
;                                                  ) 
;                                                  (c:bset)
;                                         )
;                   )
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
              (princ)
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;BHT.lsp-defines floor tile hatch for brochure insert.  Scott E. Burke  2-9-00

(defun c:bht (/ currlayer ss ent scale size base)
             (setvar "cmdecho" 0)
             (setq currlayer (getvar "clayer"))
             (command "layer" "m" "g0hap__afl____" 
                              "c" "86" ""
                              "l" "continuous" "" 
                              ""
             )                             
             (setq ss    (ssget "X" '((2 . "plan*")))
                   ent   (ssname ss 0)
                   scale (cdr (assoc 41 (entget ent)))
                   size  (* 8.0 scale)
                   base  (getpoint "\nIndicate base point for tile hatch: ")
             )
             (prompt "\nSelect objects for tile hatch: ")
             (setq ss (ssget))
             (command "snap" "r" base "0")
             (command "hatch" "u" "0" size "y" ss "")
             (command "layer" "s" currlayer "")
             (princ)
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;BNT.lsp-command to create text on brochure  Scott E. Burke 2-9-00 

(defun c:bnt (/ currlayer pt txt)
             (setvar "cmdecho" 0)
             (setq currlayer (getvar "clayer"))
             (command "layer" "m" "wsheet_text"
                              "c" "white" ""
                              "l" "continuous" ""
                              ""
             )
             (setq pt  (getpoint "\nText location: ")
                   txt (getstring T "\nText:  ")
             )
             (command "text" "s" "brochit" "j" "m" pt "0" txt)
             (command "layer" "s" currlayer "")
             (princ)
)     