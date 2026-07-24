;J-calculator for jump plates on roof plans  Scott E. Burke

(defun c:j (/ plte ptch rrun)
           (setq plte (getdist "\nPlate difference: ")
                 ptch (getreal "\nPitch of roof at connection: ?/12 ")
                 rrun (* plte (/ 12.0 ptch))
           )
)