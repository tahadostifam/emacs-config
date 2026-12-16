;; Minimal chrome
(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)

;; Quality-of-life UI defaults
(setq ring-bell-function #'ignore)
(setq use-short-answers t)
(setq frame-title-format '("%b - Emacs"))

;; Line numbers & matching delimiters
(global-display-line-numbers-mode 1)
(show-paren-mode 1)

;; Smooth scrolling (Emacs 29+)
(when (fboundp 'pixel-scroll-precision-mode)
  (pixel-scroll-precision-mode 1))

;; Persist minibuffer, search, replace, and compile histories
(savehist-mode 1)
(setq history-length 200)
(setq savehist-additional-variables
      '(compile-history search-ring regexp-search-ring query-replace-history))

;; Recent files
(recentf-mode 1)
(setq recentf-max-saved-items 100)

;; Tab completion
(setq tab-always-indent 'complete)
(global-set-key (kbd "TAB") #'indent-for-tab-command)

;; Window navigation
(use-package windmove
  :ensure nil
  :bind*
  (("M-<left>" . windmove-left)
   ("M-<right>" . windmove-right)
   ("M-<up>" . windmove-up)
   ("M-<down>" . windmove-down)))

(winner-mode 1)

(global-set-key (kbd "C-c +") #'text-scale-increase)
(global-set-key (kbd "C-c -") #'text-scale-decrease)

(use-package ansi-color
  :hook (compilation-filter . ansi-color-compilation-filter))

(setq split-height-threshold nil)
(setq split-width-threshold nil)
