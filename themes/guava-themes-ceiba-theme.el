;;; guava-themes-ceiba-theme.el --- A theme inspired by the ceiba tree colors -*- lexical-binding: t; -*-

;; Copyright (C) 2025-2026

;; Author: Geralld Borbón <geralldborbon@gmail.com>
;; Created: Jan 21, 2026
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
;; A theme inspired by the ceiba tree colors.
;;
;;; Code:

(require 'guava-themes)

(deftheme guava-themes-ceiba
  "A theme inspired by the ceiba tree colors."
  :background-mode 'light
  :family 'guava-themes
  :kind 'color-scheme)

(let* (
       (class '((class color) (min-colors 257)))

       ;; Effective colors
       (ceiba-black                     "#000000")
       (ceiba-white                     "#FFFFFF")

       (ceiba-light-green               "#64786e")
       (ceiba-green                     "#5b6452")
       (ceiba-deep-green                "#2b5535")
       (ceiba-green-forest              "#006441")
       (ceiba-green-blue                "#11645a")

       (ceiba-light-orange              "#f1a147")
       (ceiba-orange                    "#ca6f39")
       (ceiba-deep-orange               "#a85639")

       (ceiba-blue                      "#2327dc")
       (ceiba-alt-blue                  "#2268a7")
       (ceiba-cyan                      "#008787")
       (ceiba-dark-cyan                 "#005f5f")

       (ceiba-light-purple              "#bec8ff")
       (ceiba-purple                    "#4e466d")
       (ceiba-purple-red                "#762362")

       (ceiba-brown                     "#6d4b30")
       (ceiba-alt-brown                 "#826e51")
       (ceiba-brown-wood                "#53453d")

       ;; Harmonic colors
       (ceiba-complementary-a-0         "#4680DE")
       (ceiba-complementary-a-1         "#DE4680")

       (ceiba-tetradic-a-0              "#aa98aa")
       (ceiba-tetradic-a-1              "#AAA198")
       (ceiba-tetradic-a-2              "#98AA98")
       (ceiba-tetradic-a-3              "#98A1AA")

       (ceiba-tetradic-b-0              "#803C96")
       (ceiba-tetradic-b-1              "#53963C")
       (ceiba-tetradic-b-2              "#96533C")
       (ceiba-tetradic-b-3              "#3C8096")

       ;; Symbolic colors
       (ceiba-mode-line                 ceiba-green)
       (ceiba-mode-line-inactive        ceiba-alt-brown)
       (ceiba-mode-line-modified        ceiba-tetradic-a-0)

       (ceiba-fg-1                      "#000000")
       (ceiba-fg-2                      "#3c3c3c")
       (ceiba-bg-1                      "#bab49e")
       (ceiba-hl-1                      (guava-themes--add-offsets-to-hex ceiba-bg-1 -20 -20 -20))
       (ceiba-hl-2                      (guava-themes--color-interpolation ceiba-bg-1 ceiba-mode-line 0.25))
       (ceiba-shadow                    "#7f7f7f")
       (ceiba-tooltip                   "#ffffe0")
       (ceiba-region-1                  "#a08c6e")
       (ceiba-region-2                  "#798585")
       (ceiba-paren                     ceiba-mode-line)
       (ceiba-bell                      "#786678")

       (ceiba-tab-1                     ceiba-mode-line)
       (ceiba-tab-2                     ceiba-mode-line-inactive)
       (ceiba-tab-3                     "#a08c6e")

       (ceiba-error                     "#ff0000")
       (ceiba-warning                   "#f6c911")
       (ceiba-success                   "#1ea01e")
       (ceiba-change                    "#2327dc")

       (ceiba-diff-added                "#c8f0c8")
       (ceiba-diff-removed              "#f0c8c8")
       (ceiba-diff-refine-added         "#78f078")
       (ceiba-diff-refine-removed       "#f07878")
       (ceiba-diff-header               "#b4b4b4")
       (ceiba-diff-file-header          "#8c8c8c")
       (ceiba-diff-context              "#dcdcdc")
       (ceiba-smerge-base               "#C8C8F0")

       (ceiba-fl-comment                ceiba-deep-green)
       (ceiba-fl-string                 ceiba-brown)
       (ceiba-fl-keyword                ceiba-purple)
       (ceiba-fl-builtin                ceiba-green)
       (ceiba-fl-type                   ceiba-green-blue)
       (ceiba-fl-function-name          ceiba-brown-wood)
       (ceiba-fl-variable-name          ceiba-alt-blue)
       (ceiba-fl-constant               ceiba-deep-orange)
       (ceiba-fl-warning                ceiba-warning)
       (ceiba-fl-punctuation            ceiba-fg-2)
       (ceiba-fl-negation-char          ceiba-orange))

  (custom-theme-set-faces
   'guava-themes-ceiba

   ;; built-in faces

   ;; default
   `(default ((,class (:foreground ,ceiba-fg-1 :background ,ceiba-bg-1))))

   ;; error, warning, success
   `(error ((,class (:foreground ,ceiba-error :weight bold))))
   `(warning ((,class (:foreground ,ceiba-warning :weight bold))))
   `(success ((,class (:foreground ,ceiba-success :weight bold))))

   ;; highlight
   `(highlight ((,class (:background ,ceiba-hl-1))))

   ;; shadow
   `(shadow ((,class (:foreground ,ceiba-shadow))))

   ;; tooltip
   `(tooltip ((,class (:weight bold :foreground ,ceiba-black :background ,ceiba-tooltip :inherit variable-pitch))))

   ;; region
   `(region ((,class (:background ,ceiba-region-1 :extend t))))
   `(secondary-selection ((,class (:background ,ceiba-region-2 :extend t))))

   ;; font-lock
   `(font-lock-comment-face ((,class (:foreground ,ceiba-fl-comment :weight medium))))
   `(font-lock-string-face ((,class (:foreground ,ceiba-fl-string :weight medium))))
   `(font-lock-keyword-face ((,class (:foreground ,ceiba-fl-keyword :weight medium))))
   `(font-lock-builtin-face ((,class (:foreground ,ceiba-fl-builtin :weight medium))))
   `(font-lock-type-face ((,class (:foreground ,ceiba-fl-type :weight medium))))
   `(font-lock-function-name-face ((,class (:foreground ,ceiba-fl-function-name :weight medium))))
   `(font-lock-variable-name-face ((,class (:foreground ,ceiba-fl-variable-name :weight medium))))
   `(font-lock-constant-face ((,class (:foreground ,ceiba-fl-constant :weight medium))))
   `(font-lock-warning-face ((,class (:inherit warning))))
   `(font-lock-punctuation-face ((,class (:foreground ,ceiba-fl-punctuation :weight medium))))
   `(font-lock-negation-char-face ((,class (:foreground ,ceiba-fl-negation-char :weight medium))))

   ;; cursor
   `(cursor ((,class (:foreground ,ceiba-white :background ,ceiba-mode-line))))

   ;; fringe
   `(fringe ((,class (:foreground ,ceiba-fl-builtin :background ,ceiba-bg-1))))

   ;; line-number
   `(line-number ((,class (:foreground ,ceiba-fg-1 :inherit default))))
   `(line-number-current-line ((,class (:foreground ,ceiba-mode-line :weight bold :inherit (highlight line-number)))))
   `(line-number-minor-tick ((,class (:foreground ,ceiba-white :background ,ceiba-tab-2 :inherit line-number))))
   `(line-number-major-tick ((,class (:foreground ,ceiba-white :background ,ceiba-tab-3 :inherit line-number))))

   ;; mode-line
   `(mode-line ((,class (:foreground ,ceiba-white :background ,ceiba-mode-line
                                           :box ,(if guava-themes-boxed-mode-line
                                                     '(:line-width -1 :style released-button)
                                                   'unspecified)))))
   `(mode-line-inactive ((,class (:background ,ceiba-mode-line-inactive :inherit mode-line))))
   `(mode-line-emphasis ((,class (:weight bold))))
   `(mode-line-highlight ((,class (:foreground unspecified :background unspecified :box (:line-width 2 :color "grey40" :style released-button)))))

   ;; minibuffer
   `(minibuffer-prompt ((,class (:weight bold :foreground ,ceiba-mode-line))))

   ;; borders
   `(vertical-border ((,class (:foreground ,ceiba-mode-line))))

   ;; header-line
   `(header-line ((,class (:background ,ceiba-tab-1 :inherit mode-line))))
   `(which-func ((,class (:weight bold :foreground ,ceiba-mode-line-modified))))

   ;; tab-bar
   `(tab-bar ((,class (:foreground ,ceiba-white :background ,ceiba-tab-2 :weight bold :inherit mode-line))))
   `(tab-bar-tab ((,class (:foreground ,ceiba-white :background ,ceiba-tab-1 :inherit tab-bar))))
   `(tab-bar-tab-inactive ((,class (:foreground ,ceiba-white :background ,ceiba-tab-2 :inherit tab-bar-tab))))

   ;; tab-line
   `(tab-line ((,class (:foreground ,ceiba-white :background ,ceiba-tab-2 :weight bold :inherit mode-line))))
   `(tab-line-tab ((,class (:foreground ,ceiba-white :background ,ceiba-tab-2 :inherit tab-line))))
   `(tab-line-tab-current ((,class (:foreground ,ceiba-white :background ,ceiba-tab-1 :inherit tab-line-tab))))
   `(tab-line-tab-inactive ((,class (:foreground ,ceiba-white :background ,ceiba-tab-2 :inherit tab-line-tab))))
   `(tab-line-tab-inactive-alternate ((,class (:foreground ,ceiba-white :background ,ceiba-tab-3 :inherit tab-line-tab))))
   `(tab-line-tab-modified ((,class (:foreground ,ceiba-mode-line-modified :weight bold))))
   `(tab-line-tab-special ((,class (:slant italic :weight bold))))
   `(tab-line-highlight ((,class (:foreground unspecified :background unspecified :box (:line-width 2 :style released-button)))))

   ;; parentheses
   `(show-paren-match ((,class (:foreground ,ceiba-bg-1 :background ,ceiba-paren))))
   `(show-paren-mismatch ((,class (:background ,ceiba-error :inherit show-paren-match))))

   ;; trailing whitespaces
   `(trailing-whitespace ((,class (:background ,ceiba-error))))

   ;; links
   `(link ((,class (:foreground ,ceiba-cyan :underline t :weight bold))))
   `(link-visited ((,class (:foreground ,ceiba-dark-cyan :underline t :weight bold))))

   ;; outline
   `(outline-1 ((,class (:foreground ,ceiba-alt-blue :weight medium))))
   `(outline-2 ((,class (:foreground ,ceiba-purple-red :weight medium))))
   `(outline-3 ((,class (:foreground ,ceiba-green-blue :weight medium))))
   `(outline-4 ((,class (:foreground ,ceiba-purple :weight medium))))
   `(outline-5 ((,class (:inherit outline-1))))
   `(outline-6 ((,class (:inherit outline-2))))
   `(outline-7 ((,class (:inherit outline-3))))
   `(outline-8 ((,class (:inherit outline-4))))

   ;; homoglyph, escape-glyph, nobreak-space (C-x 8 RET "FORM FEED") (C-x 8 RET "NO-BREAK SPACE")
   `(homoglyph ((,class (:foreground ,ceiba-cyan))))
   `(escape-glyph ((,class (:inherit homoglyph))))
   `(nobreak-space ((,class (:box (:line-width (2 . 2)) :inherit homoglyph))))
   `(nobreak-hyphen ((,class (:inherit homoglyph))))

   ;; pulse-highlight-start-face
   ;; M-: (pulse-momentary-highlight-region (point-min) (point-max))
   `(pulse-highlight-start-face ((,class (:background ,ceiba-cyan))))

   ;; help-key-binding
   `(help-key-binding ((,class (:foreground ,ceiba-dark-cyan :background "grey96" :box (:line-width (-1 . -1) :color "grey80") :inherit fixed-pitch))))

   ;; diff
   `(diff-added ((,class (:foreground ,ceiba-black :background ,ceiba-diff-added :extend t :inherit diff-changed))))
   `(diff-removed ((,class (:foreground ,ceiba-black :background ,ceiba-diff-removed :extend t :inherit diff-changed))))
   `(diff-refine-added ((,class (:foreground ,ceiba-black :background ,ceiba-diff-refine-added :inherit diff-refine-changed))))
   `(diff-refine-removed ((,class (:foreground ,ceiba-black :background ,ceiba-diff-refine-removed :inherit diff-refine-changed))))
   `(diff-header ((,class (:foreground ,ceiba-black :background ,ceiba-diff-header :extend t))))
   `(diff-file-header ((,class (:weight bold :foreground ,ceiba-black :background ,ceiba-diff-file-header :extend t))))
   `(diff-context ((,class (:foreground ,ceiba-black :background ,ceiba-diff-context :extend t))))

   ;; smerge
   `(smerge-lower ((,class (:extend t :inherit diff-added))))
   `(smerge-upper ((,class (:extend t :inherit diff-removed))))
   `(smerge-markers ((,class (:extend t :inherit diff-context))))
   `(smerge-refined-added ((,class (:extend t :inherit diff-refine-added))))
   `(smerge-refined-removed ((,class (:extend t :inherit diff-refine-removed))))
   `(smerge-base ((,class (:foreground ,ceiba-black :background ,ceiba-smerge-base :extend t))))

   ;; completions
   `(completions-highlight ((,class (:weight medium :background ,ceiba-hl-2 :inherit highlight))))
   `(completions-common-part ((,class (:foreground ,ceiba-change :weight bold))))
   `(completions-first-difference ((,class (:foreground ,ceiba-error :weight bold))))

   ;; org-faces
   `(org-todo ((,class (:foreground ,ceiba-error :weight bold))))
   `(org-done ((,class (:foreground ,ceiba-success :weight bold))))
   `(org-hide ((,class (:foreground ,ceiba-bg-1))))
   `(org-table ((,class (:foreground ,ceiba-brown-wood))))
   `(org-table-header ((,class (:inverse-video t :inherit org-table))))
   `(org-date ((,class (:foreground ,ceiba-orange))))
   `(org-date-selected ((,class (:foreground unspecified :inverse-video t :inherit org-date))))
   `(org-headline-todo ((,class (:foreground ,ceiba-tetradic-b-2))))
   `(org-headline-done ((,class (:foreground ,ceiba-tetradic-b-1))))
   `(org-document-title ((,class (:inherit font-lock-keyword-face))))
   `(org-document-info-keyword ((,class (:inherit shadow))))
   `(org-meta-line ((,class (:inherit font-lock-comment-face))))
   `(org-ellipsis ((,class (:foreground unspecified :underline nil))))

   ;; window-divider
   `(window-divider ((,class (:foreground ,ceiba-tab-3))))
   `(window-divider-first-pixel ((,class (:inherit window-divider))))
   `(window-divider-last-pixel ((,class (:inherit window-divider))))

   ;; isearch (use "M-x isearch-forward-regexp foo-\([0-9]+\)\([a-z]+\)\([0-9]+\)" to check the group faces)
   `(isearch ((,class (:foreground ,ceiba-white :background ,ceiba-tetradic-b-2))))
   `(isearch-fail ((,class (:foreground ,ceiba-white :background ,ceiba-error))))
   `(lazy-highlight ((,class (:foreground ,ceiba-white :background ,ceiba-tetradic-b-3))))
   `(isearch-group-1 ((,class (:foreground ,ceiba-white :background ,ceiba-tetradic-b-0))))
   `(isearch-group-2 ((,class (:foreground ,ceiba-white :background ,ceiba-tetradic-b-1))))

   ;; replace (use "M-x occur" to check the match face)
   `(query-replace ((,class (:inherit isearch))))
   `(match ((,class (:inherit lazy-highlight))))

   ;; re-builder
   `(reb-match-0 ((,class (:background ,ceiba-tetradic-b-0 :foreground ,ceiba-white))))
   `(reb-match-1 ((,class (:background ,ceiba-tetradic-b-1 :foreground ,ceiba-white))))
   `(reb-match-2 ((,class (:background ,ceiba-tetradic-b-2 :foreground ,ceiba-white))))
   `(reb-match-3 ((,class (:background ,ceiba-tetradic-b-3 :foreground ,ceiba-white))))

   ;; custom
   ;; (progn (setopt custom-raised-buttons nil) (setq mouse-highlight t))
   `(custom-button ((,class (:foreground ,ceiba-white :background ,ceiba-mode-line :box (:line-width 2 :style released-button)))))
   `(custom-button-pressed ((,class (:foreground ,ceiba-white :background ,ceiba-mode-line :box (:line-width 2 :style pressed-button)))))
   `(custom-button-mouse ((,class (:foreground ,ceiba-white :background ,ceiba-tab-3 :box (:line-width 2 :style released-button)))))
   `(custom-button-unraised ((,class (:foreground ,ceiba-mode-line :inherit underline))))
   `(custom-button-pressed-unraised ((,class (:foreground ,ceiba-bell :inherit custom-button-unraised))))
   `(custom-comment ((,class (:background ,ceiba-tab-3))))
   `(custom-variable-tag ((,class (:weight bold :foreground ,ceiba-tab-2))))
   `(custom-group-tag ((,class (:height 1.2 :inherit (custom-variable-tag variable-pitch)))))
   `(custom-state ((,class (:foreground ,ceiba-fl-keyword))))

   ;; widget
   `(widget-field ((,class (:background ,ceiba-tab-3 :box (:line-width (1 . -1) :color "gray46") :extend t))))
   `(widget-single-line-field ((,class (:background ,ceiba-tab-3))))

   ;; package
   `(package-status-dependency ((,class (:inherit (font-lock-string-face)))))
   `(package-mark-install-line ((,class (:foreground ,ceiba-success :background ,ceiba-hl-2 :extend t))))
   `(package-mark-delete-line ((,class (:foreground ,ceiba-error :background ,ceiba-hl-2 :extend t))))

   ;; icomplete
   `(icomplete-first-match ((,class (:foreground ,ceiba-mode-line :inherit bold))))
   `(icomplete-selected-match ((,class (:weight medium :background ,ceiba-hl-2 :extend t :inherit highlight))))

   ;; bookmark
   `(bookmark-face ((,class (:foreground ,ceiba-mode-line :distant-foreground unspecified))))
   `(bookmark-menu-bookmark ((,class (:weight bold :inherit bookmark-face))))

   ;; flymake
   `(flymake-note ((,class (:underline (:style wave :color ,ceiba-success)))))
   `(flymake-warning ((,class (:underline (:style wave :color ,ceiba-warning)))))
   `(flymake-error ((,class (:underline (:style wave :color ,ceiba-error)))))

   ;; eww
   `(eww-valid-certificate ((,class (:weight bold :foreground ,ceiba-success))))
   `(eww-invalid-certificate ((,class (:weight bold :foreground ,ceiba-error))))
   ;; Example of eww-form-text: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-text ((,class (:foreground ,ceiba-fg-1 :background ,ceiba-tab-3 :box (:line-width 1)))))
   ;; Example of eww-form-file: https://html.com/input-type-file/
   `(eww-form-file ((,class (:foreground ,ceiba-fg-1 :background ,ceiba-tab-2 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-select: http://savannah.gnu.org/projects/emacs/
   ;; Example of eww-form-select: https://git.kernel.org/pub/scm/editors/uemacs/uemacs.git/
   `(eww-form-select ((,class (:foreground ,ceiba-fg-1 :background ,ceiba-tab-1 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-submit: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-submit ((,class (:foreground ,ceiba-fg-1 :background ,ceiba-tab-2 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-checkbox: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-checkbox ((,class (:foreground ,ceiba-fg-1 :background ,ceiba-tab-1 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-textarea: https://en.wikipedia.org/w/index.php?title=Main_Page&action=edit
   `(eww-form-textarea ((,class (:foreground ,ceiba-fg-1 :background ,ceiba-tab-3 :box (:line-width 1 :color ,ceiba-tab-1)))))


   ;; third-party packages

   ;; guava-themes
   `(guava-themes-visible-bell ((,class (:foreground ,ceiba-white :background ,ceiba-bell))))

   ;; diff-hl
   `(diff-hl-change ((,class (:foreground ,ceiba-shadow :background ,ceiba-change))))
   `(diff-hl-insert ((,class (:foreground ,ceiba-shadow :background ,ceiba-success))))
   `(diff-hl-delete ((,class (:foreground ,ceiba-shadow :background ,ceiba-error))))

   ;; elfeed
   `(elfeed-search-tag-face ((,class (:foreground ,ceiba-alt-blue))))
   `(elfeed-search-date-face ((,class (:foreground ,ceiba-brown-wood))))
   `(elfeed-search-feed-face ((,class (:foreground ,ceiba-green-blue))))
   `(elfeed-search-title-face ((,class (:foreground ,ceiba-light-green))))
   `(elfeed-search-unread-title-face ((,class (:weight bold :foreground ,ceiba-deep-green))))
   `(elfeed-search-filter-face ((,class (:weight bold :foreground ,ceiba-tetradic-a-1))))
   `(elfeed-search-last-update-face ((,class (:weight bold :foreground ,ceiba-tetradic-a-1))))
   `(elfeed-search-unread-count-face ((,class (:weight bold :foreground ,ceiba-tetradic-a-1))))

   `(elfeed-show-header-face ((,class (:inherit elfeed-search-date-face))))
   `(elfeed-show-author-face ((,class (:inherit elfeed-search-unread-title-face))))
   `(elfeed-show-title-face ((,class (:inherit elfeed-search-unread-title-face))))
   `(elfeed-show-date-face ((,class (:inherit elfeed-search-feed-face))))
   `(elfeed-show-feed-face ((,class (:inherit elfeed-search-feed-face))))
   `(elfeed-show-tags-face ((,class (:inherit elfeed-search-tag-face))))

   `(elfeed-log-info-level-face ((,class (:foreground ,ceiba-success))))
   `(elfeed-log-debug-level-face ((,class (:foreground ,ceiba-change))))
   `(elfeed-log-warn-level-face ((,class (:foreground ,ceiba-warning))))
   `(elfeed-log-error-level-face ((,class (:foreground ,ceiba-error))))

   ;; doom-modeline
   ;; doom-modeline-buffer-file-name-style
   `(doom-modeline-project-name ((,class (:foreground ,ceiba-tetradic-a-3 :inherit (doom-modeline bold italic)))))
   `(doom-modeline-project-dir ((,class (:foreground ,ceiba-tetradic-a-3 :inherit (doom-modeline bold)))))
   `(doom-modeline-project-root-dir ((,class (:foreground ,ceiba-tetradic-a-2 :inherit (doom-modeline bold)))))
   `(doom-modeline-project-parent-dir ((,class (:foreground ,ceiba-tetradic-a-2 :inherit (doom-modeline bold)))))
   `(doom-modeline-buffer-minor-mode ((,class (:foreground ,ceiba-tetradic-a-1 :inherit (doom-modeline)))))
   `(doom-modeline-buffer-modified ((,class (:foreground ,ceiba-tetradic-a-0 :inherit (doom-modeline warning bold)))))
   `(doom-modeline-overwrite ((,class (:foreground ,ceiba-tetradic-a-2 :inherit (doom-modeline-urgent)))))

   ;; vertico
   `(vertico-current ((,class (:weight medium :background ,ceiba-hl-2 :extend t :inherit highlight))))

   ;; corfu
   `(corfu-default ((,class (:foreground ,ceiba-fg-1 :background ,ceiba-bg-1))))
   `(corfu-current ((,class (:weight medium :background ,ceiba-hl-2 :extend t :inherit highlight))))
   `(corfu-bar ((,class (:background ,ceiba-shadow))))
   `(corfu-border ((,class (:background ,ceiba-shadow))))

   ;; orderless
   `(orderless-match-face-0 ((,class (:foreground ,ceiba-tetradic-b-0 :weight bold))))
   `(orderless-match-face-1 ((,class (:foreground ,ceiba-tetradic-b-1 :weight bold))))
   `(orderless-match-face-2 ((,class (:foreground ,ceiba-tetradic-b-2 :weight bold))))
   `(orderless-match-face-3 ((,class (:foreground ,ceiba-tetradic-b-3 :weight bold))))

   ;; prescient (vertico-prescient-enable-filtering, corfu-prescient-enable-filtering)
   `(prescient-primary-highlight ((,class (:foreground ,ceiba-complementary-a-0 :weight bold))))
   `(prescient-secondary-highlight ((,class (:foreground ,ceiba-complementary-a-1 :underline t :weight bold))))

   ;; envrc
   `(envrc-mode-line-error-face ((,class (:inherit error))))
   `(envrc-mode-line-denied-face ((,class (:inherit warning))))
   `(envrc-mode-line-on-face ((,class (:inherit success))))
   `(envrc-mode-line-none-face ((,class (:inherit warning))))
   `(envrc-mode-line-running-face ((,class (:inherit warning))))

   ;; devdocs
   `(devdocs-code-block ((,class (:weight bold :background ,ceiba-hl-1 :extend t))))

   ;; pdf-tools
   `(pdf-view-region ((,class (:foreground ,ceiba-white :background ,ceiba-tetradic-b-3 :inherit region))))

   ;; idle-highlight
   `(idle-highlight ((,class (:foreground ,ceiba-fg-1 :background ,ceiba-hl-2 :inherit region))))

   ;; keycast
   `(keycast-command ((,class (:weight bold))))
   `(keycast-key ((,class (:foreground ,ceiba-white :background ,ceiba-tab-3 :box (:line-width -3 :style released-button) :inherit fixed-pitch))))

   ;; nerd-icons
   ;; nerd-icons-completion
   `(nerd-icons-completion-dir-face ((,class (:foreground unspecified :inherit font-lock-function-name-face))))))

(provide-theme 'guava-themes-ceiba)

;; Local Variables:
;; no-byte-compile: t
;; End:

;;; guava-themes-ceiba-theme.el ends here
