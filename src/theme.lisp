(defpackage #:almighty-bolt-studio/theme
  (:use #:cl)
  (:local-nicknames (#:bolt #:almighty-bolt))
  (:export #:+studio-theme+
           #:tool-color
           #:+popover-shadow+))

(in-package #:almighty-bolt-studio/theme)

;;; The studio is drawn in the :almighty theme of almighty-bolt-almighty, in a light window and in a
;;; dark one: it is what an app in that theme looks like. What the studio designs is drawn in the window's own theme,
;;; or in the one picked for it.

(defparameter +studio-theme+ :almighty
  "The theme the studio is drawn in.")

(defparameter +tool-colors+
  '(:line "#c8c8c2" :line-strong "#82827e" :grid "#c8c8c2" :raised "#ffffff"
    :ok "#1f9d57" :warn "#b87400" :danger "#c8323a")
  "The colors of the studio's own chrome that a theme has no setting for: lines between parts and a
stronger one, the canvas's grid, what is raised off a panel, and what is well, a warning and what is
wrong. The grays are between the theme's, and the last three can be made out on its page.")

(defun tool-color (name)
  "The studio's color NAME (:line, :line-strong, :grid, :raised, :ok, :warn or :danger), as
\"#rrggbb\"."
  (or (getf +tool-colors+ name)
      (error "The studio has no color ~s; it has ~{~s~^, ~}." name
             (loop :for (key) :on +tool-colors+ :by #'cddr :collect key))))

(defparameter +popover-shadow+ '(:y 8 :blur 24 :color "#00000073")
  "The shadow of what floats over the studio (the prototype's elevation/popover), as :shadow takes
it.")
