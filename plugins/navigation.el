;; Tabs disabled
(when (fboundp 'centaur-tabs-mode)
  (centaur-tabs-mode -1))

;; Jump to any window by label
(use-package ace-window
  :ensure t
  :bind (("M-o" . ace-window)))

;; Jump anywhere visible on screen
(use-package avy
  :ensure t
  :bind (("C-;" . avy-goto-char-timer)))

;; Fast file & buffer switching
(global-set-key (kbd "C-c b") #'consult-project-buffer)
(global-set-key (kbd "C-c j") #'consult-recent-file)
