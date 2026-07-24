;This lisp routine turns on Tji layout layers.
(defun C:TJ()
(c:wd)
(Command "-layer" "on" "*tjiparallam,*tjijoist,*TJITEXT,*tjirim,*tjitimberstrand,*tjihanger,*tji,*tjichart,*chart,*text" "")
(command "regen")
)
