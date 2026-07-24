;C:AAA-plan area layer module                              Scott E. Burke 8-25-00

(defun c:aaa () (load "c:/ac2002/lisp/module/plan area") (aaa) (princ))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;C:PLPL-plot plan production module                        Scott E. Burke 4-4-00

(defun c:plpl () (load "c:/ac2002/lisp/module/plot plan") (princ))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;C:TSOS-conversion of layers for plats provided            Scott E. Burke 4-4-00

(defun c:tsos () (load "c:/ac2002/lisp/conversion/tsos") (tsos) (princ))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;C:BWIN-construction of openings at projected angles       Scott E. Burke 1-30-01
;       in elevation

(defun c:bwin () (load "c:/ac2002/lisp/construction/bwin") (bwin) (princ))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;C:SW-shearwall indication and annotation                  Scott E. Burke 1-30-01

(defun c:sw () (load "c:/ac2002/lisp/construction/sw") (sw) (princ))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;C:DTL-detail routines-load only                           Scott E. Burke 1-30-01

(defun c:dtl () (load "c:/ac2002/lisp/detail/1Detail") (princ))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;