;MLL-creates list of layers; makes counterpart
;    list for XREF layers
;Scott E. Burke  7-16-01

(defun c:mll (/ lyr lyrlist len index listmem lyrstr opick fnc)

 (defun *error* (msg)
    (foreach n '
      (lyr lyrlist len index listmem lyrstr opick fnc)
      (set n nil)
    )
    (princ msg)
    (olderr)
    (princ)
 )
  (setq
    opick
      (progn
        (initget "On oFf Color")
        (getkword "\nList by: On/<oFf>/Color  ")
      )
  )
  (cond
    ((= opick "On") (setq fnc > opick 0))
    ((or (= opick "oFf") (null opick)) (setq fnc < opick 0))
    ((= opick "Color") 
     (setq fnc = opick (getstring "Color:  "))
     (cond 
       ((wcmatch (strcase opick) "R*") (setq opick 1))
       ((wcmatch (strcase opick) "Y*") (setq opick 2))
       ((wcmatch (strcase opick) "G*") (setq opick 3))
       ((wcmatch (strcase opick) "C*") (setq opick 4))
       ((wcmatch (strcase opick) "B*") (setq opick 5))
       ((wcmatch (strcase opick) "M*") (setq opick 6))
       ((wcmatch (strcase opick) "W*") (setq opick 7))
       (T (setq opick (atoi opick)))
     )
    )
  )
  (setq lyr (tblnext "LAYER" T))
  (while
    lyr
      (if
        (fnc (cdr (assoc 62 lyr)) opick)
        (if
          lyrlist
          (setq lyrlist (cons (cdr (assoc 2 lyr)) lyrlist))
          (setq lyrlist (list (cdr (assoc 2 lyr))))
        )
      )
      (setq lyr (tblnext "LAYER"))
  )
  (if 
    lyrlist
      (progn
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
      )
      (alert "No layers found")
  )
  (princ)
)
      
