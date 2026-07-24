;TBLK-Title Block. Insert title block on drawing. Configured for 21.5 x 34
;     sheet size.  Replaces BI-Border Insert.   Scott E. Burke  7-8-96 
;     Revised 4-27-97.

(DEFUN C:TBLK ()
              (SETVAR "CMDECHO" 0)
              (GETSCALE)
              (PROMPT "Name of Border Drawing to insert: ")
              (COMMAND "INSERT" PAUSE "0,0" GETSCL "" "")
              (PRINC)
)