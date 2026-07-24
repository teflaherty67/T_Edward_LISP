;EEN-defines subentity and gets data.       Scott E. Burke 9-6-01

(defun c:een () (setq ent (car (nentsel))) (entget ent))