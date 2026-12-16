(global-set-key (kbd "C-x h") #'mark-whole-buffer)

;; Compilation UX
(setq compilation-scroll-output t)
(setq compilation-ask-about-save nil)

;; Persistent per-directory / per-project compile command memory
(defvar my/compile-commands-file
  (expand-file-name "var/compile-commands.eld" user-emacs-directory)
  "File storing persistent per-directory compile commands.")

(defvar my/compile-commands-alist nil
  "Alist mapping normalized project/directory paths to compile commands.")

(defun my/load-compile-commands ()
  "Load `my/compile-commands-alist' from `my/compile-commands-file'."
  (when (file-exists-p my/compile-commands-file)
    (with-temp-buffer
      (insert-file-contents my/compile-commands-file)
      (goto-char (point-min))
      (setq my/compile-commands-alist
            (ignore-errors (read (current-buffer)))))))

(defun my/save-compile-commands ()
  "Persist `my/compile-commands-alist' to `my/compile-commands-file'."
  (make-directory (file-name-directory my/compile-commands-file) t)
  (with-temp-file my/compile-commands-file
    (let ((print-length nil)
          (print-level nil))
      (prin1 my/compile-commands-alist (current-buffer))
      (insert "\n"))))

(defun my/compile-project-root ()
  "Return the normalized project root or `default-directory'."
  (let ((root (or (and (fboundp 'projectile-project-root)
                       (ignore-errors (projectile-project-root)))
                  (when-let* ((proj (project-current nil)))
                    (project-root proj))
                  default-directory)))
    (directory-file-name (file-truename (expand-file-name root)))))

(defun my/get-compile-command (root)
  "Return the saved compile command for ROOT, or nil."
  (unless my/compile-commands-alist
    (my/load-compile-commands))
  (cdr (assoc root my/compile-commands-alist)))

(defun my/store-compile-command (root cmd)
  "Save CMD as the compile command for ROOT and persist to disk."
  (unless my/compile-commands-alist
    (my/load-compile-commands))
  (if-let* ((entry (assoc root my/compile-commands-alist)))
      (setcdr entry cmd)
    (push (cons root cmd) my/compile-commands-alist))
  (my/save-compile-commands))

(defun my/build-and-run (&optional prompt)
  "Compile the current project using its remembered command.
With prefix argument PROMPT (or if no command is saved yet), prompt for
the command, remember it for this project/directory, and run it."
  (interactive "P")
  (let* ((root (my/compile-project-root))
         (saved (my/get-compile-command root))
         (cmd (if (or prompt (null saved) (string-empty-p saved))
                  (let ((input (read-shell-command
                                (format "Compile (%s): " (file-name-nondirectory root))
                                (or saved "make && ./main")
                                'compile-history)))
                    (my/store-compile-command root input)
                    input)
                saved))
         (default-directory (file-name-as-directory root)))
    (setq-local compile-command cmd)
    (compile cmd)))

(defun my/set-compile-command ()
  "Prompt for and remember a new compile command for this project, then run it."
  (interactive)
  (my/build-and-run t))

(my/load-compile-commands)

(global-set-key (kbd "<f5>") #'my/build-and-run)
(global-set-key (kbd "<f6>") #'my/set-compile-command)
(global-set-key (kbd "C-c c") #'my/set-compile-command)

(defun my/copy-file-path ()
  "Copy the current buffer's file path to the clipboard and show it."
  (interactive)
  (let ((path (or (buffer-file-name) default-directory)))
    (kill-new path)
    (message "Copied: %s" path)))

(global-set-key (kbd "C-c y") #'my/copy-file-path)
