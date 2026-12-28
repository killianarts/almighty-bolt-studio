(defsystem "almighty-bolt-studio"
  :version "0.5.0"
  :description "The almighty-bolt studio: the GUI designer, the theme designer, the inspector and the Emacs bridge in one window"
  :author "Micah Killian"
  :maintainer "Micah Killian <micah@almightylisp.com>"
  :license "MIT"
  :pathname "src"
  :serial t
  :depends-on ("almighty-bolt" "almighty-bolt-almighty" "sb-introspect")
  :components ((:module "gui-designer"
                :serial t
                :components ((:file "view")
                             (:file "designer")))
               (:file "theme-designer")
               (:file "emacs")
               (:file "inspector")
               (:file "inspector-pane")
               (:file "theme")
               (:file "chrome")
               (:file "repl")
               (:file "title-bar")
               (:file "code-edit")
               (:file "wire")
               (:file "debug")
               (:file "studio"))
  :in-order-to ((test-op (test-op "almighty-bolt-studio/tests"))))

(defsystem "almighty-bolt-studio/tests"
  :description "The studio worked as a person would, in a context with no window"
  :depends-on ("almighty-bolt-studio" "almighty-bolt/test-support" "lisp-unit2"
               "almighty-bolt-examples/sign-in")
  :pathname "t"
  :serial t
  :components ((:file "gui-designer")
               (:file "theme-designer")
               (:file "emacs")
               (:file "inspector")
               (:file "studio"))
  :perform (test-op (o s)
                    (let* ((results
                             (loop :for package :in '(:almighty-bolt-studio/t/gui-designer
                                                      :almighty-bolt-studio/t/theme-designer
                                                      :almighty-bolt-studio/t/emacs
                                                      :almighty-bolt-studio/t/inspector
                                                      :almighty-bolt-studio/t/studio)
                                   :collect (uiop:symbol-call :lisp-unit2 :run-tests
                                                              :package package)))
                           (bad (loop :for db :in results
                                      :append (uiop:symbol-call :lisp-unit2 :failed db)
                                      :append (uiop:symbol-call :lisp-unit2 :errors db))))
                      (dolist (db results)
                        (uiop:symbol-call :lisp-unit2 :print-summary db))
                      (when bad
                        (error "~d studio tests failed." (length bad))))))
