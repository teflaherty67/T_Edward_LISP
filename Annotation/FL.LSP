;;;FL-frame limit note for all framing plans.   Scott E. Burke 11-9-00

(defun c:fl (/ curlyr p1 p2 p3 p4 p5 p6	kstr str arlen arwid ang stang
	     curosmode)
  (setvar "CMDECHO" 0)
  (setq curosmode (getvar "OSMODE"))
  (setvar "OSMODE" 0)
  (getscale)
  (angcalc)
  (setq	curlyr (getvar "CLAYER")
	p1     (getpoint "\nIndicate point:  ")
	p2     ""
	kstr1  (if kstr1
		 kstr1
		 "Ceiling Joist"
	       )
	kstr2  (if kstr2
		 kstr2
		 "Floor Joist"
	       )
	kstr3  (if kstr3
		 kstr3
		 "Roof Rafter"
	       )
	kstr   (strcat "\n<" kstr1 ">/" kstr2 "/" kstr3 ":  ")
	str1   (if str1
		 str1
		 "CLG JSTS"
	       )
	str2   (if str2
		 str2
		 "6"
	       )
	str3   (if str3
		 str3
		 ""
	       )
	str4   (if str4
		 str4
		 "24"
	       )
  )
  (while (= (listp p2) nil)
    (initget 1 "Type Size Grade sPacing")
    (setq p2 (getpoint p1
		       "\nType/Size/Grade/sPacing/<Indicate point>:  "
	     )
    )
    (cond ((= p2 "Type")
	   (initget "Ceiling Floor Roof")
	   (setq pick (getkword kstr))
	   (cond ((= pick "Ceiling")
		  (setq	kstr1 "Ceiling Joist"
			kstr2 "Floor Joist"
			kstr3 "Roof Rafter"
			str1  "CLG JSTS"
			str2  "6"
			str3  ""
			str4  "24"
		  )
		 )
		 ((= pick "Floor")
		  (setq	kstr1 "Floor Joist"
			kstr2 "Ceiling Joist"
			kstr3 "Roof Rafter"
			str1  "FLR JSTS"
			str2  "12"
			str3  ""
			str4  "16"
		  )
		 )
		 ((= pick "Roof")
		  (setq	kstr1 "Roof Rafter"
			kstr2 "Ceiling Joist"
			kstr3 "Floor Joist"
			str1  "ROOF RFTRS"
			str2  "8"
			str3  ""
			str4  "24"
		  )
		 )
	   )
	  )
	  ((= p2 "Size") (setq str2 (getstring "\nSize:  ")))
	  ((= p2 "Grade") (setq str3 (getstring "\nGrade:  ")))
	  ((= p2 "sPacing") (setq str4 (getstring "\nSpacing:  ")))
	  (T nil)
    )
  )
  (setq	arlen (* getscl (/ 1.0 8.0))
	arwid (* getscl (/ 1.0 24.0))
	ang   (angle p1 p2)
	stang (if (or (<= ang a90) (> ang a270))
		ang
		(+ ang a180)
	      )
	stang (cvunit stang "radians" "degree")
	len   (distance p1 p2)
	p3    (polar p1 ang arlen)
	p4    (polar p2 (- ang a180) arlen)
	p5    (polar p1 ang (/ len 2.0))
	p6    (if (or (<= ang a90) (> ang a270))
		(polar p5 (+ ang a90) 6.0)
		(polar p5 (- ang a90) 6.0)
	      )
	str   (strcat (if (wcmatch str3 "#")
			"#"
			""
		      )
		      (if str3
			str3
			""
		      )
		      (if (wcmatch str3 "#")
			"-"
			""
		      )
		      "2X"
		      str2
		      " "
		      str1
		      " @ "
		      str4
		      "\""
		      " O.C."
	      )
  )
  (notelyr)
  (command "PLINE" p1 "W" "0" arwid p3 "W" "0" "0" p4 "W" arwid	"0" p2
	   "")
  (command "TEXT" "J" "M" p6 "6" stang str)
  (command "LAYER" "S" curlyr "")
  (unangcalc)
  (setvar "OSMODE" curosmode)
  (princ)
)