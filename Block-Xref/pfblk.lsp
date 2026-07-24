;PFBLK-wblock entities for plumbing foundation drawing. 
;Scott E. Burke 2-28-99

(defun c:pfblk (/ ss1 n1 p1 name filename)
               (setvar "cmdecho" 0)
               (command "undo" "m")
               (command "layer" "s" "r0__p__awabr__"
		                "off" "*" "y"
			          "on" "g$*,w$*,g2*,???????aap*,???????pf*,c0*,
                                  ,r0__p__awa____,r0__p__awabr__,
                                  ,wslab,w1vent,w1opt"
		                "off" "???????e*" "" 
               )
               (prompt "Define entities for foundation plan.")
               (setq ss1 (ssget))
               (setq n1 
                    (getstring "\nBlockname (ie XXX(base), XXXA(elevation A),etc.):")
               )
               (setq name (strcat "pf" n1))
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
                                \nInsert this file into the foundation sheet for this plan."
                       )
               )
               (princ)
)