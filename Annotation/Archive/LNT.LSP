(defun c:lnt () 

     (defun *error* (msg)
        (setvar "ORTHOMODE" curortho)
				(setvar "OSMODE" curosmode)
        (command "UCS" "")
        (foreach n '(lyrname curortho txtht txtstr txtrot txtstyl txtjust
                     txtjus txtjus2 txtstrp prstr ent txtpt2 txtlim txtlen 
                     poffs pdist pang pt pts entl pte ang swid ewid elist
                     txtuse txtlast htlast rotlast stylast jlast juslast apt
                     mir_yes txtpto angp
                    )
                    (set n nil)
        )
        (olderr)
        (princ)
     )

       (getscale)
       (annotlyr7)
       (setq curortho  (getvar "ORTHOMODE")
			       curosmode (getvar "OSMODE")
             txtht     (* getscl (/ 1.0 12.0))
             txtstr    (if txtstrp txtstrp "")
             txtrot    0
             txtstyl   (getvar "TEXTSTYLE")
             txtjust   (if txtjust txtjust "Middle")
             txtjus    (if txtjus txtjus 4)
             mir_yes   nil
       )
			 (setvar "OSMODE" 0)
       (while txtstr 
             (setq txtstrp txtstr
                   prstr   (if (= txtstr "")
                               (strcat "\nText:\nMIrror leader/ALign/Height"
                                       "/Rotation/Style/Justify/Match text"
                                       "/match all text Properties/<>  "
                               )
                               (strcat "\nText:\nREset/MIrror leader/ALign/Height"
                                       "/Rotation/Style/Justify/Match text"
                                       "/match all text Properties/<" 
                                       txtstr 
                                       ">  "
                               )
                           )
                   txtstr  (getstring T prstr)
                   txtuse  (if (and (/= (strcase txtstr) "H")
                                    (/= (strcase txtstr) "R")
                                    (/= (strcase txtstr) "S")
                                    (/= (strcase txtstr) "J")
                                    (/= (strcase txtstr) "AL")
                                    (/= (strcase txtstr) "MI")
                               )
                               txtstr txtstrp
                           ) 
             )
             (while (cond ((= (strcase txtstr) "AL")
                           (setq apt (progn (initget 1)
                                            (getpoint "\nIndicate alignment point:  ")
                                     )
                           )
                          )
                          ((= (strcase txtstr) "MI")
                           (if (or (= txtjust "Right") (= txtjust "Left"))
                               (princ (strcat "\n\"Justify\" option must be set to "
                                              "\"Middle\" to use this option"
                                      )
                               )
                               (setq mir_yes T)
                           )
                          )
                          ((= (strcase txtstr) "H")
                           (initget 4) 
                           (setq txtht (getreal (strcat "\nText Height:<"
                                                        (rtos (if htlast 
                                                                  htlast 
                                                                  (setq htlast (getvar "TEXTSIZE"))
                                                              )
                                                        )
                                                        ">  "
                                                )
                                       )
                                 txtht (if (null txtht) htlast txtht)
                           )
                          )
                          ((= (strcase txtstr) "R") 
                           (setq txtrot (getangle (strcat "\nRotation:<"
                                                          (angtos (if rotlast 
                                                                      rotlast 
                                                                      (setq rotlast 0)
                                                                  )
                                                                  0 2
                                                          )
                                                          ">  "
                                                  )
                                        )
                                 txtrot (if (null txtrot) rotlast txtrot)
                           )
                          )
                          ((= (strcase txtstr) "S")
                           (setq txtstyl (getstring (strcat "\nStyle:<"
                                                            (if stylast 
                                                                stylast 
                                                                (setq stylast (getvar "TEXTSTYLE"))
                                                            )
                                                            ">  "
                                                    )
                                         )
                                 txtstyl (if (= "" txtstyl) stylast txtstyl)
                                 txtstyl (if (null (tblsearch "STYLE" txtstyl))
                                             (progn (princ (strcat "\nStyle not defined!!"
                                                                   " Setting default style:"
                                                                   (getvar "TEXTSTYLE")
                                                           )
                                                    )
                                                    (getvar "TEXTSTYLE")
                                             )
                                             txtstyl
                                         )
                           )
                          )
                          ((= (strcase txtstr) "J")
                           (if mir_yes
                               (princ (strcat "\n\"Justify\" option not permitted when "
                                              "\"MIrror leader\" option is set-"
                                              "\nuse \"REset\" option to disable \"MIrror leader\""
                                      )
                               )
                               (progn (setq txtjust (progn (initget "Left Middle Right")
                                                           (getkword (strcat "\nJustify text"
                                                                             " Left/Middle/Right:<"
                                                                             (if juslast 
                                                                                 juslast 
                                                                                 (setq juslast "Middle")
                                                                             )
                                                                             ">  "
                                                                     )
                                                           )
                                                    )
                                            txtjust (if (null txtjust) juslast txtjust)
                                      )
                                      (cond ((= txtjust "Left")   (setq txtjus 0 txtjus2 2))
                                            ((= txtjust "Middle") (setq txtjus 4 txtjus2 0))
                                            ((= txtjust "Right")  (setq txtjus 2 txtjus2 2))
                                      )
                               )
                           )
                          )
                     )
                     (setq txtstr (getstring T (strcat "\nText:\nREset/MIrror leader/ALign/Height"
                                                       "/Rotation/Style/Justify/Match text"
                                                       "/match all text Properties/<"
                                                       txtuse 
                                                       ">  "
                                               )
                                  )
                     )
             )
             (setq txtstr  (cond ((null txtstr) txtstrp)
                                 ((and (= "" txtstr) (= "" txtstrp))
                                  (princ "\nNo text entered")
                                  (c:lnt)
                                 )
                                 ((= (strcase txtstr) "RE")
                                  (setq apt nil)
                                  (c:lnt)
                                 )
                                 ((= txtstr "") txtstrp)
                                 ((or (= (strcase txtstr) "M") (= (strcase txtstr) "P"))
                                  (while (null (setq ent (car (entsel "\nSelect text to match:  "))))
                                         (princ "\nNo entity selected")
                                  )
                                  (while (/= "TEXT" (cdr (assoc 0 (entget ent))))
                                         (princ "\nNo text selected")
                                         (setq ent (car (entsel "\nSelect text to match:  ")))
                                  )
                                  (if (= (strcase txtstr) "P")
                                      (setq lyrname (cdr (assoc 8  (entget ent)))
                                            txtht   (cdr (assoc 40 (entget ent)))
                                            txtrot  (cdr (assoc 50 (entget ent)))
                                            txtstyl (cdr (assoc 7  (entget ent)))
                                            txtjus  (cdr (assoc 72 (entget ent)))
                                            txtjust (cond ((= txtjus 0) 
                                                           (setq txtjus 0 txtjus2 2 txtjust "Left")
                                                          )
                                                          ((or (= txtjus 4) (= txtjus 1)) 
                                                           (setq txtjus 4 txtjus2 0 txtjust "Middle")
                                                          )
                                                          ((= txtjus 2) 
                                                           (setq txtjus 2 txtjus2 2 txtjust "Right")
                                                          )
                                                    )
                                      )
                                  ) 
                                  (cdr (assoc 1 (entget ent)))
                                 )
                                 (T txtstr)
                           )
                   txtpt2  (if apt (progn (setvar "ORTHOMODE" 1)
                                          (setq txtpt2 (getpoint apt "\nIndicate point:   ")
                                                apt    txtpt2
                                          )
                                   )
                                   (getpoint "\nIndicate point:   ")
                           )
             )
             (crtxt)
             (crent)
             (setq txtlast (entget (entlast))
                   htlast  (cdr (assoc 40 txtlast))
                   rotlast (cdr (assoc 50 txtlast))
                   stylast (cdr (assoc 7  txtlast))
                   jlast   (cdr (assoc 72 txtlast))
                   juslast (cond ((= jlast 0) "Left")
                                 ((or (= jlast 4) (= jlast 1)) "Middle")
                                 ((= jlast 2) "Right")
                           ) 
             )
             (command "UCS" "N" "Z" (cvunit txtrot "radians" "degree"))
             (annotlyr7)
             (setvar "ORTHOMODE" 1)
             (setq txtpt2 (trans txtpt2 0 1)
                   txtlim (textbox (list (cons 1 txtstr) (cons 40 txtht)))
                   txtlen (- (caadr txtlim) (caar txtlim))
                   poffs  (* getscl (/ 1.0 32.0))
                   pdist  (if (= txtjust "Middle")
                              (+ (/ txtlen 2.0) poffs)
                              (+ txtlen         poffs)
                          )
                   txtpto txtpt2
                   angp   (- txtrot (/ pi 2.0))
             )
             (while (null (setq pang (getangle txtpto (strcat "\nIndicate side for leader"
                                                              " or ENTER for new line of text:  "
                                                      )
                                     )
                          )
                    )
                    (setq txtstr (getstring T "\nNext line:  ")
                          txtpt2 (polar txtpt2 angp (* txtht 1.5))
                    )
                    (crtxt)
                    (crent)
             )
             (setq txtpt2 txtpto
                   pt     (cond ((= txtjust "Middle") (polar txtpt2 pang pdist))
                                ((and (= txtjust "Left") (equal pang 0 1))
                                 (polar txtpt2 pang pdist)
                                )
                                ((and (= txtjust "Left") (equal pang pi 1))
                                 (polar txtpt2 pang poffs)
                                )
                                ((and (= txtjust "Right") (equal pang 0 1))
                                 (polar txtpt2 pang poffs)
                                )
                                ((and (= txtjust "Right") (equal pang pi 1))
                                 (polar txtpt2 pang pdist)
                                )
                          )
                   pts    pt
                   pt     (trans pt 1 0)
             )
             (crpl-o)
                (crvtx)
                (setq pt pts
                      pt (progn (initget 129)
                                (getpoint pt "\nEnd point (right click)/<Next point>:  ")
                         )
                )
                (if (listp pt)
                    (progn (setq pt (trans pt 1 0))
                           (crvtx)
                           (crpl-c)
                           (crent)
                           (setq entl (entlast))
                           (crpl-o)
                           (crvtx)
                           (setvar "ORTHOMODE" 0)
                           (setq pt (trans pt 0 1))
                    )
                    (setq pt pts)
                )
                (setq pte  (progn (initget 1)
                                  (getpoint pt "\nEnd point:  ")
                           )
                      pte  (if (osnap pte "NEA") (osnap pte "NEA") pte)
                      ang  (angle pte pt)
                      pt   (polar pte ang (* getscl (/ 1.0 8.0)))
                      swid (* getscl (/ 1.0 24.0))
                      ewid 0
                      pt   (trans pt 1 0)
                )
                (crvtx)
                (setq swid nil
                      ewid nil
                      pt   pte
                      pt   (trans pt 1 0)
                )
                (crvtx)
            (crpl-c)
            (crent)
            (if entl 
                (progn (setq ent (entlast))
                       (command "PEDIT" ent "J" entl "" "")
                       (setq entl nil)
                )
            )
            (if mir_yes (progn (command "MIRROR" (entlast) 
                                                 ""
                                                 txtpt2
                                                 (polar txtpt2 (+ txtrot (/ pi 2.0)) 1)
                                                 "N"
                               )
                               (command "MIRROR" (entlast) 
                                                 ""
                                                 txtpt2
                                                 (polar txtpt2 txtrot 1)
                                                 "Y"
                               )
                               (setq mir_yes nil)
                        )
            )
            (command "UCS" "")
       )
			 (setvar "OSMODE" curosmode)
       (princ)
)