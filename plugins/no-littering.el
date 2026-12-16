(use-package no-littering
  :ensure t
  :demand t
  :config
  ;; Keep all backup, auto-save, and lock files out of working directories
  (no-littering-theme-backups)
  (setq create-lockfiles nil)
  (setq make-backup-files t
        backup-by-copying t
        delete-old-versions t
        kept-new-versions 6
        kept-old-versions 2
        version-control t)
  (let ((backup-dir (no-littering-expand-var-file-name "backup/"))
        (autosave-dir (no-littering-expand-var-file-name "auto-save/")))
    (make-directory backup-dir t)
    (make-directory autosave-dir t)
    (setq backup-directory-alist `(("." . ,backup-dir)))
    (setq auto-save-file-name-transforms `((".*" ,autosave-dir t)))
    (setq auto-save-list-file-prefix (concat autosave-dir ".saves-"))))
