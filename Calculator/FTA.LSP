;FTA-sq ft to acre calculator.  Scott E. Burke 10/5/99

(defun c:fta (/ rlnum acarea)
             (setvar "cmdecho" 0)
             (prompt "\nConvert area in Square Feet to Acres")
             (setq rlnum (getreal "\nEnter area in square feet: "))
             (setq acarea (rtos (cvunit rlnum "sq ft" "acre") 2))
             (prompt (strcat acarea " acres"))
             (princ)
)