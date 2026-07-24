;FD.lsp-sets layers for plumbing foundation drawing
;Scott E. Burke 8-26-99

(defun c:fd ()
            (setvar "cmdecho" 0)
            (fdtnlayer)
            (prompt "Foundation Drawing")
            (upd1) (upd2)
            (princ)
)