;; Custom zero-dependency modeline:
;; Shows: [State (edited/saved/RO)] [File name] [Git branch] ... [Language]

(defface my/modeline-state-modified
  '((t :foreground "#C79292" :weight bold))
  "Face for modified buffer indicator in modeline.")

(defface my/modeline-state-readonly
  '((t :foreground "#D3C899" :weight bold))
  "Face for read-only buffer indicator in modeline.")

(defface my/modeline-filename
  '((t :foreground "#E0E0C9" :weight bold))
  "Face for buffer/file name in modeline.")

(defface my/modeline-git
  '((t :foreground "#89AD89" :weight medium))
  "Face for git branch in modeline.")

(defface my/modeline-language
  '((t :foreground "#89C7CB" :weight medium))
  "Face for major mode (language) in modeline.")

(defun my/modeline-state-segment ()
  "Return a clean indicator showing whether the buffer is modified or read-only."
  (let ((active (mode-line-window-selected-p)))
    (cond
     (buffer-read-only
      (propertize "RO "
                  'face (if active 'my/modeline-state-readonly 'mode-line-inactive)
                  'help-echo "Read-only buffer"))
     ((buffer-modified-p)
      (propertize "● "
                  'face (if active 'my/modeline-state-modified 'mode-line-inactive)
                  'help-echo "Unsaved changes"))
     (t ""))))

(defun my/modeline-buffer-name-segment ()
  "Return the buffer/file name."
  (let ((active (mode-line-window-selected-p)))
    (propertize (format " %s " (buffer-name))
                'face (if active 'my/modeline-filename 'mode-line-inactive))))

(defun my/modeline-git-segment ()
  "Return the current Git branch from `vc-mode', if any."
  (when (and vc-mode (stringp vc-mode))
    (let* ((active (mode-line-window-selected-p))
           (branch (replace-regexp-in-string "^ ?Git[:-]" "" (string-trim vc-mode)))
           (icon (if (char-displayable-p ?\xe0a0) " " "git:")))
      (propertize (format " %s%s " icon branch)
                  'face (if active 'my/modeline-git 'mode-line-inactive)))))

(defun my/modeline-language-segment ()
  "Return the buffer's language (major mode name)."
  (let* ((active (mode-line-window-selected-p))
         (raw (cond
               ((not noninteractive) (format-mode-line mode-name))
               ((stringp mode-name) mode-name)
               ((consp mode-name) (car mode-name))
               (t "")))
         (lang (string-trim (if (stringp raw) raw ""))))
    (propertize (format " %s " lang)
                'face (if active 'my/modeline-language 'mode-line-inactive))))

(defconst my/modeline-padding
  (propertize " " 'display '(space :width (5)))
  "5px horizontal padding for the modeline edges.")

(setq-default mode-line-format
              `(,my/modeline-padding
                (:eval (my/modeline-state-segment))
                (:eval (my/modeline-buffer-name-segment))
                (:eval (my/modeline-git-segment))
                mode-line-format-right-align
                (:eval (my/modeline-language-segment))
                ,my/modeline-padding))
