;TMP-Creates plan template from                    Scott E. Burke 6-15-95
;    multi-unit building plan.                     modified 8-22-97
(DEFUN C:TMP ()
             (SETQ STR (GETSTRING "\nBuilding No.: "))
             (SETQ NAME (STRCAT "TMP_" STR))
             (COMMAND "LAYER"
                      "S" "0"
                      "OFF" "*" "Y"
                      "ON" "*R0__P__AWA____,*R0__P__AWABR__,
                            ,*Cxotp__awa____,*W1__P__ACL____"
                      ""
             )
             (PROMPT (STRCAT "\nIndicate entities for " name ": "))
             (SETQ SS (SSGET 
                             '((-4 . "<NOT") 
                               (0 . "INSERT") 
                               (-4 . "NOT>")
                              )
                      )
             )
             (COMMAND "CHPROP" SS "" "LA" "0" "")
             (SETQ FILENAME (FINDFILE (STRCAT NAME ".DWG")))
   (DEFUN F1 () 
             (COMMAND "WBLOCK" NAME "" "0,0" SS "")
   )
   (DEFUN F2 () 
             (COMMAND "WBLOCK" NAME "Y" "" "0,0" SS "")
   )
             (IF (= FILENAME nil) (F1) (F2))
             (COMMAND "UNDO" "2")
             (COMMAND "LAYER" "ON" "*" "")
             (PRINC)
)