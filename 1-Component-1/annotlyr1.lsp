;ANNOTLYR1-defines red layer (color 1) annotation variables Scott E. Burke 2-12-01

(defun annotlyr1 (/ ptype lyrlt lyrclr)
                 (setq ptype   (getvar "MENUNAME")
                       lyrlt   "CONTINUOUS"
                       lyrclr  1
                       lyrname (cond ((wcmatch ptype "*PLAN") "R0NOP__A______")
                                     ((wcmatch ptype "*ELEV") "R0NOE__A______")
                                     ((wcmatch ptype "*CBNT") "R0NOCA_A______")
                               )
                 )
                 (crlyr)
                 (princ)
)