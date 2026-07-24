;;;WINX-Deletes window box.  Scott E. Burke 8-14-97

(defun c:winx (/ ss1 ss2 ss3 ss4 ssx)

  (defun *error* (msg)
    (foreach n '
		(ss1 ss2 ss3 ss4 ssx)
      (set n nil)
    )
    (princ msg)
    (olderr)
    (princ)
  )

  (setvar "cmdecho" 0)
  (setq ssx (ssget))
  (command "explode" ssx)
  (setq	ss1 (ssget "X" '((0 . "ATTDEF") (8 . "0")))
	ss2 (ssget "X" '((0 . "LINE") (8 . "0")))
	ss3 (ssget "X" '((0 . "POLYLINE") (8 . "0")))
	ss4 (ssget "X" '((0 . "POINT") (8 . "CXSYP__AGL____")))
  )
  (command "erase" ss1 ss2 ss3 ss4 "")
  (princ)
)