;LOD-layers on display, lists layers currently on display
;Scott E. Burke  7-13-01

(defun c:lod (/ lyr lyrlist)

 (defun *error* (msg)
    (foreach n '
      (lyr lyrlist)
      (set n nil)
    )
    (princ msg)
    (olderr)
    (princ)
 )

  (setq lyr (tblnext "LAYER" T))
  (while
    lyr
      (if
        (> (cdr (assoc 62 lyr)) 0)
        (if
          lyrlist
          (setq lyrlist (cons (cdr (assoc 2 lyr)) lyrlist))
          (setq lyrlist (list (cdr (assoc 2 lyr))))
        )
      )
      (setq lyr (tblnext "LAYER"))
  )
  (textscr)
  (foreach n (acad_strlsort lyrlist) (princ (strcat "\n" n)))
  (princ
    (strcat "\n" (itoa (length lyrlist)) " layers displayed")
  )
  (princ)
)
      