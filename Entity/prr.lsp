;PRR-Pitch rotation.  Function to rotate        Scott E. Burke 9-17-95
;     objects by input of roof pitch.

(DEFUN C:PRR ()
              (PROMPT "Pitch Rotation")
              (SETQ RISE (GETREAL "\nInput rise component (?/12): "))
              (SETQ ANGLE (ANGTOS (ATAN RISE 12))) 
              (SETQ SS (SSGET))
              (SETQ P (GETPOINT "\nIndicate base point: "))
              (COMMAND "ROTATE" SS "" P ANGLE)
              (PRINC)
)