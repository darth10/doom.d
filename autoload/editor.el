;;; autoload/editor.el -*- lexical-binding: t; -*-

;;;###autoload
(defvar +editor-buffer-repeat-map
  (let ((map (make-sparse-keymap)))
    (define-key map (kbd "[")  #'previous-buffer)
    (define-key map (kbd "]") #'next-buffer)
    (define-key map (kbd "<left>")  #'previous-buffer)
    (define-key map (kbd "<right>") #'next-buffer)
    map))

;;;###autoload
(defvar +editor-move-text-repeat-map
  (let ((map (make-sparse-keymap)))
    (define-key map (kbd "<up>")   #'+editor/move-text-up)
    (define-key map (kbd "k")      #'+editor/move-text-up)
    (define-key map (kbd "<down>") #'+editor/move-text-down)
    (define-key map (kbd "j")      #'+editor/move-text-down)
    map))

(defun +editor--move-text (arg)
  "Move the active region, or else the current line, by ARG lines."
   (cond
    ((and mark-active transient-mark-mode)
     (if (> (point) (mark))
            (exchange-point-and-mark))
     (let ((column (current-column))
              (text (delete-and-extract-region (point) (mark))))
       (forward-line arg)
       (move-to-column column t)
       (set-mark (point))
       (insert text)
       (exchange-point-and-mark)
       (setq deactivate-mark nil)))
    (t
     (beginning-of-line)
     (when (or (> arg 0) (not (bobp)))
       (forward-line)
       (when (or (< arg 0) (not (eobp)))
            (transpose-lines arg))
       (forward-line -1)))))

;;;###autoload
(defun +editor/move-text-down (arg)
  "Move the active region, or else the current line, ARG lines down."
  (interactive "*p")
  (+editor--move-text arg))

;;;###autoload
(defun +editor/move-text-up (arg)
  "Move the active region, or else the current line, ARG lines up."
  (interactive "*p")
  (+editor--move-text (- arg)))

;;;###autoload
(defun +editor/delete-single-window (&optional window)
  "Close window WINDOW and kill it's buffer.
WINDOW defaults to current window."
  (interactive)
  (save-current-buffer
    (setq window (or window (selected-window)))
    (select-window window)
    (kill-buffer)
    (if (one-window-p t)
        (delete-frame)
      (delete-window (selected-window)))))

;;;###autoload
(defvar +eglot--pending-servers nil
  "Eglot servers that have started but not finished initializing.")

;;;###autoload
(defun +eglot--pending-server (project)
  "Return a still-initializing server for PROJECT that can manage this buffer."
  (setq +eglot--pending-servers
        (seq-filter #'jsonrpc-running-p +eglot--pending-servers))
  (seq-find (lambda (server)
              (and (equal (eglot--project server) project)
                   (eglot--languageId server)))
            +eglot--pending-servers))
