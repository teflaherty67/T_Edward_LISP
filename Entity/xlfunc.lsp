;XLFUNC-Guidline functions using construction lines.  
;           Sets layer to cyan.          Scott E. Burke  10-10-97

;XL-shortkey for construction line command.
(defun c:xl ()
    	      (setvar "cmdecho" 0)
            (cyanlyr)
            (command "xline")
            (princ)
)

;XH-horizontal construction lines.
(defun c:xh ()
    	      (setvar "cmdecho" 0)
            (cyanlyr)
            (command "xline" "h")
            (princ)
)

;XV-vertical construction lines.
(defun c:xv ()
    	      (setvar "cmdecho" 0)
            (cyanlyr)
            (command "xline" "v")
            (princ)
)

;XA-angle construction lines.
(defun c:xa ()
    	      (setvar "cmdecho" 0)
            (cyanlyr)
            (command "xline" "a")
            (princ)
)

;XB-bisect w/ construction lines.
(defun c:xb ()
    	      (setvar "cmdecho" 0)
            (cyanlyr)
            (command "xline" "b")
            (princ)
)

;XO-offset w/ construction lines.
(defun c:xo ()
    	      (setvar "cmdecho" 0)
            (cyanlyr)
            (command "xline" "o")
            (princ)
)