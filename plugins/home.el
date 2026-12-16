;; Minimal zero-dependency startup home screen backed by built-in project.el

(require 'project)

(defun my/startup-home ()
  "Create and return the read-only `*Home*' startup buffer."
  (interactive)
  (let ((buf (get-buffer-create "*Home*"))
        (roots (project-known-project-roots)))
    (with-current-buffer buf
      (let ((inhibit-read-only t))
        (erase-buffer)
        (insert (propertize "Emacs Home\n" 'face '(:height 1.4 :weight bold)))
        (insert (propertize (make-string 40 ?─) 'face 'shadow) "\n\n")

        ;; Known projects
        (insert (propertize "Projects\n" 'face '(:weight bold)))
        (if roots
            (dolist (root roots)
              (let ((dir root))
                (insert "  • ")
                (insert-text-button
                 (abbreviate-file-name dir)
                 'action (lambda (_btn) (project-switch-project dir))
                 'follow-link t
                 'help-echo (format "Open project %s" dir))
                (insert "\n")))
          (insert (propertize "  No known projects yet. Use C-x p p or C-x C-f to open one.\n"
                              'face 'shadow)))

        (insert "\n")
        ;; Quick reference for project.el
        (insert (propertize "project.el Quick Reference\n" 'face '(:weight bold)))
        (insert "  C-x p p   Switch project\n")
        (insert "  C-x p f   Find file in project\n")
        (insert "  C-x p g   Search (grep) in project\n")
        (insert "  C-x p c   Compile project\n"))
      (goto-char (point-min))
      (view-mode 1))
    (when (called-interactively-p 'interactive)
      (switch-to-buffer buf))
    buf))

(setq inhibit-startup-screen t)
(setq initial-buffer-choice #'my/startup-home)
