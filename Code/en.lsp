;EN-defines entity and gets data.       Scott E. Burke 1-4-01

(defun c:en () (setq ent (car (entsel)) entl (entget ent)))