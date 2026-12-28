;;;; Open the studio in a window, and end the process when it is closed: make run

(load (merge-pathnames "../load.lisp" *load-truename*))

(uiop:symbol-call :almighty-bolt :run-app
                  (uiop:find-symbol* :make-studio :almighty-bolt-studio)
                  :title "almighty-bolt studio"
                  :width (first (symbol-value (uiop:find-symbol* :+window-size+ :almighty-bolt-studio)))
                  :height (second (symbol-value (uiop:find-symbol* :+window-size+ :almighty-bolt-studio))))
