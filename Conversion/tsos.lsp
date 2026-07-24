;TSOS-their specs to our specs (layer, linetype conversion)- plat specific
;Scott E. Burke  8-31-00

(defun tsos ()
       (defun crlyr ()
             (if (tblsearch "layer" newlyr) 
                 nil
                 (entmake (list '(0 . "LAYER") '(100 . "AcDbSymbolTableRecord") 
                                '(100 . "AcDbLayerTableRecord") (cons 2 newlyr)
                                '(70 . 0) (cons 62 lyrclr) (cons 6 lyrlt)
                          )
                 )
             )
       )
       (defun mdent ()
                    (if ss (progn (setq index (sslength ss))
                                  (while (> index 0)
                                         (setq index (- index 1)
                                               ent   (entget (ssname ss index))
                                               ent   (subst (cons vartyp newvar)
                                                            (assoc vartyp ent)
                                                            ent
                                                     )
                                         )
                                         (entmod ent)
                                  )
                           )
                   )
       )
              (setvar "ltscale" 100)

;PROPERTY LINES
              (setq newlyr "RPROPERTYLINE"
                    lyrclr 1
                    lyrlt  "PHANTOM"
                    ss    (ssget "X" '((0 . "LINE,ARC") (8 . "2,3,6")))
              )
              (crlyr)
              (setq vartyp 8  newvar "RPROPERTYLINE") (mdent)
              (setq vartyp 62 newvar 256)             (mdent)
              (setq vartyp 6  newvar "BYLAYER")       (mdent)

;SETBACK LINES
              (setq newlyr "WSETBACK"
                    lyrclr 7
                    lyrlt  "DASHED"
                    ss    (ssget "X" '((0 . "LINE,ARC") (8 . "20")))
              )
              (crlyr)
              (setq vartyp 8  newvar "WSETBACK") (mdent)
              (setq vartyp 62 newvar 256)        (mdent)
              (setq vartyp 6  newvar "BYLAYER")  (mdent)

;EASEMENT LINES
              (setq newlyr "WEASEMENT"
                    lyrclr 7
                    lyrlt  "HIDDEN"
                    ss    (ssget "X" '((0 . "LINE,ARC") (8 . "18")))
              )
              (crlyr)
              (setq vartyp 8  newvar "WEASEMENT") (mdent)
              (setq vartyp 62 newvar 256)         (mdent)
              (setq vartyp 6  newvar "BYLAYER")   (mdent)

;CENTERLINES
              (setq newlyr "WCENTERLINE"
                    lyrclr 7
                    lyrlt  "CENTER"
                    ss    (ssget "X" '((0 . "LINE,ARC") (8 . "4")))
              )
              (crlyr)
              (setq vartyp 8  newvar "WCENTERLINE") (mdent)
              (setq vartyp 62 newvar 256)           (mdent)
              (setq vartyp 6  newvar "BYLAYER")     (mdent)

;|PROPERTY LINE TEXT
              (setq newlyr "WXNOP__A______"
                    lyrclr 7
                    lyrlt  "CONTINOUS"
                    ss (ssget "X" '((0 . "TEXT") (8 . "27")))
              )
              (crlyr)
              (setq vartyp 8  newvar "WXNOP__A______") (mdent)
              (setq vartyp 62 newvar 256)              (mdent)
              (setq vartyp 6  newvar "BYLAYER")        (mdent)
              (setq vartyp 7  newvar "SIMPLEX")        (mdent)
              (setq vartyp 40 newvar 20.0)             (mdent)|;
              (princ)
)
            

     