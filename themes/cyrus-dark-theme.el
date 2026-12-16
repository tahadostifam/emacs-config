(deftheme cyrus-dark "Cyrus Dark theme (pure black #000000)")

(let* ((bg        "#000000")
       (panel     "#050505")
       (input     "#0a0a0a")
       (fg        "#f0e6da")
       (muted     "#a3907f")
       (dim       "#555555")
       (border    "#1e1e1e")
       (accent    "#d9a066")
       (string    "#f2b880")
       (error     "#ff8f66")
       (function  "#f0c674")
       (variable  "#e3b98f")
       (language  "#e8a488")
       (selection (if (and (display-graphic-p)
                           (fboundp 'color-defined-p)
                           (color-defined-p "#d9a06640"))
                      "#d9a06640"
                    "#5a4229")))
  (custom-theme-set-faces
   'cyrus-dark

   ;; Base and selection
   `(default ((t (:background ,bg :foreground ,fg))))
   `(cursor ((t (:background ,accent))))
   `(region ((t (:background ,selection :extend t))))
   `(highlight ((t (:background ,panel))))
   `(hl-line ((t (:background ,panel))))
   `(shadow ((t (:foreground ,muted))))
   `(secondary-selection ((t (:background ,border))))

   ;; Syntax
   `(font-lock-comment-face ((t (:foreground ,muted :slant italic))))
   `(font-lock-doc-face ((t (:foreground ,muted :slant italic))))
   `(font-lock-string-face ((t (:foreground ,string))))
   `(font-lock-keyword-face ((t (:foreground ,error :weight bold))))
   `(font-lock-function-name-face ((t (:foreground ,function :weight bold))))
   `(font-lock-type-face ((t (:foreground ,string))))
   `(font-lock-variable-name-face ((t (:foreground ,variable))))
   `(font-lock-constant-face ((t (:foreground ,string))))
   `(font-lock-builtin-face ((t (:foreground ,accent))))
   `(font-lock-preprocessor-face ((t (:foreground ,language))))
   `(font-lock-warning-face ((t (:foreground ,function :weight bold))))

   ;; Editor chrome and line numbers
   `(fringe ((t (:background ,bg :foreground ,dim))))
   `(line-number ((t (:background ,bg :foreground ,dim))))
   `(line-number-current-line ((t (:background ,bg :foreground ,accent :weight bold))))
   `(vertical-border ((t (:foreground ,border))))
   `(window-divider ((t (:foreground ,border))))
   `(header-line ((t (:background ,panel :foreground ,fg :box (:line-width 1 :color ,border)))))

   ;; Mode line and prompt
   `(mode-line ((t (:background ,bg :foreground "#cccccc" :box (:line-width (1 . 4) :color ,border)))))
   `(mode-line-inactive ((t (:background ,bg :foreground ,dim :box (:line-width (1 . 4) :color ,border)))))
   `(minibuffer-prompt ((t (:foreground ,accent :weight bold))))

   ;; Search, completion, and matching delimiters
   `(isearch ((t (:background ,accent :foreground ,bg :weight bold))))
   `(isearch-fail ((t (:background ,error :foreground ,bg :weight bold))))
   `(lazy-highlight ((t (:background ,string :foreground ,bg))))
   `(show-paren-match ((t (:background ,string :foreground ,bg :weight bold))))
   `(show-paren-mismatch ((t (:background ,error :foreground ,bg :weight bold))))
   `(completions-highlight ((t (:background ,selection :foreground ,fg :weight bold))))
   `(vertico-current ((t (:background "#2a2118" :foreground ,fg :weight bold :extend t))))
   `(link ((t (:foreground ,accent :underline t))))
   `(link-visited ((t (:foreground ,language :underline t))))

   ;; Tabs and diff/Git states
   `(tab-bar ((t (:background ,bg :foreground ,muted))))
   `(tab-bar-tab ((t (:background ,bg :foreground ,accent :weight bold :box (:line-width 1 :color ,border)))))
   `(tab-bar-tab-inactive ((t (:background ,bg :foreground ,muted :box (:line-width 1 :color ,border)))))
   `(diff-added ((t (:foreground ,string :background ,panel))))
   `(diff-removed ((t (:foreground ,error :background ,panel))))
   `(diff-changed ((t (:foreground ,function :background ,panel))))
   `(diff-refine-added ((t (:foreground ,bg :background ,string :weight bold))))
   `(diff-refine-removed ((t (:foreground ,bg :background ,error :weight bold))))

   ;; Common UI faces
   `(widget-field ((t (:background ,input :foreground ,fg :box (:line-width 1 :color ,border)))))
   `(button ((t (:foreground ,accent :underline t))))
   `(help-key-binding ((t (:background ,panel :foreground ,accent :weight bold))))
   `(outline-1 ((t (:foreground ,function :weight bold))))
   `(outline-2 ((t (:foreground ,accent :weight bold))))
   `(org-level-1 ((t (:foreground ,function :weight bold))))
   `(org-level-2 ((t (:foreground ,accent :weight bold))))))

(provide-theme 'cyrus-dark)
