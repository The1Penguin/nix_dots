;;; $DOOMDIR/config.el -*- lexical-binding: t; -*-
(setq shell-file-name (executable-find "bash"))
(setq-default vterm-shell "/run/current-system/sw/bin/fish")
(setq-default explicit-shell-file-name "/run/current-system/sw/bin/fish")

(setq user-full-name "Nor Führ"
      user-mail-address "nor@acorneroftheweb.com")

(setq doom-font (font-spec :family "Monaspace Neon NF" :size 18)
      doom-big-font (font-spec :family "Monaspace Neon NF" :size 30)
      doom-variable-pitch-font (font-spec :family "Monaspace Neon NF" :size 18 :style "Italic")
      doom-symbol-font (font-spec :family "Monaspace Neon NF" :size 18))

;; (setq doom-theme 'doom-one-light)
(setq doom-theme 'catppuccin)
(setq catppuccin-flavor 'latte)

(setq org-directory "~/org/")

(setq display-line-numbers-type t)

(map! ("M-i" 'vterm))

(setq vterm-shell "/usr/bin/env fish")

(evil-snipe-mode +1)
(evil-snipe-override-mode +1)

(if (display-graphic-p)
    (progn
      (setq initial-frame-alist
            '(
              (width . 106) ; chars
              (height . 60) ; lines
              (setq default-frame-alist
                    '(
                      (width . 106)
                      (height . 60)))))))

(setq scroll-margin 7
      scroll-step 1
      scroll-conservatively 10000
      scroll-preserve-screen-position 1
      doom-modeline-icon t
      doom-modeline-time-icon nil
      evil-want-fine-undo t)

(display-time-mode 1)
(setq display-time-interval 5
      display-time-24hr-format t
      display-time-default-load-average nil)
(display-time)

(when (string= (system-name) "scorpia")
  (display-battery-mode 1))
(when (string= (system-name) "shadowweaver")
  (display-battery-mode 1))

(use-package pdf-view
  :hook (pdf-tools-enabled . pdf-view-midnight-minor-mode)
  :hook (pdf-tools-enabled . hide-mode-line-mode))

(remove-hook '+dashboard-functions #'+dashboard-widget-shortmenu)
(remove-hook '+dashboard-functions #'+dashboard-widget-footer)
(remove-hook '+dashboard-functions #'+dashboard-widget-loaded)
(add-hook! '+dashboard-functions :append)
(setq-hook! '+dashboard-mode-hook evil-normal-state-cursor (list nil))
(setq fancy-splash-image "~/.config/doom/splash.svg")

(global-visual-line-mode t)

(defun evil-normal-visual-motion (key command)
  (define-key evil-normal-state-map key command)
  (define-key evil-visual-state-map key command)
  (define-key evil-motion-state-map key command))

(evil-normal-visual-motion (kbd "j") 'evil-next-visual-line)
(evil-normal-visual-motion (kbd "k") 'evil-previous-visual-line)

(require 'agda-input)
(add-hook 'evil-insert-state-entry-hook (lambda ()
                                          (if (not (or (eq major-mode 'lean4-mode)
                                                       (eq major-mode 'nael-mode)
                                                       (eq major-mode 'latex-mode)
                                                       (eq major-mode 'LaTeX-mode)
                                                       (eq major-mode 'org-mode)
                                                       (eq major-mode 'ess-r-mode)
                                                       (eq major-mode 'markdown-mode)
                                                       (eq major-mode 'poly-markdown+r-mode)
                                                       (eq major-mode 'vterm-mode)))
                                              (set-input-method "Agda"))))
(add-hook 'evil-insert-state-exit-hook  (lambda () (set-input-method nil)))

(setq company-idle-delay nil)
(setq default-frame-alist '((undecorated . t)))

(add-to-list 'auto-mode-alist '("\\.qnt" . quint-mode))
(require 'lsp-quint)
(use-package! lsp-quint
  :hook (quint-mode . lsp)
  :init (require 'quint-mode))

(set-buffer-multibyte 't)
(setq lsp-modeline-code-actions-enable nil)

(defun my/suppress-lsp-inlayhint-warnings (orig-fun type message &rest args)
  "Suppress LSP inlayHint/refresh warnings."
  (unless (and (eq type 'lsp-mode)
               (string-match-p "workspace/inlayHint/refresh" message))
    (apply orig-fun type message args)))

(advice-add 'display-warning :around #'my/suppress-lsp-inlayhint-warnings)

(add-to-list 'auto-mode-alist '("\\.qmd" . poly-markdown+r-mode))
(setq-hook! 'inferior-ess-mode-hook
  comint-scroll-to-bottom-on-input t
  comint-scroll-to-bottom-on-output t
  comint-move-point-for-output t)
(set-evil-initial-state! 'ess-r-help-mode 'normal)
(set-eval-handler! 'ess-help-mode #'ess-eval-region-and-go)
(set-eval-handler! 'ess-r-help-mode #'ess-eval-region-and-go)

(setq dafny-verification-backend 'cli)
(add-to-list 'auto-mode-alist '("\\.dfy" . dafny-mode))

(setq eldoc-echo-area-prefer-doc-buffer t)
(add-hook 'nael-mode-hook (lambda () (local-set-key (kbd "C-c TAB") 'eldoc-doc-buffer)))

(after! tuareg
  (remove-hook 'tuareg-mode-local-vars-hook #'opam-switch-mode))
(setq tuareg-opam-insinuate nil)
