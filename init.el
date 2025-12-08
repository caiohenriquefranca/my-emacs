
;; Remover boas vindas
(setq inhibit-startup-message t)

;; Remover Menus
(tool-bar-mode -1)
(menu-bar-mode -1)

;; Remover barra de rolagem
(scroll-bar-mode -1)

;; Numeros nas linhas
(global-display-line-numbers-mode 1)

;; Define a fonte padrão para todos os frames gráficos
(when (member "Iosevka" (font-family-list))
  (set-frame-font "Iosevka-30" nil t)
  (add-hook 'after-make-frame-functions
            (lambda (frame)
              (set-frame-font "Iosevka-30" nil frame))))
;; Tamanho da fonte
(set-face-attribute 'default nil :font "Iosevka" :height 300)

;; Pacotes
(require 'package)
(setq package-enable-at-startup nil) ; desabilitar inicio de ativacao

;; MELPA - repositório
(add-to-list 'package-archives
             '("melpa" . "https://melpa.org/packages/"))


(package-initialize) ; iniciar pacotes

(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package))

(use-package try
  :ensure t)

(use-package which-key
  :ensure t
  :config (which-key-mode))

(use-package company
  :ensure t
  :init
  (add-hook 'after-init-hook 'global-company-mode))

(use-package all-the-icons
  :ensure t)

(use-package neotree
  :ensure t
  :config
  (progn
    (setq neo-theme (if (display-graphic-p) 'icons 'arrow)))
  :bind (("C-<tab>" . 'neotree-toggle)))

(use-package ace-window
  :ensure t
  :bind (("C-x o" . ace-window)))

(use-package ergoemacs-mode
  :ensure t
  :config
  (progn
    (setq ergoemacs-theme nil)
    (setq ergoemacs-keyboard-layout "us")
    (ergoemacs-mode 1)))

(use-package vterm
  :ensure t
  :commands (vterm toggle-vterm)
  :config (define-key ergoemacs-user-keymap (kbd"C-t") 'vterm)
)
;; Tema
(use-package gruber-darker-theme
  :ensure t)

;; Checagem de sintaxe
(use-package flycheck
  :ensure t
  :init (global-flycheck-mode t))

;; Atalhos
(global-set-key(kbd "C-h") 'other-window)

;; Melpa stuff
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-enabled-themes '(gruber-darker))
 '(custom-safe-themes
   '("01a9797244146bbae39b18ef37e6f2ca5bebded90d9fe3a2f342a9e863aaa4fd"
     default))
 '(package-selected-packages nil))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
