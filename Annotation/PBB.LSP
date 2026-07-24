;;;PBB-plan detail mark visible on both WD and FD  Scott E. Burke  8-16-00

(defun c:pbb (/ ppick)
  (setvar "cmdecho" 0)
  (setq ppick T)
  (c:pb)
  (setq ppick nil)
  (princ)
)