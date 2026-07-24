;;;DRTAG-routine for placement of door targets.  Scott E. Burke

(defun c:drtag (/ p curosmode)

  (defun *error* (msg)
    (setvar "OSMODE" curosmode)
    (foreach n '
		(p curosmode)
      (set n nil)
    )
    (princ msg)
    (olderr)
    (princ)
  )

  (setvar "cmdecho" 0)
  (setq curosmode (getvar "OSMODE"))
  (setvar "OSMODE" 0)
  (getscale)
  (setq p (getpoint "\nIndicate point:"))
  (command "insert" "drtag" p getscl "" "")
  (setvar "OSMODE" curosmode)
  (princ)
)