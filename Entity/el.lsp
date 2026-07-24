;;;EL-erases last entity added to database
;;;   Scott E. Burke  1-14-02

(defun c:el ()
  (setvar "cmdecho" 0)
  (command ".erase" (entlast) "")
  (princ)
)