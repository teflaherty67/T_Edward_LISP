;;;MAKLAYCMD-makes layerstate commands by display analysis, file written
;;;Scott E. Burke 2-12-02

(defun c:maklaycmd (/	     lyr      onlyrlst offlyrlst
		    mklist   f	      cmdnm    cmdpmpt	lst
		    loadline existline	       pick	clr
		    lt
		   )

  (defun mklist	(list1	  list2	   /	    plen     len      wcstr
		 wcstr	  wclist   nwclist  nwcliststr	      strindex
		 str	  strlst
		)
    (if	(and list1 list2)
      (progn (foreach n	list1
	       (foreach	p list2
		 (setq plen (if	len
			      len
			    )
		       len  (vl-string-mismatch n p 0 0 T)
		       len  (if	(> len plen)
			      len
			      plen
			    )
		 )
	       )
	       (setq wcstr  (if	(> (strlen n) 4)
			      (strcat (substr n 1 (+ len 1)) "*")
			      n
			    )
		     wcstr  (strcat wcstr ",*|" wcstr)
		     wclist (if	wclist
			      (cons wcstr wclist)
			      (list wcstr)
			    )
		     len    nil
	       )
	     )
	     (while wclist
	       (setq nwclist (if nwclist
			       (cons (nth 0 wclist) nwclist)
			       (list (nth 0 wclist))
			     )
		     wclist  (vl-remove (nth 0 wclist) wclist)
	       )
	     )
	     (setq nwclist (acad_strlsort nwclist))
      )
      (setq nwclist '("*"))
    )
    (foreach n nwclist
      (setq nwcliststr
	     (if nwcliststr
	       (strcat nwcliststr "," n)
	       n
	     )
      )
    )
    (if	(> (strlen nwcliststr) 75)
      (progn
	(while (> (strlen nwcliststr) 75)
	  (setq str (substr nwcliststr 1 (setq strindex 75)))
	  (while
	    (or	(/= (substr str strindex 1) ",")
		(= (substr nwcliststr (+ strindex 2) 1) "|")
	    )
	     (setq
	       str (substr str 1 (setq strindex (- strindex 1)))
	     )
	  )
	  (setq str (substr str 1 (- strindex 1)))
	  (if strlst
	    (setq strlst (cons str strlst))
	    (setq strlst (list str))
	  )
	  (setq nwcliststr (substr nwcliststr (+ strindex 1)))
	)
	(setq strlst (acad_strlsort (cons nwcliststr strlst)))
      )
      (setq strlst (list nwcliststr))
    )
    (foreach n strlst
      (write-line
	(strcat
	  (cond
	    ((= list1 onlyrlst) "            \"ON\" ")
	    ((= list1 offlyrlst) "            \"OFF\" ")
	    ((= list1 clrlyrlst)
	     (strcat "            \"C\" " "\"" (itoa clr) "\" ")
	    )
	    ((= list1 ltlyrlst)
	     (strcat "            \"L\" " "\"" lt "\" ")
	    )
	  )
	  "\""
	  n
	  "\""
	)
	f
      )
    )
    (setq strlst nil)
  )

  (setq pick "No")
  (while (= pick "No")
    (if	(or (car (setq lst
			(atoms-family
			  0
			  (list
			    (setq
			      cmdnm
			       (progn (initget 1)
				      (getstring "\nLayer command to create:  ")
			       )
			    )
			    (strcat "c:" cmdnm)
			  )
			)
		 )
	    )
	    (cadr lst)
	)
      (setq pick
		 (progn
		   (initget "Yes No")
		   (getkword
		     (strcat "\n***Command/Symbol name already in use!!***"
			     "\nAre you sure you want to redefine it? Yes/<No>   "
		     )
		   )
		 )
	    pick (if (null pick)
		   "No"
		   pick
		 )
      )
      (setq pick "Yes")
    )
  )
  (setq
    cmdpmpt (progn (initget 1) (getstring T "\nPrompt:   "))
    f	    (open (strcat "C:/AC2002/LISP/LAYER/" cmdnm ".lsp") "w")
  )
  (write-line
    (strcat ";;;"
	    (strcase cmdnm)
	    "-layer state routine: "
	    cmdpmpt
	    " Drawing\n;;;Scott E. Burke\n\n(defun c:"
	    cmdnm
	    " ()\n  (setvar \"CMDECHO\" 0)"
	    "\n  (setvar \"EXPERT\" 1)"
	    "\n  (princ \""
	    (strcat "\\n" cmdpmpt " Drawing")
	    "\")"
	    "\n  (command \".LAYER\""
    )
    f
  )
  (while (setq lyr (tblnext "LAYER"
			    (if	lyr
			      nil
			      T
			    )
		   )
	 )
    (if	(> (cdr (assoc 62 lyr)) 0)
      (setq onlyrlst (if onlyrlst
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
  (cond	((and onlyrlst offlyrlst)
	 (mklist onlyrlst offlyrlst)
	 (mklist offlyrlst onlyrlst)
	)
	(onlyrlst (mklist onlyrlst '()))
	(offlyrlst (mklist offlyrlst '()))
  )
  (foreach n '(1 3 7 25 86 135 191 201 253)
    (while (setq lyr (tblnext "LAYER"
			      (if lyr
				nil
				T
			      )
		     )
	   )
      (if (= (cdr (assoc 62 lyr)) n)
	(setq clrlyrlst	(if clrlyrlst
			  (cons (cdr (assoc 2 lyr)) clrlyrlst)
			  (list (cdr (assoc 2 lyr)))
			)
	)
	(setq nillyrlst	(if nillyrlst
			  (cons (cdr (assoc 2 lyr)) nillyrlst)
			  (list (cdr (assoc 2 lyr)))
			)
	)
      )
    )
    (setq clr n)
    (if	(and clrlyrlst nillyrlst)
      (mklist clrlyrlst nillyrlst)
    )
    (setq lyr nil
	  clrlyrlst nil
	  nillyrlst nil
    )
  )
  (foreach n '("CONTINUOUS" "DASHED" "HIDDEN" "CENTER" "PHANTOM")
    (while (setq lyr (tblnext "LAYER"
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
	(setq nillyrlst	(if nillyrlst
			  (cons (cdr (assoc 2 lyr)) nillyrlst)
			  (list (cdr (assoc 2 lyr)))
			)
	)
      )
    )
    (setq lt n)
    (if	(and ltlyrlst nillyrlst)
      (mklist ltlyrlst nillyrlst)
    )
    (setq lyr nil
	  ltlyrlst nil
	  nillyrlst nil
    )
  )
  (write-line
    "            \"\"\n  )\n  (setvar \"EXPERT\" 0)\n  (princ)\n)"
    f
  )
  (close f)
  (load (strcat "C:/AC2002/LISP/LAYER/" cmdnm))
  (setq f (open "C:/AC2002/LISP/LAYER/1LAYER.LSP" "r"))
  (while (setq loadline (read-line f))
    (if	(wcmatch loadline
		 (strcat "(load \"c:/ac2002/lisp/layer/" cmdnm "\")")
	)
      (setq existline T)
    )
  )
  (if (null existline)
    (progn
      (setq
	pick
	 (progn	(initget "Yes No")
		(getkword "\nMake command permanent? Yes/<No>:   ")
	 )
      )
      (if (or (null pick) (= pick "No"))
	(setq pick "No")
	(progn (while (null (wcmatch (getstring "\nPassword:   ")
				     (strcat (chr 108)
					     (chr 117)
					     (chr 115)
					     (chr 97)
					     (chr 100)
				     )
			    )
		      )
		 (princ "\n**Incorrect password**")
	       )
	       (setq f (open "C:/AC2002/LISP/LAYER/1LAYER.LSP" "a"))
	       (write-line
		 (strcat "(load \"c:/ac2002/lisp/layer/" cmdnm "\")")
		 f
	       )
	       (close f)
	)
      )
    )
  )
  (close f)
  (princ)
)
