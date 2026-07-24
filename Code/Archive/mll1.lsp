;MLL-creates list of displayed layers; makes counterpart
;    list for XREF layers
;Scott E. Burke  7-16-01

(defun c:mll (/ lyr lyrlist len index listmem lyrstr)

 (defun *error* (msg)
    (foreach n '
      (lyr lyrlist len index listmem lyrstr)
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
        (< (cdr (assoc 62 lyr)) 0)
        (if
          lyrlist
          (setq lyrlist (cons (cdr (assoc 2 lyr)) lyrlist))
          (setq lyrlist (list (cdr (assoc 2 lyr))))
        )
      )
      (setq lyr (tblnext "LAYER"))
  )
  (setq 
    lyrlist (acad_strlsort lyrlist)
    len     (length lyrlist)
    index   0
  )
  (while
    (< index len)
    (setq listmem (nth index lyrlist))
    (if
      lyrstr 
        (setq lyrstr (strcat lyrstr "," listmem "," "*|" listmem))
        (setq lyrstr (strcat listmem "," "*|" listmem))
    )
    (setq index (+ index 1))
  )
  (textscr)
  (princ lyrstr)
  (princ)
)
      
