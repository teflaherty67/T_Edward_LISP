					;DRX-erases default door bubbles from drawing.  Scott E. Burke
					;                                                            8-21-97 
(defun c:drx (/ ss)
  (setvar "cmdecho" 0)
  (setq ss (ssget "X" '((2 . "DRBBL"))))
  (command "erase" ss "")
  (princ)
)