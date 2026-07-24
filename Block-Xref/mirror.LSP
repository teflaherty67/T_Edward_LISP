(setq ent    (nentselp (getpoint "\nSelect object"))
      mirrpt (cdr (assoc 10 (entget (car (nth 3 ent)))))
      m00    (car (caaddr ent))
      m01    (cadr (caaddr ent))
      m02    (caddr (caaddr ent))
      m03    (cadddr (caaddr ent))
      m10    (car (car (cdaddr ent)))
      m11    (cadr (car (cdaddr ent)))
      m12    (caddr (car (cdaddr ent)))
      m13    (cadddr (car (cdaddr ent)))
      ent    (car (nth 3 ent))
      entl   (entget ent)
)

(defun ptrans ()
  (setq
    pt
     (list (+ (* m00 (car pt))
	      (* m01 (cadr pt))
	      (* m02 (caddr pt))
	      m03
	   )
	   (+ (* m10 (car pt))
	      (* m11 (cadr pt))
	      (* m12 (caddr pt))
	      m13
	   )
	   '0.0
     )
  )
)

(setq entl (entget (setq ent (cdr (assoc -2 (tblsearch "block" (cdr (assoc 2 entl))))))))

(entget (setq ent (entnext ent)))

(setq entl (entget (car (entsel))))

(defun c:mat ()
  (princ "\n")
  (princ (car (caddr (setq lst (nentselp (getpoint))))))
  (princ "\n")
  (princ (cadr (caddr lst)))
  (princ)
)