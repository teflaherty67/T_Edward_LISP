;CYANLYR-Sets cyan layers           Scott E. Burke 10-9-97

(defun cyanlyr (/ ptype player)
               (setq ptype (getvar "MENUNAME"))
               (setq player (cond ((wcmatch ptype "*PLAN") "C0__p__a______")
                                  ((wcmatch ptype "*ELEV") "C0__e__a______")
                                  ((wcmatch ptype "*CBNT") "C0__ca_a______")
                            )
               )
               (command ".LAYER" "M" player "C" "CYAN" "" "")
               (princ)
)