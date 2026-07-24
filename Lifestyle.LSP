(load "c:/ac2002/lisp/1custom")
(load "c:/ac2002/lisp/2client")
(load "c:/ac2002/lisp/1-component-1/1component")
(load "c:/ac2002/lisp/annotation/1annotation")
(load "c:/ac2002/lisp/block-xref/1block-xref")
(load "c:/ac2002/lisp/calculator/1calculator")
(load "c:/ac2002/lisp/code/1code")
(load "c:/ac2002/lisp/entity/1entity")
(load "c:/ac2002/lisp/layer/1layer")
(load "c:/ac2002/lisp/presentation/1presentation")
(load "c:/ac2002/lisp/utility/1utility")
(load "c:/ac2002/lisp/construction/1construction")
(load "c:/ac2002/lisp/module/1module")

(if (or
      (setq ss (ssget "X" '((0 . "INSERT") (2 . "AREATABLE,PLANBRO"))))
    ) ;_ end of or
  (progn (c:aacal) (setq ss nil))
) ;_ end of if

(princ)