(use-package projectile
  :ensure t
  :init
  (projectile-mode 1)
  :bind-keymap
  ("C-c p" . projectile-command-map)
  :config
  (setq projectile-enable-caching t))

(defun my/treemacs-setup-material-theme ()
  "Create and load a VS Code Material Icon theme for Treemacs."
  (when (and (require 'material-icons-core nil t)
             (boundp 'material-icons-directory)
             (file-directory-p material-icons-directory))
    (let ((grouped (make-hash-table :test 'equal)))
      ;; Group file extensions/names by SVG icon filename
      (dolist (pair material-icons-mappings)
        (let ((ext (car pair))
              (svg (cdr pair)))
          (push ext (gethash svg grouped))))
      (eval
       `(treemacs-create-theme "Material"
          :icon-directory ,material-icons-directory
          :extends "Default"
          :config
          (progn
            (treemacs-create-icon :file "folder.svg"      :extensions (root-closed) :fallback "")
            (treemacs-create-icon :file "folder-open.svg" :extensions (root-open)   :fallback "")
            (treemacs-create-icon :file "folder.svg"      :extensions (dir-closed)  :fallback (propertize "+ " 'face 'treemacs-term-node-face))
            (treemacs-create-icon :file "folder-open.svg" :extensions (dir-open)    :fallback (propertize "- " 'face 'treemacs-term-node-face))
            (treemacs-create-icon :file "file.svg"        :extensions (fallback)    :fallback " ")
            ,@(let (forms)
                (maphash
                 (lambda (svg exts)
                   (when (file-exists-p (expand-file-name svg material-icons-directory))
                     (push `(treemacs-create-icon :file ,svg :extensions ,exts :fallback " ")
                           forms)))
                 grouped)
                forms))))
      (treemacs-load-theme "Material"))))

(use-package treemacs
  :ensure t
  :defer t
  :bind
  ("C-c t" . treemacs)
  :config
  (setq treemacs-width 32)
  (setq treemacs-indentation 2)
  (setq treemacs-space-between-root-nodes t)
  (setq treemacs-show-icons t)

  (treemacs-follow-mode t)
  (treemacs-filewatch-mode t)
  (treemacs-fringe-indicator-mode 'always)
  (treemacs-project-follow-mode t)

  (when (executable-find "git")
    (treemacs-git-mode 'deferred))

  (my/treemacs-setup-material-theme)
  (treemacs-resize-icons 16)
  (treemacs--select-icon-set))

;; Keep sidebar clean: no line numbers, no modeline, no header-line
(add-hook 'treemacs-mode-hook
          (lambda ()
            (display-line-numbers-mode -1)
            (setq-local mode-line-format nil)
            (setq-local header-line-format nil)
            (setq-local tab-line-format nil)))

;; Open Treemacs on startup (and on first GUI client frame) without stealing focus
(unless (daemonp)
  (add-hook 'emacs-startup-hook
            (lambda ()
              (when (display-graphic-p)
                (save-selected-window (treemacs))))))

(add-hook 'server-after-make-frame-hook
          (lambda ()
            (when (and (display-graphic-p)
                       (fboundp 'treemacs-current-visibility)
                       (eq (treemacs-current-visibility) 'none))
              (save-selected-window (treemacs)))))

(use-package treemacs-projectile
  :ensure t
  :after (treemacs projectile))

(use-package treemacs-magit
  :ensure t
  :after (treemacs magit))
