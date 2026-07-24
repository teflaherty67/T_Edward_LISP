;WBB-wblock entire file(*) and update .bak file     Scott E. Burke 6-2-95
;                                            modified 10-7-97 for Rel. 14
(DEFUN C:WBB (/ F STR1 STR2)
             (SETVAR "CMDECHO" 0)
             (COMMAND "SAVE" "")
             (COMMAND "SAVE" "")
             (SETQ F (GETVAR "SAVENAME"))
             (SETQ STR1 "The drawing file ")
             (SETQ STR2 " and its .BAK file have been updated.")
             (COMMAND "WBLOCK" F "Y" "*")
             (PROMPT (STRCAT STR1 F STR2))
             (PRINC)
)