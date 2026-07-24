;STR-head clearance calculator for stairs

(defun C:STR ()
   (setq x1 (getdist "\nFloor height: "))
   (setq x2 (getdist "\nCeiling height: "))
   (setq x3 (getint "\nNumber of Risers: "))
   (setq x4 (getint "\nFrom riser: "))
   (cvunit (- x2 (* x4 (/ x1 x3))) "in" "ft")
)