(package-initialize)

;;;;; Use this to install MELPA package list ;;;;;;;;;;;;;;;;;;;;;

;(require 'package)
;(add-to-list
; 'package-archives
; '("melpa" . "http://melpa.org/packages/") t)
;(package-initialize)

;;;;; Theme and UI settings ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(load-theme 'tango-dark)
(set-background-color "black")
(tool-bar-mode -1)
(kill-buffer "*scratch*")
(setq make-backup-files nil)
(global-display-line-numbers-mode)
(setq linum-format "%d "
      inhibit-startup-message t
      ring-bell-function 'ignore)

;M-x list-packages

;(require 'auto-complete)
;(global-auto-complete-mode t)

;;;;; Indentation and tabs ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(setq-default c-basic-offset 4
              tab-width 4
              indent-tabs-mode t)
(setq-default backward-delete-char-untabify-method 'hungry)
