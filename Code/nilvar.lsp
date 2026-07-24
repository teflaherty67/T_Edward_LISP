;NILVAR-sets variables supplied by varlst to nil  
;Scott E. Burke  5-1-01

(defun nilvar ()
  (foreach n varlst (set n nil))
)