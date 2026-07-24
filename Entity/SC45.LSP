;SC45-scales group of entities for 45 degree projection.
;Scott E. Burke  11-17-99

(defun c:sc45 (/ ss bpt 45scl)
              (setvar "cmdecho" 0)
              (prompt "\nSelect entities for scaling: ")
              (setq ss    (ssget)
                    bpt   (getpoint "\nBase point: ")
                    45scl (/ 1 (sqrt 2))
              )
              (if (tblsearch "block" "tmpblk")
                 (command "block" "tmpblk" "y" bpt ss "")
                 (command "block" "tmpblk" bpt ss "")
              )
              (command "insert" "tmpblk" bpt 45scl "1" "0")
              (command "explode" bpt)
              (princ)
)