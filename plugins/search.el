;; Flexible, case-insensitive completion for Vertico and Consult
(setq completion-styles '(basic partial-completion flex))
(setq completion-category-overrides '((file (styles basic partial-completion))))
(setq completion-ignore-case t)
(setq read-buffer-completion-ignore-case t)
(setq read-file-name-completion-ignore-case t)

(use-package vertico
  :ensure t
  :init
  (vertico-mode 1)
  :custom
  (vertico-cycle t)
  (vertico-count 15))

;; Modern VS Code-style in-buffer search (smart-case: lowercase = any case, uppercase = exact)
(use-package ctrlf
  :ensure t
  :init
  (ctrlf-mode 1)
  :config
  (define-key ctrlf-minibuffer-mode-map (kbd "M-c") #'ctrlf-toggle-case-fold-search)
  (define-key ctrlf-minibuffer-mode-map (kbd "M-s c") #'ctrlf-toggle-case-fold-search)
  (define-key ctrlf-minibuffer-mode-map (kbd "M-r") #'ctrlf-change-search-style))

(use-package consult
  :ensure t
  :bind
  (("C-S-f" . consult-grep)          ;; Global search in project
   ("C-c s" . consult-grep)          ;; Global search in project (terminal-safe)
   ("M-s f" . consult-find)          ;; Find files in project
   ("C-c f" . consult-find)          ;; Find files in project (terminal-safe)
   ("C-x b" . consult-buffer)        ;; Switch buffer / recent file
   ("M-s l" . consult-line-multi)    ;; Search across all open buffers
   ("M-s o" . occur)                 ;; List all matches (press 'e' in *Occur* to edit)
   ("M-s k" . consult-keep-lines)
   ("M-s u" . consult-focus-lines))
  :config
  (setq consult-preview-key 'any)
  (setq consult-project-function
        (lambda (_)
          (or (and (fboundp 'projectile-project-root)
                   (ignore-errors (projectile-project-root)))
              (when-let* ((proj (project-current nil)))
                (project-root proj))))))

;; Search & Replace ergonomics
(setq-default case-fold-search t)
(setq case-replace t)
(setq query-replace-highlight t)

(global-set-key (kbd "C-c r") #'query-replace)
(global-set-key (kbd "C-c R") #'query-replace-regexp)
(global-set-key (kbd "C-c P") #'project-query-replace-regexp)
