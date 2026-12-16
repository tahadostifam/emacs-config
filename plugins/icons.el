;; Material Icon Theme (VS Code SVG icons for Dired, Ibuffer, Speedbar, and Treemacs)
(use-package material-icons
  :ensure nil
  :hook ((dired-mode . material-icons-dired-icons-mode)
         (ibuffer-mode . material-icons-ibuffer-icons-mode))
  :init
  (setq material-icons-size 18)
  (with-eval-after-load 'speedbar
    (material-icons-speedbar-icons-mode 1)))

;; Nerd Icons fallback for UI elements that use icon fonts
(use-package nerd-icons
  :ensure t
  :config
  (setq nerd-icons-font-family "Symbols Nerd Font Mono")
  (setq nerd-icons-scale-factor 1.05))
