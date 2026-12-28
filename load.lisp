;;;; Load the studio, from any directory: (load "path/to/almighty-bolt-studio/load.lisp") at the REPL,
;;;; and then (almighty-bolt-studio:open-studio). `make deps` puts the library in vendored/ first.

(require :asdf)
(asdf:initialize-source-registry
 `(:source-registry
   (:tree ,(uiop:pathname-directory-pathname *load-truename*))
   :ignore-inherited-configuration))
(asdf:load-system "almighty-bolt-studio")
