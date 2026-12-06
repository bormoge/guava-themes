;;; guava-themes-vaccinium-theme.el --- A theme inspired by blueberry colors -*- lexical-binding: t; -*-

;; Copyright (C) 2025-2026

;; Author: Geralld Borbón <geralldborbon@gmail.com>
;; Created: Mar 22, 2026
;; Version: 0.19.0
;; Keywords: themes, faces, color
;; URL: http://github.com/bormoge/guava-themes
;; Package-Requires: ((emacs "24.3"))
;; SPDX-License-Identifier: GPL-3.0-or-later

;; This program is free software; you can redistribute it and/or modify
;; it under the terms of the GNU General Public License as published by
;; the Free Software Foundation, either version 3 of the License, or
;; (at your option) any later version.

;; This program is distributed in the hope that it will be useful,
;; but WITHOUT ANY WARRANTY; without even the implied warranty of
;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;; GNU General Public License for more details.

;; You should have received a copy of the GNU General Public License
;; along with this program.  If not, see <http://www.gnu.org/licenses/>.

;;; Commentary:
;;
;; A theme inspired by blueberry, huckleberry, cranberry, and bilberry colors.
;;
;;; Code:

(require 'guava-themes)

(deftheme guava-themes-vaccinium
  "A theme inspired by blueberry, huckleberry, cranberry, and bilberry colors."
  :background-mode 'dark
  :family 'guava-themes
  :kind 'color-scheme)

(let* (
       (class '((class color) (min-colors 257)))

       ;; Effective colors
       (vaccinium-black                     "#000000")
       (vaccinium-white                     "#FFFFFF")

       (vaccinium-red                       "#b92e33")
       (vaccinium-pink                      "#cb7cd3")
       (vaccinium-orange                    "#ffa07a")

       ;; (vaccinium-yellow                    "#fde8b9")

       (vaccinium-light-green               "#41aa64")
       (vaccinium-green-forest              "#006e41")

       (vaccinium-blueberry                 "#5582d7")
       (vaccinium-blue                      "#0f5fb4")
       (vaccinium-steel-blue                "#6a7e98")
       (vaccinium-cyan                      "#00c3c3")
       (vaccinium-dark-cyan                 "#007373")

       (vaccinium-purple                    "#6464af")
       (vaccinium-purple-pink               "#aa78cf")

       ;; Harmonic colors
       (vaccinium-complementary-a-0         "#46C8A5")
       (vaccinium-complementary-a-1         "#C84669")

       (vaccinium-tetradic-a-0              "#F5BBAC")
       (vaccinium-tetradic-a-1              "#C2F5AC")
       (vaccinium-tetradic-a-2              "#DFACF5")
       (vaccinium-tetradic-a-3              "#ACE6F5")

       (vaccinium-tetradic-b-0              "#B046CD")
       (vaccinium-tetradic-b-1              "#63CD46")
       (vaccinium-tetradic-b-2              "#CD6C46")
       (vaccinium-tetradic-b-3              "#46A7CD")

       ;; Symbolic colors
       (vaccinium-mode-line                 vaccinium-blueberry)
       (vaccinium-mode-line-inactive        vaccinium-steel-blue)
       (vaccinium-mode-line-modified        vaccinium-tetradic-a-0)

       (vaccinium-fg-1                      "#FFFFFF")
       (vaccinium-fg-2                      "#c3c3c3")
       (vaccinium-bg-1                      "#1c1c26")
       (vaccinium-hl-1                      (guava-themes--add-offsets-to-hex vaccinium-bg-1 15 15 15))
       (vaccinium-hl-2                      (guava-themes--color-interpolation vaccinium-bg-1 vaccinium-mode-line 0.25))
       (vaccinium-shadow                    "#b3b3b3")
       (vaccinium-tooltip                   "#ffffe0")
       (vaccinium-region-1                  "#1c5367")
       (vaccinium-region-2                  "#3755a0")
       (vaccinium-paren                     vaccinium-mode-line)
       (vaccinium-bell                      "#D76955")

       (vaccinium-tab-1                     vaccinium-mode-line)
       (vaccinium-tab-2                     vaccinium-mode-line-inactive)
       (vaccinium-tab-3                     "#566a84")

       (vaccinium-error                     "#FF0000")
       (vaccinium-warning                   "#f6d909")
       (vaccinium-success                   "#1ebe1e")
       (vaccinium-change                    "#1455f1")

       (vaccinium-diff-added                "#5aa05a")
       (vaccinium-diff-removed              "#a05a5a")
       (vaccinium-diff-refine-added         "#007800")
       (vaccinium-diff-refine-removed       "#780000")
       (vaccinium-diff-header               "#5a5a5a")
       (vaccinium-diff-file-header          "#3c3c3c")
       (vaccinium-diff-context              "#828282")
       (vaccinium-smerge-base               "#5A5AA0")

       (vaccinium-fl-comment                vaccinium-green-forest)
       (vaccinium-fl-string                 vaccinium-orange)
       (vaccinium-fl-keyword                vaccinium-light-green)
       (vaccinium-fl-builtin                vaccinium-blueberry)
       (vaccinium-fl-type                   vaccinium-purple)
       (vaccinium-fl-function-name          vaccinium-blue)
       (vaccinium-fl-variable-name          vaccinium-red)
       (vaccinium-fl-constant               vaccinium-pink)
       (vaccinium-fl-warning                vaccinium-warning)
       (vaccinium-fl-punctuation            vaccinium-fg-2)
       (vaccinium-fl-negation-char          vaccinium-purple-pink))

  (custom-theme-set-faces
   'guava-themes-vaccinium

   ;; built-in faces

   ;; default
   `(default ((,class (:foreground ,vaccinium-fg-1 :background ,vaccinium-bg-1))))

   ;; error, warning, success
   `(error ((,class (:foreground ,vaccinium-error :weight bold))))
   `(warning ((,class (:foreground ,vaccinium-warning :weight bold))))
   `(success ((,class (:foreground ,vaccinium-success :weight bold))))

   ;; highlight
   `(highlight ((,class (:background ,vaccinium-hl-1))))

   ;; shadow
   `(shadow ((,class (:foreground ,vaccinium-shadow))))

   ;; tooltip
   `(tooltip ((,class (:weight bold :foreground ,vaccinium-black :background ,vaccinium-tooltip :inherit variable-pitch))))

   ;; region
   `(region ((,class (:background ,vaccinium-region-1 :extend t))))
   `(secondary-selection ((,class (:background ,vaccinium-region-2 :extend t))))

   ;; font-lock
   `(font-lock-comment-face ((,class (:foreground ,vaccinium-fl-comment :weight medium))))
   `(font-lock-string-face ((,class (:foreground ,vaccinium-fl-string :weight medium))))
   `(font-lock-keyword-face ((,class (:foreground ,vaccinium-fl-keyword :weight medium))))
   `(font-lock-builtin-face ((,class (:foreground ,vaccinium-fl-builtin :weight medium))))
   `(font-lock-type-face ((,class (:foreground ,vaccinium-fl-type :weight medium))))
   `(font-lock-function-name-face ((,class (:foreground ,vaccinium-fl-function-name :weight medium))))
   `(font-lock-variable-name-face ((,class (:foreground ,vaccinium-fl-variable-name :weight medium))))
   `(font-lock-constant-face ((,class (:foreground ,vaccinium-fl-constant :weight medium))))
   `(font-lock-warning-face ((,class (:inherit warning))))
   `(font-lock-punctuation-face ((,class (:foreground ,vaccinium-fl-punctuation :weight medium))))
   `(font-lock-negation-char-face ((,class (:foreground ,vaccinium-fl-negation-char :weight medium))))

   ;; cursor
   `(cursor ((,class (:foreground ,vaccinium-white :background ,vaccinium-mode-line))))

   ;; fringe
   `(fringe ((,class (:foreground ,vaccinium-fl-builtin :background ,vaccinium-bg-1))))

   ;; line-number
   `(line-number ((,class (:foreground ,vaccinium-fg-1 :inherit default))))
   `(line-number-current-line ((,class (:foreground ,vaccinium-mode-line :weight bold :inherit (highlight line-number)))))
   `(line-number-minor-tick ((,class (:foreground ,vaccinium-white :background ,vaccinium-tab-2 :inherit line-number))))
   `(line-number-major-tick ((,class (:foreground ,vaccinium-white :background ,vaccinium-tab-3 :inherit line-number))))

   ;; mode-line
   `(mode-line ((,class (:foreground ,vaccinium-white :background ,vaccinium-mode-line
                                               :box ,(if guava-themes-boxed-mode-line
                                                         '(:line-width -1 :style released-button)
                                                       'unspecified)))))
   `(mode-line-inactive ((,class (:background ,vaccinium-mode-line-inactive :inherit mode-line))))
   `(mode-line-emphasis ((,class (:weight bold))))
   `(mode-line-highlight ((,class (:foreground unspecified :background unspecified :box (:line-width 2 :color "grey40" :style released-button)))))

   ;; minibuffer
   `(minibuffer-prompt ((,class (:weight bold :foreground ,vaccinium-mode-line))))

   ;; borders
   `(vertical-border ((,class (:foreground ,vaccinium-mode-line))))

   ;; header-line
   `(header-line ((,class (:background ,vaccinium-tab-1 :inherit mode-line))))
   `(which-func ((,class (:weight bold :foreground ,vaccinium-mode-line-modified))))

   ;; tab-bar
   `(tab-bar ((,class (:foreground ,vaccinium-white :background ,vaccinium-tab-2 :weight bold :inherit mode-line))))
   `(tab-bar-tab ((,class (:foreground ,vaccinium-white :background ,vaccinium-tab-1 :inherit tab-bar))))
   `(tab-bar-tab-inactive ((,class (:foreground ,vaccinium-white :background ,vaccinium-tab-2 :inherit tab-bar-tab))))

   ;; tab-line
   `(tab-line ((,class (:foreground ,vaccinium-white :background ,vaccinium-tab-2 :weight bold :inherit mode-line))))
   `(tab-line-tab ((,class (:foreground ,vaccinium-white :background ,vaccinium-tab-2 :inherit tab-line))))
   `(tab-line-tab-current ((,class (:foreground ,vaccinium-white :background ,vaccinium-tab-1 :inherit tab-line-tab))))
   `(tab-line-tab-inactive ((,class (:foreground ,vaccinium-white :background ,vaccinium-tab-2 :inherit tab-line-tab))))
   `(tab-line-tab-inactive-alternate ((,class (:foreground ,vaccinium-white :background ,vaccinium-tab-3 :inherit tab-line-tab))))
   `(tab-line-tab-modified ((,class (:foreground ,vaccinium-mode-line-modified :weight bold))))
   `(tab-line-tab-special ((,class (:slant italic :weight bold))))
   `(tab-line-highlight ((,class (:foreground unspecified :background unspecified :box (:line-width 2 :style released-button)))))

   ;; parentheses
   `(show-paren-match ((,class (:foreground ,vaccinium-bg-1 :background ,vaccinium-paren))))
   `(show-paren-mismatch ((,class (:background ,vaccinium-error :inherit show-paren-match))))

   ;; trailing whitespaces
   `(trailing-whitespace ((,class (:background ,vaccinium-error))))

   ;; links
   `(link ((,class (:foreground ,vaccinium-cyan :underline t :weight bold))))
   `(link-visited ((,class (:foreground ,vaccinium-dark-cyan :underline t :weight bold))))

   ;; outline
   `(outline-1 ((,class (:foreground ,vaccinium-blue :weight medium))))
   `(outline-2 ((,class (:foreground ,vaccinium-red :weight medium))))
   `(outline-3 ((,class (:foreground ,vaccinium-purple :weight medium))))
   `(outline-4 ((,class (:foreground ,vaccinium-light-green :weight medium))))
   `(outline-5 ((,class (:inherit outline-1))))
   `(outline-6 ((,class (:inherit outline-2))))
   `(outline-7 ((,class (:inherit outline-3))))
   `(outline-8 ((,class (:inherit outline-4))))

   ;; homoglyph, escape-glyph, nobreak-space (C-x 8 RET "FORM FEED") (C-x 8 RET "NO-BREAK SPACE")
   `(homoglyph ((,class (:foreground ,vaccinium-cyan))))
   `(escape-glyph ((,class (:inherit homoglyph))))
   `(nobreak-space ((,class (:box (:line-width (2 . 2)) :inherit homoglyph))))
   `(nobreak-hyphen ((,class (:inherit homoglyph))))

   ;; pulse-highlight-start-face
   ;; M-: (pulse-momentary-highlight-region (point-min) (point-max))
   `(pulse-highlight-start-face ((,class (:background ,vaccinium-cyan))))

   ;; help-key-binding
   `(help-key-binding ((,class (:foreground ,vaccinium-cyan :background "grey19" :box (:line-width (-1 . -1) :color "grey35") :inherit fixed-pitch))))

   ;; diff
   `(diff-added ((,class (:foreground ,vaccinium-white :background ,vaccinium-diff-added :extend t :inherit diff-changed))))
   `(diff-removed ((,class (:foreground ,vaccinium-white :background ,vaccinium-diff-removed :extend t :inherit diff-changed))))
   `(diff-refine-added ((,class (:foreground ,vaccinium-white :background ,vaccinium-diff-refine-added :inherit diff-refine-changed))))
   `(diff-refine-removed ((,class (:foreground ,vaccinium-white :background ,vaccinium-diff-refine-removed :inherit diff-refine-changed))))
   `(diff-header ((,class (:foreground ,vaccinium-white :background ,vaccinium-diff-header :extend t))))
   `(diff-file-header ((,class (:weight bold :foreground ,vaccinium-white :background ,vaccinium-diff-file-header :extend t))))
   `(diff-context ((,class (:foreground ,vaccinium-white :background ,vaccinium-diff-context :extend t))))

   ;; smerge
   `(smerge-lower ((,class (:extend t :inherit diff-added))))
   `(smerge-upper ((,class (:extend t :inherit diff-removed))))
   `(smerge-markers ((,class (:extend t :inherit diff-context))))
   `(smerge-refined-added ((,class (:extend t :inherit diff-refine-added))))
   `(smerge-refined-removed ((,class (:extend t :inherit diff-refine-removed))))
   `(smerge-base ((,class (:foreground ,vaccinium-white :background ,vaccinium-smerge-base :extend t))))

   ;; completions
   `(completions-highlight ((,class (:weight medium :background ,vaccinium-hl-2 :inherit highlight))))
   `(completions-common-part ((,class (:foreground ,vaccinium-warning :weight bold))))
   `(completions-first-difference ((,class (:foreground ,vaccinium-error :weight bold))))

   ;; org-faces
   `(org-todo ((,class (:foreground ,vaccinium-error :weight bold))))
   `(org-done ((,class (:foreground ,vaccinium-success :weight bold))))
   `(org-hide ((,class (:foreground ,vaccinium-bg-1))))
   `(org-table ((,class (:foreground ,vaccinium-blueberry))))
   `(org-table-header ((,class (:inverse-video t :inherit org-table))))
   `(org-date ((,class (:foreground ,vaccinium-purple-pink))))
   `(org-date-selected ((,class (:foreground unspecified :inverse-video t :inherit org-date))))
   `(org-headline-todo ((,class (:foreground ,vaccinium-tetradic-b-2))))
   `(org-headline-done ((,class (:foreground ,vaccinium-tetradic-b-1))))
   `(org-document-title ((,class (:inherit font-lock-keyword-face))))
   `(org-document-info-keyword ((,class (:inherit shadow))))
   `(org-meta-line ((,class (:inherit font-lock-comment-face))))
   `(org-ellipsis ((,class (:foreground unspecified :underline nil))))

   ;; window-divider
   `(window-divider ((,class (:foreground ,vaccinium-tab-3))))
   `(window-divider-first-pixel ((,class (:inherit window-divider))))
   `(window-divider-last-pixel ((,class (:inherit window-divider))))

   ;; isearch (use "M-x isearch-forward-regexp foo-\([0-9]+\)\([a-z]+\)\([0-9]+\)" to check the group faces)
   `(isearch ((,class (:foreground ,vaccinium-white :background ,vaccinium-tetradic-b-2))))
   `(isearch-fail ((,class (:foreground ,vaccinium-white :background ,vaccinium-error))))
   `(lazy-highlight ((,class (:foreground ,vaccinium-white :background ,vaccinium-tetradic-b-3))))
   `(isearch-group-1 ((,class (:foreground ,vaccinium-white :background ,vaccinium-tetradic-b-0))))
   `(isearch-group-2 ((,class (:foreground ,vaccinium-white :background ,vaccinium-tetradic-b-1))))

   ;; replace (use "M-x occur" to check the match face)
   `(query-replace ((,class (:inherit isearch))))
   `(match ((,class (:inherit lazy-highlight))))

   ;; re-builder
   `(reb-match-0 ((,class (:background ,vaccinium-tetradic-b-0 :foreground ,vaccinium-white))))
   `(reb-match-1 ((,class (:background ,vaccinium-tetradic-b-1 :foreground ,vaccinium-white))))
   `(reb-match-2 ((,class (:background ,vaccinium-tetradic-b-2 :foreground ,vaccinium-white))))
   `(reb-match-3 ((,class (:background ,vaccinium-tetradic-b-3 :foreground ,vaccinium-white))))

   ;; custom
   ;; (progn (setopt custom-raised-buttons nil) (setq mouse-highlight t))
   `(custom-button ((,class (:foreground ,vaccinium-white :background ,vaccinium-mode-line :box (:line-width 2 :style released-button)))))
   `(custom-button-pressed ((,class (:foreground ,vaccinium-white :background ,vaccinium-mode-line :box (:line-width 2 :style pressed-button)))))
   `(custom-button-mouse ((,class (:foreground ,vaccinium-white :background ,vaccinium-tab-3 :box (:line-width 2 :style released-button)))))
   `(custom-button-unraised ((,class (:foreground ,vaccinium-mode-line :inherit underline))))
   `(custom-button-pressed-unraised ((,class (:foreground ,vaccinium-bell :inherit custom-button-unraised))))
   `(custom-comment ((,class (:background ,vaccinium-tab-3))))
   `(custom-variable-tag ((,class (:weight bold :foreground ,vaccinium-tab-2))))
   `(custom-group-tag ((,class (:height 1.2 :inherit (custom-variable-tag variable-pitch)))))
   `(custom-state ((,class (:foreground ,vaccinium-fl-keyword))))

   ;; widget
   `(widget-field ((,class (:background ,vaccinium-tab-3 :box (:line-width (1 . -1) :color "gray46") :extend t))))
   `(widget-single-line-field ((,class (:background ,vaccinium-tab-3))))

   ;; package
   `(package-status-dependency ((,class (:inherit (font-lock-string-face)))))
   `(package-mark-install-line ((,class (:foreground ,vaccinium-success :background ,vaccinium-hl-2 :extend t))))
   `(package-mark-delete-line ((,class (:foreground ,vaccinium-error :background ,vaccinium-hl-2 :extend t))))

   ;; icomplete
   `(icomplete-first-match ((,class (:foreground ,vaccinium-mode-line :inherit bold))))
   `(icomplete-selected-match ((,class (:weight medium :background ,vaccinium-hl-2 :extend t :inherit highlight))))

   ;; bookmark
   `(bookmark-face ((,class (:foreground ,vaccinium-mode-line :distant-foreground unspecified))))
   `(bookmark-menu-bookmark ((,class (:weight bold :inherit bookmark-face))))

   ;; flymake
   `(flymake-note ((,class (:underline (:style wave :color ,vaccinium-success)))))
   `(flymake-warning ((,class (:underline (:style wave :color ,vaccinium-warning)))))
   `(flymake-error ((,class (:underline (:style wave :color ,vaccinium-error)))))

   ;; eww
   `(eww-valid-certificate ((,class (:weight bold :foreground ,vaccinium-success))))
   `(eww-invalid-certificate ((,class (:weight bold :foreground ,vaccinium-error))))
   ;; Example of eww-form-text: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-text ((,class (:foreground ,vaccinium-fg-1 :background ,vaccinium-tab-3 :box (:line-width 1)))))
   ;; Example of eww-form-file: https://html.com/input-type-file/
   `(eww-form-file ((,class (:foreground ,vaccinium-fg-1 :background ,vaccinium-tab-2 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-select: http://savannah.gnu.org/projects/emacs/
   ;; Example of eww-form-select: https://git.kernel.org/pub/scm/editors/uemacs/uemacs.git/
   `(eww-form-select ((,class (:foreground ,vaccinium-fg-1 :background ,vaccinium-tab-1 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-submit: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-submit ((,class (:foreground ,vaccinium-fg-1 :background ,vaccinium-tab-2 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-checkbox: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-checkbox ((,class (:foreground ,vaccinium-fg-1 :background ,vaccinium-tab-1 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-textarea: https://en.wikipedia.org/w/index.php?title=Main_Page&action=edit
   `(eww-form-textarea ((,class (:foreground ,vaccinium-fg-1 :background ,vaccinium-tab-3 :box (:line-width 1 :color ,vaccinium-tab-1)))))


   ;; third-party packages

   ;; guava-themes
   `(guava-themes-visible-bell ((,class (:foreground ,vaccinium-white :background ,vaccinium-bell))))

   ;; diff-hl
   `(diff-hl-change ((,class (:foreground ,vaccinium-shadow :background ,vaccinium-change))))
   `(diff-hl-insert ((,class (:foreground ,vaccinium-shadow :background ,vaccinium-success))))
   `(diff-hl-delete ((,class (:foreground ,vaccinium-shadow :background ,vaccinium-error))))

   ;; elfeed
   `(elfeed-search-tag-face ((,class (:foreground ,vaccinium-purple))))
   `(elfeed-search-date-face ((,class (:foreground ,vaccinium-steel-blue))))
   `(elfeed-search-feed-face ((,class (:foreground ,vaccinium-blueberry))))
   `(elfeed-search-title-face ((,class (:foreground ,vaccinium-orange))))
   `(elfeed-search-unread-title-face ((,class (:weight bold :foreground ,vaccinium-light-green))))
   `(elfeed-search-filter-face ((,class (:weight bold :foreground ,vaccinium-tetradic-a-1))))
   `(elfeed-search-last-update-face ((,class (:weight bold :foreground ,vaccinium-tetradic-a-1))))
   `(elfeed-search-unread-count-face ((,class (:weight bold :foreground ,vaccinium-tetradic-a-1))))

   `(elfeed-show-header-face ((,class (:inherit elfeed-search-date-face))))
   `(elfeed-show-author-face ((,class (:inherit elfeed-search-unread-title-face))))
   `(elfeed-show-title-face ((,class (:inherit elfeed-search-unread-title-face))))
   `(elfeed-show-date-face ((,class (:inherit elfeed-search-feed-face))))
   `(elfeed-show-feed-face ((,class (:inherit elfeed-search-feed-face))))
   `(elfeed-show-tags-face ((,class (:inherit elfeed-search-tag-face))))

   `(elfeed-log-info-level-face ((,class (:foreground ,vaccinium-success))))
   `(elfeed-log-debug-level-face ((,class (:foreground ,vaccinium-change))))
   `(elfeed-log-warn-level-face ((,class (:foreground ,vaccinium-warning))))
   `(elfeed-log-error-level-face ((,class (:foreground ,vaccinium-error))))

   ;; doom-modeline
   ;; doom-modeline-buffer-file-name-style
   `(doom-modeline-project-name ((,class (:foreground ,vaccinium-tetradic-a-3 :inherit (doom-modeline bold italic)))))
   `(doom-modeline-project-dir ((,class (:foreground ,vaccinium-tetradic-a-3 :inherit (doom-modeline bold)))))
   `(doom-modeline-project-root-dir ((,class (:foreground ,vaccinium-tetradic-a-2 :inherit (doom-modeline bold)))))
   `(doom-modeline-project-parent-dir ((,class (:foreground ,vaccinium-tetradic-a-2 :inherit (doom-modeline bold)))))
   `(doom-modeline-buffer-minor-mode ((,class (:foreground ,vaccinium-tetradic-a-1 :inherit (doom-modeline)))))
   `(doom-modeline-buffer-modified ((,class (:foreground ,vaccinium-tetradic-a-0 :inherit (doom-modeline warning bold)))))
   `(doom-modeline-overwrite ((,class (:foreground ,vaccinium-tetradic-a-2 :inherit (doom-modeline-urgent)))))

   ;; vertico
   `(vertico-current ((,class (:weight medium :background ,vaccinium-hl-2 :extend t :inherit highlight))))

   ;; corfu
   `(corfu-default ((,class (:foreground ,vaccinium-fg-1 :background ,vaccinium-bg-1))))
   `(corfu-current ((,class (:weight medium :background ,vaccinium-hl-2 :extend t :inherit highlight))))
   `(corfu-bar ((,class (:background ,vaccinium-shadow))))
   `(corfu-border ((,class (:background ,vaccinium-shadow))))

   ;; orderless
   `(orderless-match-face-0 ((,class (:foreground ,vaccinium-tetradic-b-0 :weight bold))))
   `(orderless-match-face-1 ((,class (:foreground ,vaccinium-tetradic-b-1 :weight bold))))
   `(orderless-match-face-2 ((,class (:foreground ,vaccinium-tetradic-b-2 :weight bold))))
   `(orderless-match-face-3 ((,class (:foreground ,vaccinium-tetradic-b-3 :weight bold))))

   ;; prescient (vertico-prescient-enable-filtering, corfu-prescient-enable-filtering)
   `(prescient-primary-highlight ((,class (:foreground ,vaccinium-complementary-a-0 :weight bold))))
   `(prescient-secondary-highlight ((,class (:foreground ,vaccinium-complementary-a-1 :underline t :weight bold))))

   ;; envrc
   `(envrc-mode-line-error-face ((,class (:inherit error))))
   `(envrc-mode-line-denied-face ((,class (:inherit warning))))
   `(envrc-mode-line-on-face ((,class (:inherit success))))
   `(envrc-mode-line-none-face ((,class (:inherit warning))))
   `(envrc-mode-line-running-face ((,class (:inherit warning))))

   ;; devdocs
   `(devdocs-code-block ((,class (:weight bold :background ,vaccinium-hl-1 :extend t))))

   ;; pdf-tools
   `(pdf-view-region ((,class (:foreground ,vaccinium-white :background ,vaccinium-tetradic-b-3 :inherit region))))

   ;; idle-highlight
   `(idle-highlight ((,class (:foreground ,vaccinium-white :background ,vaccinium-hl-2 :inherit region))))

   ;; keycast
   `(keycast-command ((,class (:weight bold))))
   `(keycast-key ((,class (:foreground ,vaccinium-white :background ,vaccinium-tab-3 :box (:line-width -3 :style released-button) :inherit fixed-pitch))))

   ;; nerd-icons
   ;; nerd-icons-completion
   `(nerd-icons-completion-dir-face ((,class (:foreground unspecified :inherit font-lock-function-name-face))))))

(provide-theme 'guava-themes-vaccinium)

;; Local Variables:
;; no-byte-compile: t
;; End:

;;; guava-themes-vaccinium-theme.el ends here
