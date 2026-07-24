;MLL-creates list of layers; makes counterpart
;    list for XREF layers
;Scott E. Burke  7-16-01

(defun c:mll (/ lyr lyrlist len index listmem lyrstr 
                opick fnc lstmk complst bndlay
             )

 (defun *error* (msg)
    (foreach n '
      (lyr lyrlist len index listmem lyrstr opick fnc lstmk complst)
      (set n nil)
    )
    (princ msg)
    (olderr)
    (princ)
 )

  (setq
    opick
      (progn
        (initget "On oFf Color comPare")
        (getkword "\nList by: On/<oFf>/Color/comPare  ")
      )
    bndlay
      (progn
        (initget "Yes No")
        (getkword "\nBound layers: <Yes>/No   ")
      )  
  )
  (if 
    (or (null bndlay) (= bndlay "Yes"))
    (setq bndlay T)
    (setq bndlay nil)
  )
  (cond
    ((= opick "On") (setq fnc > opick 0 lstmk T))
    ((or (= opick "oFf") (null opick)) (setq fnc < opick 0 lstmk T))
    ((= opick "Color") 
     (setq fnc = opick (getstring "Color:  ") lstmk T)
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
    ((= opick "comPare") nil)
  )
  (if 
    lstmk
    (progn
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
          (if
            lyrlst1
            (setq lyrlst2 lyrlist)
            (setq lyrlst1 lyrlist)
          )
          (while
            (< index len)
            (setq listmem (nth index lyrlist))
            (if
              lyrstr 
              (setq lyrstr 
                (strcat 
                  lyrstr 
                  "," listmem "," "*|" listmem
                  (if bndlay (strcat "," "*$#$" listmem) "")
                )
              )
              (setq lyrstr 
                (strcat 
                  listmem "," "*|" listmem
                  (if bndlay (strcat "," "*$#$" listmem) "")
                )
              )
            )
            (setq index (+ index 1))
          )
          (textscr)
          (princ lyrstr)
        )
        (princ "\nNo layers found")
      )
    )
    (if
      (and lyrlst1 lyrlst2)
      (progn
        (foreach n lyrlst1
          (if 
            (null (member n lyrlst2))
            (if 
              complst
              (setq complst (cons n complst))
              (setq complst (list n))
            )
          )
        )
        (if 
          (null complst)
          (princ "\nAll layers are common")
          (progn
            (foreach n (reverse complst)
              (if
                lyrstr 
                (setq lyrstr 
                  (strcat 
                    lyrstr 
                    "," n "," "*|" n
                    (if bndlay (strcat "," "*$#$" n) "")
                  )
                )
                (setq lyrstr 
                  (strcat 
                    n "," "*|" n
                    (if bndlay (strcat "," "*$#$" n) "")
                  )
                )
              )
            )
            (setq lyrlst1 nil lyrlst2 nil)
            (textscr)
            (princ lyrstr)
          ) 
        )
      )
      (princ "\nOne or both layer lists have not been defined")
    )    
  )
  (princ)
)