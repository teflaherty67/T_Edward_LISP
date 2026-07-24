;WDF-Sets layers for floor plan without dimensions. Scott E. Burke
;                                                       11-21-97

(defun c:wdf ()
             (setvar "cmdecho" 0)
             (c:wd)
             (command "layer" 
                      "off" "Gxdip*"
                      ""
             )
             (princ)
)