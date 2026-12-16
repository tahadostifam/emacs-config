(deftheme pale-fire-stealth "Pale Fire Stealth theme (based on matklad's Pale Fire)")

(let* ((bg         "#262626")
       (panel      "#232323")
       (status-bg  "#1E1E1E")
       (status-fg  "#89AD89")
       (fg         "#E0E0C9")
       (bright-fg  "#FEFEE7")
       (muted      "#89AD89")
       (dim        "#515151")
       (line-nr    "#3D3D3D")
       (border     "#373737")
       (keyword    "#D3C899")
       (func       "#89C7CB")
       (type       "#70AEB1")
       (constant   "#AFCBE3")
       (string     "#C79292")
       (number     "#A2C6A2")
       (field      "#CFA488")
       (macro      "#8BB3D4")
       (type-param "#B4A5D1")
       (selection  (if (and (display-graphic-p)
                            (fboundp 'color-defined-p)
                            (color-defined-p "#8BB3D433"))
                       "#8BB3D433"
                     "#364452")))
  (custom-theme-set-faces
   'pale-fire-stealth

   ;; Base & Selection
   `(default ((t (:background ,bg :foreground ,fg))))
   `(cursor ((t (:background ,bright-fg))))
   `(region ((t (:background ,selection :extend t))))
   `(highlight ((t (:background ,panel))))
   `(hl-line ((t (:background ,panel))))
   `(shadow ((t (:foreground ,dim))))
   `(secondary-selection ((t (:background ,border))))

   ;; Syntax
   `(font-lock-comment-face ((t (:foreground ,muted :slant italic))))
   `(font-lock-doc-face ((t (:foreground ,muted :slant italic))))
   `(font-lock-string-face ((t (:foreground ,string))))
   `(font-lock-keyword-face ((t (:foreground ,keyword :weight bold))))
   `(font-lock-function-name-face ((t (:foreground ,func))))
   `(font-lock-type-face ((t (:foreground ,type))))
   `(font-lock-variable-name-face ((t (:foreground ,fg))))
   `(font-lock-constant-face ((t (:foreground ,constant))))
   `(font-lock-builtin-face ((t (:foreground ,macro))))
   `(font-lock-preprocessor-face ((t (:foreground ,macro))))
   `(font-lock-warning-face ((t (:foreground ,field :weight bold))))

   ;; Editor chrome & line numbers
   `(fringe ((t (:background ,bg :foreground ,line-nr))))
   `(line-number ((t (:background ,bg :foreground ,line-nr))))
   `(line-number-current-line ((t (:background ,bg :foreground ,dim :weight bold))))
   `(vertical-border ((t (:foreground ,border))))
   `(window-divider ((t (:foreground ,border))))
   `(header-line ((t (:background ,panel :foreground ,fg :box (:line-width 1 :color ,border)))))

   ;; Mode line & prompt
   `(mode-line ((t (:background ,status-bg :foreground ,fg :box (:line-width (1 . 4) :color ,status-bg)))))
   `(mode-line-inactive ((t (:background ,status-bg :foreground ,dim :box (:line-width (1 . 4) :color ,status-bg)))))
   `(minibuffer-prompt ((t (:foreground ,func :weight bold))))

   ;; Search, completion & matching delimiters
   `(isearch ((t (:background ,keyword :foreground ,status-bg :weight bold))))
   `(isearch-fail ((t (:background ,string :foreground ,status-bg :weight bold))))
   `(lazy-highlight ((t (:background ,border :foreground ,bright-fg))))
   `(show-paren-match ((t (:background ,border :foreground ,bright-fg :weight bold))))
   `(show-paren-mismatch ((t (:background ,string :foreground ,status-bg :weight bold))))
   `(completions-highlight ((t (:background ,selection :foreground ,bright-fg :weight bold))))
   `(link ((t (:foreground ,macro :underline t))))
   `(link-visited ((t (:foreground ,type-param :underline t))))

   ;; Tabs & Diff
   `(tab-bar ((t (:background ,status-bg :foreground ,dim))))
   `(tab-bar-tab ((t (:background ,bg :foreground ,fg :weight bold))))
   `(tab-bar-tab-inactive ((t (:background ,status-bg :foreground ,dim))))
   `(diff-added ((t (:foreground ,number :background ,panel))))
   `(diff-removed ((t (:foreground ,string :background ,panel))))
   `(diff-changed ((t (:foreground ,keyword :background ,panel))))
   `(diff-refine-added ((t (:foreground ,status-bg :background ,number :weight bold))))
   `(diff-refine-removed ((t (:foreground ,status-bg :background ,string :weight bold))))

   ;; Common UI
   `(widget-field ((t (:background ,panel :foreground ,fg :box (:line-width 1 :color ,border)))))
   `(button ((t (:foreground ,macro :underline t))))
   `(help-key-binding ((t (:background ,panel :foreground ,keyword :weight bold))))
   `(outline-1 ((t (:foreground ,func :weight bold))))
   `(outline-2 ((t (:foreground ,keyword :weight bold))))
   `(org-level-1 ((t (:foreground ,func :weight bold))))
   `(org-level-2 ((t (:foreground ,keyword :weight bold))))))

(provide-theme 'pale-fire-stealth)
