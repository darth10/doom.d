;;; lint.el --- Syntax and lint checks for CI -*- lexical-binding: t; -*-

;; Usage: emacs -Q --batch -l .github/lint.el FILE...

(require 'checkdoc)

(defvar lint-failures 0)

(defconst lint-checkdoc-ignored
  (rx (or "first line should be of the form"
          "section marked"
          "footer should be"))
  "Checkdoc messages about package layout, which don't apply to a config.")

(defun lint-report (level file line text)
  (message "::%s file=%s,line=%d::%s" level file line
           (replace-regexp-in-string "\n" " " text)))

(defun lint-fail (file line text)
  (setq lint-failures (1+ lint-failures))
  (lint-report "error" file line text))

(defun lint-syntax (file)
  (condition-case err
      (progn
        (goto-char (point-min))
        ;; `read' signals `end-of-file' for both a clean end of buffer and an
        ;; unterminated form, so stop before reading once only comments remain.
        (while (progn (forward-comment (point-max)) (not (eobp)))
          (read (current-buffer)))
        (check-parens))
    (error
     (lint-fail file (line-number-at-pos) (error-message-string err)))))

(defun lint-lexical-binding (file)
  (goto-char (point-min))
  (unless (or (equal (file-name-nondirectory file) "packages.el")
              (re-search-forward "lexical-binding: *t" (line-end-position) t))
    (lint-fail file 1 "Missing `lexical-binding: t' cookie on the first line")))

(defun lint-checkdoc (file)
  (let* (found
         (checkdoc-autofix-flag nil)
         (checkdoc-generate-compile-warnings-flag nil)
         (checkdoc-create-error-function
          (lambda (text start _end &optional _unfixable)
            (push (cons (line-number-at-pos (or start 1)) text) found)
            nil)))
    (condition-case err
        (checkdoc-current-buffer t)
      (error (push (cons 1 (error-message-string err)) found)))
    (pcase-dolist (`(,line . ,text) (nreverse found))
      (unless (string-match-p lint-checkdoc-ignored text)
        (lint-report "warning" file line text)))))

(dolist (file command-line-args-left)
  (with-temp-buffer
    (insert-file-contents file t)
    (emacs-lisp-mode)
    (let ((before lint-failures))
      (lint-syntax file)
      (lint-lexical-binding file)
      (when (= before lint-failures)
        (lint-checkdoc file)))
    (set-buffer-modified-p nil)))
(setq command-line-args-left nil)

(when (> lint-failures 0)
  (message "%d check(s) failed" lint-failures)
  (kill-emacs 1))

;;; lint.el ends here
