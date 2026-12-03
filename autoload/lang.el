;;; autoload/lang.el -*- lexical-binding: t; -*-

;;;###autoload
(defun +clojure-thread-oneline ()
  "Collapse the current form onto one line with `lispy-oneline', if available."
  (when (functionp #'lispy-oneline)
    (lispy-oneline)))

;;;###autoload
(defun +clojurescript-run-cljsbuild ()
  "Start `lein cljsbuild auto' in the root of the current repository."
  (interactive)
  (let ((default-directory (expand-file-name (vc-root-dir))))
    (make-comint "cljsbuild" "lein" nil "cljsbuild" "auto")
    (message "Started 'lein cljsbuild auto' in %s" default-directory)))
