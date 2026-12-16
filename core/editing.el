;; Indentation
(setq-default indent-tabs-mode nil)
(setq-default tab-width 4)
(setq tab-width 4)
(setq standard-indent 4)
(setq tab-always-indent 'complete)

;; Modern editing defaults
(delete-selection-mode 1)
(electric-pair-mode 1)
(save-place-mode 1)
(global-auto-revert-mode 1)
(setq global-auto-revert-non-file-buffers t)

;; Multiple cursors
(use-package multiple-cursors
  :ensure t
  :bind (("C->" . mc/mark-next-like-this)
         ("C-M-." . mc/mark-next-like-this)
         ("C-<" . mc/mark-previous-like-this)
         ("C-c C-<" . mc/mark-all-like-this)))

;; Clean up trailing whitespace on save (only if file was initially clean)
(use-package whitespace-cleanup-mode
  :ensure t
  :config
  (setq whitespace-cleanup-mode-only-if-initially-clean t)
  (global-whitespace-cleanup-mode 1))
