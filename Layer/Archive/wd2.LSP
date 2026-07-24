;;;WD-update to wd command provided by AmeriCAD
;;;   Scott E. Burke  01-21-02

(defun c:wd ()
  (wd)
  (laystate '("*WSLAB") "7" "")
  (laystate '("*W1VENT") "off" "")
  (laystate '("*BORD-*") "on" "")
  (princ)
)