;ITMP-inserts "TMP_*" drawings created         Scott E. Burke  6-16-95
;     with the TMP command.

(DEFUN C:ITMP ()
              (SETQ STR (GETSTRING "\nBuilding no: "))
              (SETQ NAME (STRCAT "TMP_" STR))
       (DEFUN F1 ()
                 (COMMAND "LAYER" "M" "BX__P__AFL____" "C" "BLUE" "" "")
                 (COMMAND "INSERT" NAME "0,0" "" "" "")
       )
       (DEFUN F2 ()
                 (PROMPT (STRCAT "\nThe file " name " does not exist."))
       )
              (SETQ FILE (FINDFILE (STRCAT NAME ".DWG")))   
              (IF (= FILE nil) (F2) (F1))
              (PRINC)
)