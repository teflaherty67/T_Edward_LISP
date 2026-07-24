;BLKUPD-updates blocks per name supplied with bnam
;Scott E. Burke  4-3-01

(defun blkupd (bnam bdesc / ss index enam nam cnam msg erlst)
  (setvar "CMDECHO" 0)
  (if 
    (null (setq ss (ssget "X" (list '(0 . "INSERT") (cons 2 bnam)))))
    (princ 
      (strcat "\nNo " bdesc " blocks found in drawing!")
    )
    (progn 
      (setq index (sslength ss))
      (while
        (> index 0)
        (setq 
          index (- index 1)
          enam  (ssname ss index)
          nam   (entget enam)
          nam   (cdr (assoc 2 nam))
          cnam  (strcat nam ".dwg")
          nam   (strcat nam "=")
        )
        (if 
          (null (findfile cnam))
          (progn
            (setq msg (strcat "\nThe file \"" cnam "\" was not found!")) 
            (if 
              erlst 
              (setq erlst (cons msg erlst))
              (setq erlst (list msg))
            ) 
          )
          (progn
            (command "INSERT" nam (command))
            (entupd enam)
          )
        )
      )
    )
  )
  (if erlst (foreach n (reverse erlst) (princ n)))
  (princ)
)