;DOCBLK-routines to update specific blocks in documents
;Scott E. Burke  4-4-01

(defun c:fpu () (blkupd "Y_F*" "base floor") (princ)) ;base floor