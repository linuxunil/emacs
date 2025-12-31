;; Disable confirmation dialogs
(setq confirm-kill-emacs nil)
(setq display-line-numbers-type nil)

;; Prevents some cases of Emacs flickering
(add-to-list 'default-frame-alist '(inhibit-double-buffering . t))

;; Use zsh for shell commands
(setq shell-file-name (executable-find "zsh"))

;; Use fish for interactive terminals (eshell, vterm)
(setq-default vterm-shell (or (executable-find "fish")
                               "/opt/homebrew/bin/fish"))
(setq-default explicit-shell-file-name (or (executable-find "fish")
                                            "/opt/homebrew/bin/fish"))

;; Scratch buffer in lisp-interaction-mode
(setq doom-scratch-initial-major-mode 'lisp-interaction-mode)

(setq split-height-threshold nil)
(setq split-width-threshold 0) ; set to 120 to only split vertically if window is 120+ chars wide
(setq ns-use-native-fullscreen nil
      frame-resize-pixelwise t
      ns-pop-up-frames nil
      ns-use-proxy-icon nil)

(add-to-list 'default-frame-alist '(undecorated-round . t))
(add-to-list 'default-frame-alist '(ns-transparent-titlebar . t))
(add-to-list 'default-frame-alist '(ns-appearance . dark))
(add-to-list 'initial-frame-alist `(fullscreen . maximized))
(add-to-list 'default-frame-alist `(fullscreen . maximized))

;; Focus new window after splitting
(setq evil-split-window-below t
      evil-vsplit-window-right t)

;; Buffer navigation with H/L
(map! :n "H" #'previous-buffer
      :n "L" #'next-buffer)

(setq doom-theme 'doom-gruvbox)
(setq doom-font (font-spec :family "JetBrainsMono Nerd Font" :size 13)
      doom-variable-pitch-font (font-spec :family "JetBrainsMono Nerd Font Propo" :size 13))

(after! corfu
  (map! :map corfu-map
        "C-n" #'corfu-next
        "C-p" #'corfu-previous
        "C-y" #'corfu-insert
        ;; Disable other completion keys
        "<tab>" nil
        "TAB" nil
        "<return>" nil
        "RET" nil
        "SPC" nil))

(after! vertico
  (map! :map vertico-map
        "C-n" #'vertico-next
        "C-p" #'vertico-previous
        "C-y" #'vertico-insert))

(after! yasnippet
  ;; Snippet field navigation
  (map! :map yas-keymap
        "<tab>" #'yas-next-field-or-maybe-expand
        "TAB" #'yas-next-field-or-maybe-expand
        "<backtab>" #'yas-prev-field
        "S-TAB" #'yas-prev-field))

;; LSP Configuration with MCP
(after! lsp-mode
  ;; Use system elixir-ls (from mise/asdf)
  (setq lsp-elixir-ls-server-dir nil)

  ;; Find elixir-ls in PATH
  (when-let ((elixir-ls (executable-find "elixir-ls")))
    (setq lsp-elixir-server-command (list elixir-ls)))

  ;; Enable MCP (Model Context Protocol)
  (setq lsp-elixir-enable-mcp t
        lsp-elixir-dialyzer-enabled t
        lsp-elixir-dialyzer-warn-opts '()
        lsp-elixir-dialyzer-format "dialyxir_long"
        lsp-elixir-suggest-specs nil
        lsp-elixir-enable-test-lenses t
        lsp-elixir-mix-env "dev"
        lsp-elixir-mix-target "host"
        lsp-elixir-project-dir nil))

;; Mise Integration
(after! mise
  (add-hook 'after-init-hook #'global-mise-mode))

;; REPL Integration
(after! elixir-mode
  (add-hook 'elixir-mode-hook #'mix-minor-mode))

(map! :leader
      :desc "CD to current file directory"
      "cd" (lambda ()
             (interactive)
             (cd (file-name-directory buffer-file-name))))

(after! org
  (setq org-default-notes-file (expand-file-name "inbox.org" org-directory))
  (setq org-mobile-directory "~/Library/Mobile Documents/iCloud-com-mobileorg-mobileorg/Documents"))

(after! org
  (after! yasnippet
    (map! :map org-mode-map
          :leader
          :desc "Insert Source Block"
          "i s" (cmd! (yas-expand-snippet "#+begin_src ${1:emacs-lisp}\n$0\n#+end_src")))))

(after! org
  (setq org-directory "~/org/"
        org-agenda-files '("~/org/school.org" "~/org/tasks.org" "~/org/projects.org")))

(after! org
  (setq org-todo-keywords
        '((sequence "TODO(t)" "NEXT(n)" "WAIT(w)" "|" "DONE(d)" "KILL(k)"))))
