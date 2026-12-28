;;;; Compile the studio from nothing and say what the compiler complained about. From the
;;;; repository root: make compile-clean
;;;; The library and the rest of vendored/ are loaded as they are; only the studio's own files are
;;;; compiled again. A warning of any kind, or an error, is printed, and the exit code is 1.

(require :asdf)
(asdf:initialize-source-registry
 (list :source-registry (list :tree (uiop:getcwd)) :ignore-inherited-configuration))

(let ((*standard-output* (make-broadcast-stream))
      (*error-output* (make-broadcast-stream)))
  (dolist (name '("almighty-bolt/emacs" "almighty-bolt/test-support" "almighty-bolt-almighty"
                  "almighty-bolt-gui-designer" "almighty-bolt-theme-designer" "almighty-bolt-examples/sign-in" "lisp-unit2"))
    (asdf:load-system name)))

(defvar *complaints* '())

;;; A macro that a file defines at compile time and again when the compiled file is loaded is
;;; reported as a redefinition; that is how ASDF builds a system and not a fault of the code.
(handler-bind ((warning (lambda (condition)
                          (unless (typep condition 'sb-kernel:redefinition-warning)
                            (push (format nil "~a: ~a" (type-of condition)
                                          (remove #\Newline (princ-to-string condition)))
                                  *complaints*)))))
  (let ((*compile-verbose* nil) (*compile-print* nil) (*load-verbose* nil)
        (*standard-output* (make-broadcast-stream)))
    (asdf:load-system "almighty-bolt-studio/tests"
                      :force '("almighty-bolt-studio" "almighty-bolt-studio/tests"))))

(cond ((null *complaints*)
       (format t "~&No warnings.~%"))
      (t
       (format t "~&~d warning~:p:~%" (length *complaints*))
       (dolist (complaint (reverse *complaints*))
         (format t "  ~a~%" (subseq complaint 0 (min 200 (length complaint)))))
       (uiop:quit 1)))
