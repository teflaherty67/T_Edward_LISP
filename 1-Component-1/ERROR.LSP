;*ERROR*-default error handler  Scott E. Burke 2-8-01

(defun *error* (msg)
       (princ msg)
       (princ)
) 
 
(defun olderr ()
       (defun *error* (msg)
              (princ msg)
              (princ)
       )
)



;CODE TEMPLATE

;|(defun *error* (msg)
    (setvar "ORTHOMODE" curortho)
    (foreach n '
      (curortho lyrname)
      (set n nil)
    )
    (princ msg)
    (olderr)
    (princ)
)|;       