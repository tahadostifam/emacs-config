(require 'package)

(setq native-comp-async-report-warnings-errors nil)
(setq package-install-upgrade-built-in t)
(setq package-check-signature nil)

(setq inhibit-startup-echo-area-message t)
(setq inhibit-startup-message t)

(setq package-archives
      '(("melpa" . "https://melpa.org/packages/")
        ("gnu" . "https://elpa.gnu.org/packages/")
        ("nongnu" . "https://elpa.nongnu.org/nongnu/")
        ("gnu-devel" . "https://elpa.gnu.org/devel/")))

(package-initialize)

(unless (package-installed-p 'use-package)
  (package-install 'use-package))

(require 'use-package)
(setq use-package-always-ensure t)

;; Core
(load-file "~/.emacs.d/core/keybindings.el")
(load-file "~/.emacs.d/core/editing.el")t
(load-file "~/.emacs.d/core/clipboard.el")
(load-file "~/.emacs.d/core/ui.el")

;; Plugins
(load-file "~/.emacs.d/plugins/lsp.el")
(load-file "~/.emacs.d/plugins/git.el")
(load-file "~/.emacs.d/plugins/todos.el")
(load-file "~/.emacs.d/plugins/sideline.el")
(load-file "~/.emacs.d/plugins/search.el")
(load-file "~/.emacs.d/plugins/sidebar.el")
(load-file "~/.emacs.d/plugins/fold.el")
(load-file "~/.emacs.d/plugins/icons.el")
;; (load-file "~/.emacs.d/plugins/modeline.el")
(load-file "~/.emacs.d/plugins/no-littering.el")
;; (load-file "~/.emacs.d/plugins/telega.el")

;; Cyrus Mode
(load-file "~/.emacs.d/plugins/cyrus-mode.el")

;; Themes
(add-to-list 'custom-theme-load-path
            (expand-file-name "themes" user-emacs-directory))

;; (load-theme 'horizon :no-confirm)
;; (load-theme 'skull :no-confirm)
;; (load-theme 'snaysayer :no-confirm)
(load-theme 'cyrus-lighter-dark :no-confirm)

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages
   '(auctex cape centaur-tabs consult corfu diff-hl hl-todo json-mode
            kind-icon markdown-mode material-icon multiple-cursors
            nerd-icons no-littering sideline-flymake toml-mode
            treemacs-magit treemacs-projectile vertico web-mode
            whitespace-cleanup-mode yaml-mode))
 '(package-vc-selected-packages
   '((material-icon :url "https://github.com/zHaOdANiuu/material-icon.el")))
 '(safe-local-variable-directories '("/home/tahad/Code/Cyrus/Cyrus/")))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
