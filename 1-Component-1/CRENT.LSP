;CRENT-Creates entity

(defun crent ()
       (foreach n elist (entmake n))
       (setq elist nil)
       (princ)
)



(defun entlist ()
       (setq elist (if elist (append elist (list edata)) 
                             (list edata)
                   )
             edata nil
       )
)                       