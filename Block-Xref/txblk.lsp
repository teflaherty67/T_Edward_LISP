;TXBLK-inserts title block (object) as XREF.  Scott E. Burke 4-19-99

(DEFUN C:TXBLK ()
               (SETVAR "CMDECHO" 0)
               (GETSCALE)
               (PROMPT "Path of Border Drawing to insert: ")
               (COMMAND "xref" "a" PAUSE "0,0" GETSCL "" "")
               (PRINC)
)