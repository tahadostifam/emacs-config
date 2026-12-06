# Emacs Conf

Personal, highly optimized Emacs configuration featuring a modular architecture, a custom cyberpunk "skull" green-on-black theme, and robust language server protocol (LSP) integration for high-performance development in Rust, C/C++, Python, TypeScript/JavaScript, and more.

## Installation

### Prerequisites

- **Emacs 29+** (compiled with native-comp support recommended for optimal bytecode execution speed)
- **Git**
- **Wayland Clipboard Support**: `wl-clipboard` (`wl-copy` / `wl-paste`)
- **LSP Binaries**: Appropriate language servers for your toolchain (see below)

### Quick Start

```bash
# Clone the repository to your Emacs directory
git clone <your-repo-url> ~/.emacs.d

# Launch Emacs — package bootstrap and ELPA/MELPA sync happen automatically
emacs
```

On first launch, the configuration will:
1. Initialize `use-package`
2. Fetch and build all declared packages from ELPA/MELPA
3. Load the custom "skull" theme
4. Initialize the `treemacs` workspace sidebar

### Language Servers (Optional)

```bash
# Rust
rustup component add rust-analyzer

# C/C++
sudo apt install clangd-14  # Or your distribution's equivalent

# Python
pip install python-lsp-server

# TypeScript / JavaScript
npm install -g typescript typescript-language-server

# Bash
npm install -g bash-language-server
```

---

## Packages Manifest

- **Completion & Search**: `vertico`, `consult`, `corfu`, `cape`, `kind-icon`
- **Version Control**: `magit`, `diff-hl`
- **Project & File Tree**: `projectile`, `treemacs`, `treemacs-projectile`, `treemacs-magit`
- **Editing Utilities**: `multiple-cursors`
- **Interface & UX**: `doom-modeline`, `nerd-icons`, `sideline`, `sideline-flymake`, `hl-todo`, `windmove`
- **Major Modes**: `web-mode`, `yaml-mode`, `json-mode`, `toml-mode`, `cyrus-mode` (custom)
- **LSP Engine**: `eglot`

---

## Keybindings Reference

### General Editing & Custom Functions
| Keybinding | Command / Function | Description |
| :--- | :--- | :--- |
| `C-x h` | `mark-whole-buffer` | Select entire buffer |
| `TAB` | `indent-for-tab-command` | Indent line or trigger completion |
| `C-c +` | `text-scale-increase` | Increase font scale |
| `C-c -` | `text-scale-decrease` | Decrease font scale |
| `<f5>` | `my/build-and-run` | Execute build script (`make && ./main`) |

### Multiple Cursors
| Keybinding | Command / Function | Description |
| :--- | :--- | :--- |
| `C->` | `mc/mark-next-like-this` | Add cursor at next matching occurrence |
| `C-<` | `mc/mark-previous-like-this` | Add cursor at previous matching occurrence |
| `C-c C-<` | `mc/mark-all-like-this` | Add cursors across all matching occurrences |

### Search & Navigation (`consult` & `vertico`)
| Keybinding | Command / Function | Description |
| :--- | :--- | :--- |
| `C-s` | `consult-line` | Incremental search in current buffer |
| `C-S-f` | `consult-grep` | Grep search across project files |
| `M-s f` | `consult-find` | Find files in project root |
| `M-s l` | `consult-line-multi` | Search across all open buffers |
| `M-s k` | `consult-keep-lines` | Filter buffer lines matching pattern |
| `M-s u` | `consult-focus-lines` | Isolate matching lines |
| `C-x b` | `consult-buffer` | Switch buffers / access recent files |

### Window Navigation (`windmove`)
| Keybinding | Command / Function | Description |
| :--- | :--- | :--- |
| `M-<left>` | `windmove-left` | Focus window to the left |
| `M-<right>` | `windmove-right` | Focus window to the right |
| `M-<up>` | `windmove-up` | Focus window above |
| `M-<down>` | `windmove-down` | Focus window below |

### Project & File Tree
| Keybinding | Command / Function | Description |
| :--- | :--- | :--- |
| `C-c p` | `projectile-command-map` | Projectile root command prefix |
| `C-c t` | `treemacs` | Toggle project file tree sidebar |

### Version Control (Magit)
| Keybinding | Command / Function | Description |
| :--- | :--- | :--- |
| `C-x g` | `magit-status` | Open Magit status control center |

### Code Folding (Prefix: `C-k`)
| Keybinding | Command / Function | Description |
| :--- | :--- | :--- |
| `C-k [` | `hs-hide-block` | Hide current code block |
| `C-k ]` | `hs-show-block` | Show current code block |
| `C-k 0` | `hs-hide-all` | Hide all code blocks |
| `C-k 9` | `hs-show-all` | Show all code blocks |
| `C-k 1` – `4` | Hides to depth 1–4 | Fold code structure to specific depth |

---

## Emacs Beginner's Quick Reference

### Core Terminology
- **Buffer**: An isolated memory space holding file contents or output.
- **Window**: A viewport displaying a buffer.
- **Frame**: An OS-level GUI/TTY application window.
- **Point**: The cursor position (index between characters).
- **Mark**: A saved anchor position used for active selections (regions).
- **Minibuffer**: The prompt area at the bottom for commands and queries.

### Modifier Conventions
- `C-` = Hold **Control**
- `M-` = Hold **Alt** (or press **Esc** then release)

### File Operations
| Keybinding | Description |
| :--- | :--- |
| `C-x C-f` | Find and open a file |
| `C-x C-s` | Save current buffer |
| `C-x C-w` | Write buffer to a new filename (Save As) |
| `C-x s` | Save all modified buffers |
| `C-x k` | Kill (close) current buffer |
| `C-x b *scratch*` | Open scratch buffer |
| `C-x C-v` | Revert buffer / reload file from disk |

### Movement & Navigation
| Keybinding | Description |
| :--- | :--- |
| `C-f` / `C-b` | Move forward / backward one character |
| `M-f` / `M-b` | Move forward / backward one word |
| `C-n` / `C-p` | Move to next / previous line |
| `C-a` / `C-e` | Go to start / end of line |
| `C-v` / `M-v` | Scroll screen down / up |
| `M-<` / `M->` | Go to start / end of file |
| `M-g g` | Jump to line number |
| `C-M-v` | Scroll other window |

### Editing & Manipulation
| Keybinding | Description |
| :--- | :--- |
| `C-x u` or `C-/` | Undo last change |
| `C-g` then `C-/` | Redo |
| `C-w` | Cut selected region (Kill) |
| `M-w` | Copy selected region (Kill ring save) |
| `C-y` | Paste last killed text (Yank) |
| `M-y` | Cycle through kill ring after yank |
| `C-d` | Delete character at point |
| `M-d` | Delete word after point |
| `C-k` | Kill to end of line |
| `M-;` | Comment / uncomment region or line |
| `C-M-\` | Indent selected region |

### Window & Frame Management
| Keybinding | Description |
| :--- | :--- |
| `C-x 2` / `C-x 3` | Split window horizontally / vertically |
| `C-x 0` / `C-x 1` | Close current window / Keep only current window |
| `C-x o` | Cycle focus to other window |
| `C-c LEFT` / `RIGHT` | Winner mode: undo / redo window layouts |
| `C-x 5 2` | Create new frame |
| `C-x 5 0` | Close current frame |

### Dired (Directory Editor)
| Keybinding | Description |
| :--- | :--- |
| `C-x d` | Open directory listing |
| `C-x C-j` | Jump to Dired buffer for current file |
| `+` / `C` / `R` / `d` then `x` | Create dir / Copy / Rename / Delete file |

### Help & Introspection
| Keybinding | Description |
| :--- | :--- |
| `C-h k` | Describe key binding |
| `C-h f` / `C-h v` | Describe function / variable |
| `C-h m` | Describe current major mode |
| `C-h t` | Launch built-in tutorial |
| `M-x list-packages` | Package manager interface |

---

## Theme & Troubleshooting

- **Theme**: Custom `skull` cyberpunk green-on-black aesthetic. Ensure `skull-theme.el` resides in `~/.emacs.d/themes/`.
- **Wayland Clipboard Fix**: Verify `sudo apt install wl-clipboard` is installed so `wl-copy`/`wl-paste` are available in your `$PATH`.