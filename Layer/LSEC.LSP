;LSEC-modifies layer assignments prior to section creation.
;Scott E. Burke  11-17-99

(defun c:lsec (/ secfun index secent seclst clay)
              (setvar "cmdecho" 0)
         (defun secfun ()
                       (setq index (- index 1)
                             secent (ssname ss index)
                             seclst (entget secent)
                       )
                       (if (= (cdr (assoc 0 seclst)) "insert") 
                           nil
                           (cond ((wcmatch (cdr (assoc 8 seclst)) "R*")
                                  (progn 
                                         (setq seclst (subst (cons 8 "w0__e__a______")
                                                             (assoc 8 seclst)
                                                             seclst
                                                      )
                                         )
                                         (entmod seclst)
                                   )
                                 )
                                 ((wcmatch (cdr (assoc 8 seclst)) "W*")
                                  (progn 
                                         (setq seclst (subst (cons 8 "g0__e__a______")
                                                             (assoc 8 seclst)
                                                             seclst
                                                      )
                                         )
                                         (entmod seclst)
                                   )
                                 )
                                 ((wcmatch (cdr (assoc 8 seclst)) "G*")
                                  (progn 
                                         (setq seclst (subst (cons 8 "g0hap__afl____")
                                                             (assoc 8 seclst)
                                                             seclst
                                                      )
                                         )
                                         (entmod seclst)
                                   )
                                 )
                            )
                        )
          )
              (setq clay (getvar "clayer"))
              (command "layer" "m" "w0__e__a______"
                               "c" "white" ""
                               "m" "g0__e__a______"
                               "c" "green" ""
                               "m" "g0hap__afl____"
                               "c" "86" ""
                               "s" clay "" 
              )
              (prompt "\nSelect entities to be included in section drawing: ")
              (setq ss (ssget))
              (setq index (sslength ss))
              (repeat index (secfun))
              (princ)
)