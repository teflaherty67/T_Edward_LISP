;ENN-defines next entity and gets data. Scott E. Burke 1-4-01

(defun c:enn () 
             (setq ent (entnext ent)) 
             (if ent (entget ent) 
                     (progn (setq ent (entnext))
                            (prompt "\nFirst entity\n")
                            (entget ent)
                     )
             )
)