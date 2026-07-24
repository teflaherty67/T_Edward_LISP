;FBLK.lsp-wblock entities for plumbing foundation drawing.
;Scott E. Burke 8-27-99 

(defun c:fblk (/ ss1 n1 p1 name filename)
              (setvar "cmdecho" 0)
              (command "undo" "m")
              (fdtnlayer)
	        (command "layer" "on" "y0*" 
                               "off" "r0tgsh_a______"
                               ""
              )
              (prompt "Select entities for foundation plan.")
              (setq ss1 (ssget))
              (setq n1 
                   (getstring "\nBlockname (ie XXX(base), XXXA(elevation A),etc.):")
              )
              (setq name (strcat "f" n1))
              (setq p1 (getpoint "Indicate insertion point:"))
         (defun f1 ()
                   (command "wblock" name "" p1 ss1 "")
         )
         (defun f2 ()
                   (command "wblock" name "y" "" p1 ss1 "")
         )
              (setq filename (findfile (strcat name ".dwg")))
              (if (= filename nil) (f1) (f2))
              (command "undo" "b")
              (prompt (strcat "\nThe file " name " has been created in the current directory.
                               \nXref this file into the foundation sheet for this plan."
                      )
              )
              (princ)
)