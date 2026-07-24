;ANNOTLYR7-defines white layer (color 7) annotation variables

(defun annotlyr7 (/ ptype lyrlt lyrclr)
                 (setq ptype   (getvar "MENUNAME")
                       lyrlt   "CONTINUOUS"
                       lyrclr  7
                       lyrst   0
                       lyrname (cond ((wcmatch ptype "*PLAN") "WXNOP__A______")
                                     ((wcmatch ptype "*ELEV") "WXNOE__A______")
                                     ((wcmatch ptype "*CBNT") "WXNOCA_A______")
                               )
                 )
                 (crlyr)
                 (princ)
)