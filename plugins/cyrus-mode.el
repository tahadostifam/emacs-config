(defvar cyrus-mode-hook nil)

(defcustom cyrus-indent-offset 4
  "Number of spaces for each indentation step in `cyrus-mode'."
  :type 'integer
  :group 'languages)

(defvar cyrus-mode-syntax-table
  (let ((table (make-syntax-table)))
    ;; // and /* */ comments
    (modify-syntax-entry ?/ ". 124b" table)
    (modify-syntax-entry ?* ". 23" table)
    (modify-syntax-entry ?\n "> b" table)

    ;; delimiters and braces
    (modify-syntax-entry ?\{ "(}" table)
    (modify-syntax-entry ?\} "){" table)
    (modify-syntax-entry ?\( "()" table)
    (modify-syntax-entry ?\) ")(" table)
    (modify-syntax-entry ?\[ "(]" table)
    (modify-syntax-entry ?\] ")[" table)

    ;; strings & chars
    (modify-syntax-entry ?\" "\"" table)
    (modify-syntax-entry ?\' "\"" table)
    (modify-syntax-entry ?\\ "\\" table)

    ;; underscore is part of word/symbol
    (modify-syntax-entry ?_ "_" table)

    table)
  "Syntax table for Cyrus mode.")

(defun cyrus--calculate-indent ()
  "Calculate proper indentation column for the current line in `cyrus-mode'."
  (save-excursion
    (beginning-of-line)
    (let* ((ppss (syntax-ppss))
           (depth (nth 0 ppss))
           (in-string (nth 3 ppss))
           (in-comment (nth 4 ppss)))
      (cond
       ;; Inside a multi-line string: keep existing indentation
       (in-string (current-indentation))
       ;; Inside a /* ... */ block comment: align with '*' or comment start
       (in-comment
        (let ((comment-start-pos (nth 8 ppss)))
          (save-excursion
            (goto-char comment-start-pos)
            (let ((col (current-column)))
              (if (save-excursion
                    (forward-line 0)
                    nil)
                  col
                (+ col 1))))))
       (t
        (let ((indent (* depth cyrus-indent-offset)))
          ;; Dedent if line starts with closing brace/paren/bracket
          (when (looking-at "^[ \t]*[]})]")
            (setq indent (max 0 (- indent cyrus-indent-offset))))
          indent))))))

(defun cyrus-indent-line ()
  "Indent current line for `cyrus-mode'."
  (interactive)
  (let ((target (cyrus--calculate-indent))
        (pos (- (point-max) (point))))
    (unless (= (current-indentation) target)
      (save-excursion
        (beginning-of-line)
        (delete-horizontal-space)
        (indent-to target)))
    (when (< (current-column) target)
      (move-to-column target))
    (ignore pos)))

(defconst cyrus-keywords
  '("if" "else" "goto"
    "for" "while"
    "switch" "case" "break" "continue" "return"
    "pub" "static" "mod" "defer"
    "fn" "import" "as"
    "var" "const" "type" "dynamic"
    "struct" "enum" "union" "interface"
    "extern" "comptime" "effect" "from" "try" "catch"))

(defconst cyrus-builtin-types
  '("int8" "int16" "int32" "int64" "int128"
    "uint8" "uint16" "uint32" "uint64" "uint128"
    "intptr" "uintptr"
    "isize" "usize"
    "float16" "float32" "float64" "float128"
    "bool" "void"))

(defconst cyrus-constants
  '("true" "false" "null" "undefined"))

(defconst cyrus-font-lock-keywords
  `(
    ;; keywords
    (,(regexp-opt cyrus-keywords 'symbols)
     . font-lock-keyword-face)

    ;; constants
    (,(regexp-opt cyrus-constants 'symbols)
     . font-lock-constant-face)

    ;; builtin types
    (,(regexp-opt cyrus-builtin-types 'symbols)
     . font-lock-type-face)

    ;; suffixed numbers
    ("\\_<[0-9][0-9_]*\\(int\\(8\\|16\\|32\\|64\\|128\\)\\|float\\(16\\|32\\|64\\|128\\)\\)\\_>"
     . font-lock-constant-face)

    ;; decimal numbers
    ("\\_<[0-9][0-9_]*\\(\\.[0-9_]+\\)?\\([eE][+-]?[0-9_]+\\)?\\_>"
     . font-lock-constant-face)

    ;; fn declarations
    ("\\_<fn\\_>\\s-+\\([A-Za-z_][A-Za-z0-9_]*\\)"
     1 font-lock-function-name-face)

    ;; macro declarations
    ("\\_<macro\\_>\\s-+\\([A-Za-z_][A-Za-z0-9_]*\\)"
     1 font-lock-function-name-face)

    ;; function calls
    ("\\_<\\([A-Za-z_][A-Za-z0-9_]*\\)\\s-*("
     1 font-lock-function-name-face)

    ;; var declarations
    ("\\_<var\\_>\\s-+\\([A-Za-z_][A-Za-z0-9_]*\\)"
     1 font-lock-variable-name-face)

    ;; const declarations
    ("\\_<const\\_>\\s-+\\([A-Za-z_][A-Za-z0-9_]*\\)"
     1 font-lock-variable-name-face)

    ;; parameters
    ("\\([A-Za-z_][A-Za-z0-9_]*\\)\\s-*:"
     1 font-lock-variable-name-face)

    ;; labels
    ("\\_<\\([A-Za-z_][A-Za-z0-9_]*\\)\\s-*:"
     1 font-lock-preprocessor-face)

    ;; namespace before ::
    ("\\_<\\([A-Za-z_][A-Za-z0-9_]*\\)::"
     1 font-lock-type-face)

    ;; enum members
    ("\\_<[A-Za-z_][A-Za-z0-9_]*::\\([A-Za-z_][A-Za-z0-9_]*\\)\\_>"
     1 font-lock-constant-face)

    ;; properties
    ("\\.\\([A-Za-z_][A-Za-z0-9_]*\\)"
     1 font-lock-variable-name-face)

    ;; type annotations
    (":\\s-*\\([A-Za-z_][A-Za-z0-9_]*\\)"
     1 font-lock-type-face)
    ))

;;;###autoload
(define-derived-mode cyrus-mode prog-mode "Cyrus"
  "Major mode for the Cyrus programming language."

  :syntax-table cyrus-mode-syntax-table

  (setq-local font-lock-defaults
              '(cyrus-font-lock-keywords))

  (setq-local indent-line-function #'cyrus-indent-line)
  (setq-local tab-width cyrus-indent-offset)
  (setq-local indent-tabs-mode nil)
  (setq-local electric-indent-chars
              (append '(?\{ ?\} ?\( ?\) ?\[ ?\] ?\;) electric-indent-chars))

  (setq-local comment-start "// ")
  (setq-local comment-end "")
  (setq-local comment-start-skip "//+\\s-*\\|/\\*+\\s-*"))

;;;###autoload
(add-to-list 'auto-mode-alist '("\\.cyrus\\'" . cyrus-mode))

(provide 'cyrus-mode)

