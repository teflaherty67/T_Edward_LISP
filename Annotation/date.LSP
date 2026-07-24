(setq txtstr (itoa (fix (getvar "CDATE")))
      txtstr (strcat (substr txtstr 5 2)
		     "-"
		     (substr txtstr 7 2)
		     "-"
		     (substr txtstr 1 4)
	     )
)