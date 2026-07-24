;;;WINTAG-insert window designation mark on window indicated.
;;;       Scott E. Burke  8-18-97

(defun c:wintag	(/ ent entlist ang P1 len P2 curosmode)

  (defun *error* (msg)
    (setvar "OSMODE" curosmode)
    (foreach n '
		(ent entlist ang P1 len P2 curosmode)
      (set n nil)
    )
    (princ msg)
    (olderr)
    (princ)
  )

  (setq curosmode (getvar "OSMODE"))
  (setvar "OSMODE" 0)
  (setvar "cmdecho" 0)
  (getscale)
  (setq	ent	(car (entsel "\nIndicate window to be tagged:"))
	entlist	(entget ent)
	ang	(cdr (assoc '50 entlist))
	P1	(cdr (assoc '10 entlist))
	len	(* getscl 0.25)
	P2	(polar P1 ang len)
  )
  (command "insert" "wintag" P2 getscl "" "")
  (setvar "OSMODE" curosmode)
  (princ)
)