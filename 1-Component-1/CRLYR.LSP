;CRLYR-Creates new layer

(defun crlyr ()
             (if (tblsearch "layer" lyrname) 
                 nil
                 (entmake (list '(0 . "LAYER") '(100 . "AcDbSymbolTableRecord") 
                                '(100 . "AcDbLayerTableRecord") (cons 2 lyrname)
                                (cons 70 lyrst) (cons 62 lyrclr) (cons 6 lyrlt)
                          )
                 )
             )
             (princ)
)
