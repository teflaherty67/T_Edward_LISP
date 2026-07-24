;EM-gets X,Y transformation data       Scott E. Burke 9-14-01

(defun c:em ()
  (c:ptt)
  (list 
    (nth 0 (nth 2 (nentselp pt)))
    (nth 1 (nth 2 (nentselp pt)))
  )
)