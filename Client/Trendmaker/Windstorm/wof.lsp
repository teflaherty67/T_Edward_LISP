;;;WOF-layer state routine: WINDSTORM LAYER OFF
;;;Scott E. Burke

(defun c:wof ()
  (setvar "CMDECHO" 0)
  (setvar "EXPERT" 1)
  (princ "\nWindstorm Layer Off")
  (command ".LAYER"
            "OFF" "WINDSTORM,*|WINDSTORM"
	   ""
  )
  (setvar "EXPERT" 0)
  (princ)
)
