;;;MWL-utility to make wildcard layer lists (from layer state to layer state)
;;;Scott E. Burke 2-12-02

(defun c:mwl (/ lyr onlyrlst offlyrlst mklist)

  (defun mklist	(list1 list2 / plen len	wcstr wcstr wclist nwclist
		 nwcliststr)
    (foreach n list1
      (foreach p list2
	(setq plen (if len
		     len
		   )
	      len  (vl-string-mismatch n p)
	      len  (if (> len plen)
		     len
		     plen
		   )
	)
      )
      (setq wcstr  (if (> (strlen n) 4)
		     (strcat (substr n 1 (+ len 1)) "*")
		     n
		   )
	    wcstr  (strcat wcstr ",*|" wcstr)
	    wclist (if wclist
		     (cons wcstr wclist)
		     (list wcstr)
		   )
	    len	   nil
      )
    )
    (while wclist
      (setq nwclist (if	nwclist
		      (cons (nth 0 wclist) nwclist)
		      (list (nth 0 wclist))
		    )
	    wclist  (vl-remove (nth 0 wclist) wclist)
      )
    )
    (setq nwclist (acad_strlsort nwclist))
    (foreach n nwclist
      (setq nwcliststr
	     (if nwcliststr
	       (strcat nwcliststr "," n)
	       n
	     )
      )
    )
    (princ
      (strcat
	"\n"
	(cond
	  ((= list1 onlyrlst) "Layers ON")
	  ((= list1 offlyrlst) "Layers OFF")
	  ((= list1 clrlyrlst) (strcat "Layer color " (itoa clr)))
	  ((= list1 ltlyrlst) (strcat "Layer linetype " lt))
	)
      )
    )
    (princ "\n")
    (princ nwclist)
    (princ "\n ")
    (princ (strcat "\n\"" nwcliststr "\""))
    (princ "\n ")
  )

  (initget 1 "Visibility Color Linetype")
  (setq
    pick (getkword
	   "\nLayer lists to generate:Visibility/Color/Linetype   "
	 )
  )
  (cond
    ((= pick "Visibility")
     (while (setq lyr (tblnext "LAYER"
			       (if lyr
				 nil
				 T
			       )
		      )
	    )
       (if (> (cdr (assoc 62 lyr)) 0)
	 (setq onlyrlst	(if onlyrlst
			  (cons (cdr (assoc 2 lyr)) onlyrlst)
			  (list (cdr (assoc 2 lyr)))
			)
	 )
	 (setq offlyrlst (if offlyrlst
			   (cons (cdr (assoc 2 lyr)) offlyrlst)
			   (list (cdr (assoc 2 lyr)))
			 )
	 )
       )
     )
     (mklist onlyrlst offlyrlst)
     (mklist offlyrlst onlyrlst)
    )
    ((= pick "Color")
     (foreach n	'(1 3 7 86 135 253)
       (while (setq lyr	(tblnext "LAYER"
				 (if lyr
				   nil
				   T
				 )
			)
	      )
	 (if (= (cdr (assoc 62 lyr)) n)
	   (setq clrlyrlst (if clrlyrlst
			     (cons (cdr (assoc 2 lyr)) clrlyrlst)
			     (list (cdr (assoc 2 lyr)))
			   )
	   )
	   (setq nillyrlst (if nillyrlst
			     (cons (cdr (assoc 2 lyr)) nillyrlst)
			     (list (cdr (assoc 2 lyr)))
			   )
	   )
	 )
       )
       (setq clr n)
       (if (and clrlyrlst nillyrlst)
	 (mklist clrlyrlst nillyrlst)
       )
       (setq lyr nil
	     clrlyrlst nil
	     nillyrlst nil
       )
     )
    )
    ((= pick "Linetype")
     (foreach n	'("CONTINUOUS" "DASHED" "HIDDEN" "CENTER" "PHANTOM")
       (while (setq lyr	(tblnext "LAYER"
				 (if lyr
				   nil
				   T
				 )
			)
	      )
	 (if (= (cdr (assoc 6 lyr)) n)
	   (setq ltlyrlst (if ltlyrlst
			    (cons (cdr (assoc 2 lyr)) ltlyrlst)
			    (list (cdr (assoc 2 lyr)))
			  )
	   )
	   (setq nillyrlst (if nillyrlst
			     (cons (cdr (assoc 2 lyr)) nillyrlst)
			     (list (cdr (assoc 2 lyr)))
			   )
	   )
	 )
       )
       (setq lt n)
       (if (and ltlyrlst nillyrlst)
	 (mklist ltlyrlst nillyrlst)
       )
       (setq lyr nil
	     ltlyrlst nil
	     nillyrlst nil
       )
     )
    )
  )
  (princ)
)
