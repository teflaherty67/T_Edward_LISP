;;;WON-layer state routine: WINDSTORM LAYER ON
;;;Scott E. Burke

(defun c:won ()
  (setvar "CMDECHO" 0)
  (setvar "EXPERT" 1)
  (princ "\nWindstorm Layer On")
  (command ".LAYER"
            "ON" "WINDSTORM,*|WINDSTORM"
	   ""
  )
  (setvar "EXPERT" 0)
  (princ)
)
