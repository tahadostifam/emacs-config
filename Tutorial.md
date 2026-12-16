# Emacs Configuration Tutorial & Daily Guide

Welcome to your customized Emacs setup (`~/.emacs.d/`). This guide explains **how Emacs works**, **every feature configured here**, and **practical daily workflows** (including keyboard macros) so Emacs feels fast and natural.

---

## 1. Key Notation (How to Read Emacs Shortcuts)

| Notation | Meaning | Example |
| :--- | :--- | :--- |
| `C-` | Hold **Ctrl** | `C-s` = Ctrl + s |
| `M-` | Hold **Alt** (Meta) | `M-x` = Alt + x |
| `S-` | Hold **Shift** | `C-S-f` = Ctrl + Shift + f |
| `RET` | **Enter** key | |
| `TAB` | **Tab** key | |
| `C-x C-s` | Press `Ctrl+x`, release, then press `Ctrl+s` | Save file |
| `C-g` | **Cancel / Abort** anything (if you get stuck, press `C-g`!) | |

> **Golden Rule:** Whenever you press a wrong key or get stuck in a prompt, press **`C-g`** to cancel cleanly.

---

## 2. Running Emacs (`emacsclient`)

Running Emacs as a background daemon makes opening files instant:

```bash
# Start the background daemon (once per login)
emacs --daemon

# Open a GUI window for a file or project
emacsclient -c my_file.cyrus &

# Or open in the current terminal
emacsclient -t my_file.cyrus

# Restart the daemon after editing ~/.emacs.d/
emacsclient -e '(kill-emacs)' && emacs --daemon
```

Your config keeps all backup (`~`), auto-save (`#...#`), and lock files out of your project folders — everything is stored cleanly inside `~/.emacs.d/var/`.

---

## 3. Essential Everyday Editing

| Action | Shortcut | Notes |
| :--- | :--- | :--- |
| Save file | `C-x C-s` | |
| Open file | `C-x C-f` | Fuzzy completion enabled |
| Undo | `C-/` or `C-z` | |
| Select all | `C-x h` | |
| Cut / Copy / Paste | `C-w` / `M-w` / `C-y` | Synced with Wayland clipboard (`wl-copy`/`wl-paste`) |
| Comment / Uncomment line or region | `M-;` | Works in Cyrus, C/C++, Rust, Python, etc. |
| Auto-indent line or selection | `TAB` or `C-M-\` | `C-M-\` indents the entire selected region |
| Kill (delete) to end of line | `C-k`? | **Note:** `C-k` is your **Code Folding** prefix here (`C-k [` / `C-k ]`). Use `C-S-Backspace` to delete a whole line. |
| Delete word forward / backward | `M-d` / `M-Backspace` | |
| Move by word | `M-<right>`? | **Note:** `M-<arrow>` switches windows here. Use `M-f` (forward word) and `M-b` (backward word). |
| Jump to start / end of line | `C-a` / `C-e` | |
| Jump to start / end of file | `M-<` / `M->` | |
| Go to line number | `M-g g` | Type line number and press `RET` |

---

## 4. Navigating Files, Tabs, Buffers, and Windows

You have multiple fast ways to move around without touching the mouse:

### A. Sidebar & Tabs (Visual)
- **`C-c t`** — Toggle the **Treemacs** sidebar (with VS Code Material Icons and no modeline).
- **`C-<PgUp>` / `C-<PgDn>`** (or **`C-c <left>` / `C-c <right>`**) — Switch between open file tabs (**Centaur Tabs**, grouped by project).

### B. Opening & Switching Files (Fastest)
- **`C-c f`** (or `M-s f`) — **Find any file** in the current project by typing part of its name (fuzzy matching).
- **`C-c b`** — Switch between **open files in the current project** (`consult-project-buffer`).
- **`C-x b`** — Switch between **all open buffers + recent files** (`consult-buffer`).
- **`C-c j`** — Jump directly to **recently opened files** (`consult-recent-file`).
- **`C-x k`** — Close (kill) the current buffer.

### C. Windows & Screen Jumping
- **`C-x 2`** / **`C-x 3`** — Split window horizontally / vertically.
- **`C-x 0`** — Close current window; **`C-x 1`** — Keep only current window.
- **`M-<left/right/up/down>`** — Move cursor to adjacent window (`windmove`).
- **`M-o`** — Jump to any window by number (`ace-window`).
- **`C-;`** — Jump to **any visible word/character** on screen: press `C-;`, type 1–2 letters of your target, then press the highlighted label (`avy`).
- **`C-c <left>`**? No, **`C-x <left>`** or `winner-undo` (`C-c left` is tab switch; use `M-x winner-undo` if you accidentally closed a split).

---

## 5. Searching & Replacing

### Search
- **`C-s`** — **Search in current file** with live preview (`consult-line`). Use `Up`/`Down` or `C-n`/`C-p` to preview matches, `RET` to jump.
- **`C-S-s`** — Classic incremental search (`isearch-forward`).
- **`C-c s`** (or **`C-S-f`**) — **Global search across your project** (`consult-grep`). Type words separated by spaces to filter!
- **`M-s l`** — Search across all open buffers.
- **`M-s o`** — List all matches in an `*Occur*` buffer.
  - **Pro Tip:** Inside `*Occur*`, press **`e`** to enter edit mode, edit the matched lines directly (even with multiple cursors or macros!), and press **`C-c C-c`** to apply all changes back to the file.

### Replace
- **`C-c r`** (or **`M-%`**) — **Find & Replace** in current file (or inside selected region).
  - When prompted on each match:
    - `y` = replace this one
    - `n` = skip this one
    - `!` = replace **all** remaining matches
    - `q` = quit
- **`C-c R`** (or **`C-M-%`**) — **Regex Find & Replace** in current file.
- **`C-c P`** — **Find & Replace across the entire project** (`project-query-replace-regexp`).

---

## 6. Building & Running Projects (`<f5>` / `<f6>`)

Your config remembers a **separate compile command for every project/directory** and saves it to `~/.emacs.d/var/compile-commands.eld` so it persists across `emacsclient` sessions and restarts.

- **`<f5>`** — Compile & run the current project:
  - **First time in a directory:** Prompts you for the command (e.g. `make && ./main`, `cargo run`, `cyrus build`), saves it for that directory, and runs it.
  - **Every time after:** Runs your remembered command immediately with one keypress (and auto-saves modified files first).
- **`<f6>`** (or **`C-c c`**, or **`C-u <f5>`**) — Change the remembered compile command for the current directory and run it.

**Example:**
1. Open `~/Code/ProjectA/main.c` → press `<f5>` → type `make && ./main` → `RET`.
2. Open `~/Code/ProjectB/src/lib.rs` → press `<f5>` → type `cargo test` → `RET`.
3. Close `emacsclient`, restart daemon, reopen `ProjectA` → press `<f5>` → it still runs `make && ./main`!

---

## 7. Coding Features

### Modeline (Bottom Status Bar)
Shows only what matters:
- **`✓`** (green) = Saved | **`●`** (orange) = Unsaved changes | **`RO`** = Read-only
- **File name**
- **` branch`** (Git branch)
- **Language** (right-aligned)

### Autocomplete & LSP (Eglot + Corfu)
- Completion pops up automatically as you type (`C`, `C++`, `Rust`, `Python`, `TypeScript`, `JS`, `Bash`).
- `TAB` or `RET` accepts the completion; `C-n` / `C-p` navigates items.
- **`M-.`** — Jump to definition.
- **`M-,`** — Jump back from definition.
- **`M-x eglot-rename`** — Rename symbol across project.

### Multiple Cursors
- **`C->`** — Add cursor at next matching word/selection.
- **`C-<`** — Add cursor at previous matching word/selection.
- **`C-c C-<`** — Add cursors at **all** matches in the file.
- Press `RET` or `C-g` to exit multiple cursors.

### Code Folding (`C-k` prefix)
- **`C-k [`** — Fold current block (`{ ... }`).
- **`C-k ]`** — Unfold current block.
- **`C-k 0`** — Fold all blocks.
- **`C-k 9`** — Unfold all blocks.
- **`C-k 1` .. `C-k 4`** — Fold blocks deeper than level 1–4.

### Git (Magit)
- **`C-x g`** — Open Magit status:
  - `s` = stage file/hunk, `u` = unstage
  - `c c` = commit (type message, then `C-c C-c`)
  - `P p` = push, `F p` = pull
  - `q` = close Magit

### Cyrus Mode (`.cyrus` files)
- Syntax highlighting for Cyrus keywords, types, constants, namespaces (`::`), and declarations.
- Automatic 4-space brace/block indentation (`{ ... }`, `( ... )`, `[ ... ]`) when pressing `TAB`, `RET`, or typing `}`.

---

## 8. Daily Keyboard Macros (Practical & Fast)

A **keyboard macro** records your exact keystrokes once and replays them as many times as you want. It's the fastest way to do repetitive edits.

### The Only 4 Keys You Need
| Key | Action |
| :--- | :--- |
| **`F3`** | Start recording a macro (if already recording, inserts an incrementing counter `0, 1, 2...`!) |
| **`F4`** | Stop recording **or** replay the last recorded macro once |
| **`C-u 10 F4`** | Replay the macro **10 times** |
| **`M-x apply-macro-to-region-lines`** | Replay the macro on **every selected line** |

---

### Example 1: Turn a plain list into Cyrus struct fields
Suppose you have:
```text
name
age
email
```
And you want:
```cyrus
    name: string,
    age: string,
    email: string,
```
**Steps:**
1. Put cursor at the start of `name`.
2. Press **`F3`** (start recording).
3. Press **`TAB`** (indent).
4. Press **`C-e`** (jump to end of line).
5. Type **`: string,`**
6. Press **`C-n`** (next line) then **`C-a`** (start of line).
7. Press **`F4`** (stop recording).
8. Press **`F4`** twice (or `C-u 2 F4`) — done!

> **Macro Golden Rule:** Always end your macro by moving to the **exact same starting position on the next line** (`C-n` then `C-a`), so replaying it chains cleanly!

---

### Example 2: Numbering items automatically (using `F3` counter)
Suppose you have 5 lines of `TODO item` and want `0. TODO item`, `1. TODO item`, etc.:
1. Put cursor at start of line 1.
2. Press **`F3`** (start recording).
3. Press **`F3`** again (inserts `0`!).
4. Type **`. `**
5. Press **`C-n`** then **`C-a`**.
6. Press **`F4`** (stop recording).
7. Press **`C-u 4 F4`** — Emacs inserts `1. `, `2. `, `3. `, `4. ` automatically!

---

### Example 3: Wrap lines in quotes and commas (using selection)
Suppose you have 20 lines of words and want `"word",` on each:
1. Put cursor on line 1, press **`F3`**.
2. Press **`C-a`**, type `"`, press **`C-e`**, type `",`.
3. Press **`C-n`** then **`C-a`**.
4. Press **`F4`** (stop recording).
5. Select the remaining lines and run **`M-x apply-macro-to-region-lines`** (or `C-u 19 F4`).

---

### Example 4: Swapping `key = value` to `value: key`
Suppose you have `foo = bar`:
1. Put cursor on `foo`, press **`F3`**.
2. Press **`C-s`**? (Don't use `consult-line` inside a macro; use **`M-f`** / **`C-S-s`**!)
   - Better yet: `M-d` (kill `foo`), delete ` = `, `C-e`, type `: `, `C-y` (paste `foo`), `C-n`, `C-a`.
3. Press **`F4`** (stop recording), then **`F4`** to repeat.
