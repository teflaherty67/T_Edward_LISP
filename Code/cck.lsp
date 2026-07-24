;CCK-code check for variables  Scott E. Burke  5-8-00

(defun c:cck (/ symname result)
             (setq symname (getstring "\nSymbol: ")
                   result  (atoms-family 1 (list symname))
             )
             (princ result)
             (c:cck)
)