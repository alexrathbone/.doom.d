;;; $DOOMDIR/config.el -*- lexical-binding: t; -*-

(setq user-full-name "Alex Rathbone"
      user-mail-address "alex@rathbone.me")

;;;; slang
(use-package! slang-mode
  :mode (("\\.slang\\'" . slang-mode)
         ("\\.sl\\'" . slang-mode)
         ("\\.slangh\\'" . slang-mode))
  :config
  ;; Optional: Enable LSP support
  (require 'slang-lsp)
  (slang-lsp-initialize))

;;;; UI
;; Theme & fonts
(setq doom-theme 'doom-gruvbox
      doom-font (font-spec :family "JetBrains Mono" :size 13)
      doom-variable-pitch-font (font-spec :family "DejaVu sans" :size 13))

;; Japanese font fallback
(let ((jp-font (font-spec :family "Noto Sans CJK JP")))
        (set-fontset-font t 'han jp-font nil 'prepend)
        (set-fontset-font t 'kana jp-font nil 'prepend))

;; Hide line numbers
(setq display-line-numbers-type nil)

;;;; Modules

;;; :completion corfu
;; Disable auto completion
(after! corfu
  (setq corfu-auto nil))

;;; :editor evil
;; Focus new window after splitting
(setq evil-split-window-below t
      evil-vsplit-window-right t)

;;; :tools lsp
(after! lsp-ui
  (setq lsp-ui-sideline-enable nil
        lsp-ui-doc-enable nil))
(setq lsp-lens-enable nil)
(setq lsp-clients-clangd-args '("--header-insertion=never"))

;;; :lang org
(setq org-directory "~/org/")

(setq projectile-project-search-path '("~/code/"))

;; (after! eglot
;;   (add-hook! 'eglot-managed-mode-hook :append
;;     (defun +eglot--rm-eglot--post-self-insert-hook ()
;;       ;; remove eglot’s post-self-insert-hook in current buffer
;;       (remove-hook 'post-self-insert-hook #'eglot--post-self-insert-hook t))
;;     (eglot-inlay-hints-mode -1)))

(after! editorconfig
  (add-hook! 'c-ts-mode-hook #'editorconfig-mode-apply)
  (add-hook! 'c++-ts-mode-hook #'editorconfig-mode-apply))

(defun my/c-ts-dedent ()
  "Dedent the current line or selected region by one indentation level."
  (interactive)
  (let* ((offset (if (boundp 'c-ts-mode-indent-offset)
                     c-ts-mode-indent-offset
                   4))
         (beg (if (use-region-p)
                  (region-beginning)
                (line-beginning-position)))
         (end (if (use-region-p)
                  (region-end)
                (line-end-position)))
         (deactivate-mark nil))
    (indent-rigidly beg end (- offset))))

;; Open .h files in C++ mode by default
(add-to-list 'auto-mode-alist '("\\.h\\'" . c++-ts-mode))

(map! :map c++-ts-mode-map
      "<backtab>" #'my/c-ts-dedent)
