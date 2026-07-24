;;;HDOC-update document for 11x17 format  Scott E. Burke 2-22-03

(defun c:hdoc (/	index	 ent	  entl	   rot	    rpt
	       pt	ent-blk	 att-upwin	   att-dnwin
	       att-desc	att-hdrht	  upwin	   dnwin    desc
	       hdrht	pt1	 pt2	  pt3	   pt4	    scl
	       ent-pt
	      )
  
  (defun *error* (msg)
    (foreach n '
		(index	  ent	   entl	    rot	     rpt      pt
		 ent-blk  att-upwin	    att-dnwin	      att-desc
		 att-hdrht	   upwin    dnwin    desc     hdrht
		 pt1	  pt2	   pt3	    pt4	     scl      ent-pt
		)
      (set n nil)
    ) ;_ end of foreach
    (princ msg)
    (olderr)
    (princ)
  ) ;_ end of defun

;;;Windows
  (defun att_mod (att pt)
    (setq att (subst '(40 . 6) (assoc 40 att) att))
    (entmod (subst (cons 11 pt) (assoc 11 att) att))
  ) ;_ end of defun

  (princ "\nSelected windows to update:    ")
  (setq ss (ssget '((0 . "INSERT") (2 . "PW*"))))
  (if ss
    (progn (setq index (sslength ss))
	   (while (> index 0)
	     (setq index     (- index 1)
		   ent	     (ssname ss index)
		   entl	     (entget ent)
		   rot	     (cdr (assoc 50 entl))
		   rpt	     (if (and (> rot 0) (<= rot pi))
			       T
			     ) ;_ end of if
		   pt	     (cdr (assoc 10 entl))
		   ent-blk   ent
		   att-upwin (entget (setq ent (entnext ent)))
		   att-dnwin (entget (setq ent (entnext ent)))
		   att-desc  (entget (setq ent (entnext ent)))
		   att-hdrht (entget (setq ent (entnext ent)))
		   upwin     (if (/= (cdr (assoc 1 att-upwin)) "")
			       T
			     ) ;_ end of if
		   dnwin     (if (/= (cdr (assoc 1 att-dnwin)) "")
			       T
			     ) ;_ end of if
		   desc	     (if (/= (cdr (assoc 1 att-desc)) "")
			       T
			     ) ;_ end of if
		   hdrht     (if (/= (cdr (assoc 1 att-hdrht)) "")
			       T
			     ) ;_ end of if
		   pt1	     (polar pt rot 12)
		   pt2	     (polar pt rot 19)
		   pt3	     (polar pt rot 26)
		   pt4	     (polar pt rot 33)
	     ) ;_ end of setq
	     (cond ((and upwin (not dnwin) (not desc) (not hdrht))
		    (att_mod att-upwin pt1)
		   )
		   ((and (not upwin) dnwin (not desc) (not hdrht))
		    (att_mod att-dnwin pt1)
		   )
		   ((and upwin dnwin (not desc) (not hdrht))
		    (att_mod att-upwin
			     (if rpt
			       pt2
			       pt1
			     ) ;_ end of if
		    ) ;_ end of att_mod
		    (att_mod att-dnwin
			     (if rpt
			       pt1
			       pt2
			     ) ;_ end of if
		    ) ;_ end of att_mod
		   )
		   ((and upwin dnwin desc (not hdrht))
		    (att_mod att-upwin
			     (if rpt
			       pt3
			       pt1
			     ) ;_ end of if
		    ) ;_ end of att_mod
		    (att_mod att-dnwin
			     (if rpt
			       pt2
			       pt2
			     ) ;_ end of if
		    ) ;_ end of att_mod
		    (att_mod att-desc
			     (if rpt
			       pt1
			       pt3
			     ) ;_ end of if
		    ) ;_ end of att_mod
		   )
		   ((and upwin dnwin desc hdrht)
		    (att_mod att-upwin
			     (if rpt
			       pt4
			       pt1
			     ) ;_ end of if
		    ) ;_ end of att_mod
		    (att_mod att-dnwin
			     (if rpt
			       pt3
			       pt2
			     ) ;_ end of if
		    ) ;_ end of att_mod
		    (att_mod att-desc
			     (if rpt
			       pt2
			       pt3
			     ) ;_ end of if
		    ) ;_ end of att_mod
		    (att_mod att-hdrht
			     (if rpt
			       pt1
			       pt4
			     ) ;_ end of if
		    ) ;_ end of att_mod
		   )
		   ((and upwin (not dnwin) desc hdrht)
		    (att_mod att-upwin
			     (if rpt
			       pt3
			       pt1
			     ) ;_ end of if
		    ) ;_ end of att_mod
		    (att_mod att-desc
			     (if rpt
			       pt2
			       pt2
			     ) ;_ end of if
		    ) ;_ end of att_mod
		    (att_mod att-hdrht
			     (if rpt
			       pt1
			       pt3
			     ) ;_ end of if
		    ) ;_ end of att_mod
		   )
		   ((and (not upwin) dnwin desc hdrht)
		    (att_mod att-dnwin
			     (if rpt
			       pt3
			       pt1
			     ) ;_ end of if
		    ) ;_ end of att_mod
		    (att_mod att-desc
			     (if rpt
			       pt2
			       pt2
			     ) ;_ end of if
		    ) ;_ end of att_mod
		    (att_mod att-hdrht
			     (if rpt
			       pt1
			       pt3
			     ) ;_ end of if
		    ) ;_ end of att_mod
		   )
		   ((and upwin (not dnwin) (not desc) hdrht)
		    (att_mod att-upwin
			     (if rpt
			       pt2
			       pt1
			     ) ;_ end of if
		    ) ;_ end of att_mod
		    (att_mod att-hdrht
			     (if rpt
			       pt1
			       pt2
			     ) ;_ end of if
		    ) ;_ end of att_mod
		   )
		   ((and (not upwin) dnwin (not desc) hdrht)
		    (att_mod att-dnwin
			     (if rpt
			       pt2
			       pt1
			     ) ;_ end of if
		    ) ;_ end of att_mod
		    (att_mod att-hdrht
			     (if rpt
			       pt1
			       pt2
			     ) ;_ end of if
		    ) ;_ end of att_mod
		   )
		   ((and upwin dnwin desc (not hdrht))
		    (att_mod att-upwin
			     (if rpt
			       pt3
			       pt1
			     ) ;_ end of if
		    ) ;_ end of att_mod
		    (att_mod att-dnwin
			     (if rpt
			       pt2
			       pt2
			     ) ;_ end of if
		    ) ;_ end of att_mod
		    (att_mod att-desc
			     (if rpt
			       pt1
			       pt3
			     ) ;_ end of if
		    ) ;_ end of att_mod
		   )
		   ((and upwin dnwin (not desc) hdrht)
		    (att_mod att-upwin
			     (if rpt
			       pt3
			       pt1
			     ) ;_ end of if
		    ) ;_ end of att_mod
		    (att_mod att-dnwin
			     (if rpt
			       pt2
			       pt2
			     ) ;_ end of if
		    ) ;_ end of att_mod
		    (att_mod att-hdrht
			     (if rpt
			       pt1
			       pt3
			     ) ;_ end of if
		    ) ;_ end of att_mod
		   )
	     ) ;_ end of cond
	     (entupd ent-blk)
	   ) ;_ end of while
    ) ;_ end of progn
  ) ;_ end of if

;;;Doors
  (setq	ss  (ssget "X" '((0 . "INSERT") (2 . "DRBBL")))
	scl (/ 4.0 3.0)
  ) ;_ end of setq
  (if ss
    (progn (setq index (sslength ss))
	   (while (> index 0)
	     (setq index  (- index 1)
		   ent	  (ssname ss index)
		   ent-pt (cdr (assoc 10 (setq entl (entget ent))))
	     ) ;_ end of setq
	     (if (= (abs (cdr (assoc 41 entl))) 1)
	       (command "SCALE" ent "" ent-pt scl)
	     ) ;_ end of if
	   ) ;_ end of while
    ) ;_ end of progn
  ) ;_ end of if

  (princ)
) ;_ end of defun