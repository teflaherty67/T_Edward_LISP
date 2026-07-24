(setq ent (tblobjname "BLOCK" "test"))
(while (setq ent (entnext ent))
  (setq entl (entget ent))
  (if (and (assoc 2 entl) (wcmatch (cdr (assoc 2 entl)) "*|AREA_TABLE"))
    (setq blk-lst (cons ent blk-lst))
  ) ;_ end of if
) ;_ end of while
    