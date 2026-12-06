;;; guava-themes-lavandula-theme.el --- A theme inspired by lavender colors -*- lexical-binding: t; -*-

;; Copyright (C) 2025-2026

;; Author: Geralld Borbón <geralldborbon@gmail.com>
;; Created: Oct 29, 2026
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
;; A theme inspired by lavender colors.
;;
;;; Code:

(require 'guava-themes)

(deftheme guava-themes-lavandula
  "A theme inspired by lavender colors."
  :background-mode 'light
  :family 'guava-themes
  :kind 'color-scheme)

(let* (
       (class '((class color) (min-colors 257)))

       ;; Effective colors
       (lavandula-black                     "#000000")
       (lavandula-white                     "#FFFFFF")

       (lavandula-gray                      "#626262")
       (lavandula-gray-black                "#3a3a3a")

       (lavandula-light-green               "#64a464")
       (lavandula-green                     "#1e8246")
       (lavandula-deep-green                "#0a6432")

       (lavandula-light-orange              "#cd5f46")
       (lavandula-orange                    "#ff9f79")
       (lavandula-red                       "#e01e50")
       (lavandula-deep-red                  "#ae1e50")

       (lavandula-blue                      "#1e9be0")
       (lavandula-deep-blue                 "#2862b0")
       (lavandula-cyan                      "#00afaf")
       (lavandula-dark-cyan                 "#005f5f")

       (lavandula-purple                    "#7d509b")
       (lavandula-lavender                  "#8061b8")

       ;; Harmonic colors
       (lavandula-complementary-a-0         "#4680DE")
       (lavandula-complementary-a-1         "#DE4680")

       (lavandula-tetradic-a-0              "#FFAE97")
       (lavandula-tetradic-a-1              "#E297FF")
       (lavandula-tetradic-a-2              "#B4FF97")
       (lavandula-tetradic-a-3              "#97E8FF")

       (lavandula-tetradic-b-0              "#A864BE")
       (lavandula-tetradic-b-1              "#7ABE64")
       (lavandula-tetradic-b-2              "#BE7A64")
       (lavandula-tetradic-b-3              "#64A8BE")

       ;; Symbolic colors
       (lavandula-mode-line                 lavandula-lavender)
       (lavandula-mode-line-inactive        lavandula-gray-black)
       (lavandula-mode-line-modified        lavandula-tetradic-a-0)

       (lavandula-fg-1                      "#505050")
       (lavandula-fg-2                      "#a5a5a5")
       (lavandula-bg-1                      "#eee8d9")
       (lavandula-hl-1                      (guava-themes--add-offsets-to-hex lavandula-bg-1 -20 -20 -20))
       (lavandula-hl-2                      (guava-themes--color-interpolation lavandula-bg-1 lavandula-mode-line 0.25))
       (lavandula-shadow                    "#898989")
       (lavandula-tooltip                   "#ffffe0")
       (lavandula-region-1                  "#E4C5B1")
       (lavandula-region-2                  "#b1e4de")
       (lavandula-paren                     lavandula-mode-line)
       (lavandula-bell                      "#6EB861")

       (lavandula-tab-1                     lavandula-mode-line)
       (lavandula-tab-2                     lavandula-mode-line-inactive)
       (lavandula-tab-3                     "#626262")

       (lavandula-error                     "#FF0000")
       (lavandula-warning                   "#ebb515")
       (lavandula-success                   "#00c200")
       (lavandula-change                    "#453ee3")

       (lavandula-diff-added                "#c8f0c8")
       (lavandula-diff-removed              "#f0c8c8")
       (lavandula-diff-refine-added         "#78f078")
       (lavandula-diff-refine-removed       "#f07878")
       (lavandula-diff-header               "#b4b4b4")
       (lavandula-diff-file-header          "#8c8c8c")
       (lavandula-diff-context              "#dcdcdc")
       (lavandula-smerge-base               "#C8C8F0")

       (lavandula-fl-comment                lavandula-light-green)
       (lavandula-fl-string                 lavandula-light-orange)
       (lavandula-fl-keyword                lavandula-red)
       (lavandula-fl-builtin                lavandula-lavender)
       (lavandula-fl-type                   lavandula-green)
       (lavandula-fl-function-name          lavandula-purple)
       (lavandula-fl-variable-name          lavandula-blue)
       (lavandula-fl-constant               lavandula-deep-blue)
       (lavandula-fl-warning                lavandula-warning)
       (lavandula-fl-punctuation            lavandula-fg-2)
       (lavandula-fl-negation-char          lavandula-deep-red))

  (custom-theme-set-faces
   'guava-themes-lavandula

   ;; built-in faces

   ;; default
   `(default ((,class (:foreground ,lavandula-fg-1 :background ,lavandula-bg-1))))

   ;; error, warning, success
   `(error ((,class (:foreground ,lavandula-error :weight bold))))
   `(warning ((,class (:foreground ,lavandula-warning :weight bold))))
   `(success ((,class (:foreground ,lavandula-success :weight bold))))

   ;; highlight
   `(highlight ((,class (:background ,lavandula-hl-1))))

   ;; shadow
   `(shadow ((,class (:foreground ,lavandula-shadow))))

   ;; tooltip
   `(tooltip ((,class (:weight bold :foreground ,lavandula-black :background ,lavandula-tooltip :inherit variable-pitch))))

   ;; region
   `(region ((,class (:background ,lavandula-region-1 :extend t))))
   `(secondary-selection ((,class (:background ,lavandula-region-2 :extend t))))

   ;; font-lock
   `(font-lock-comment-face ((,class (:foreground ,lavandula-fl-comment :weight medium))))
   `(font-lock-string-face ((,class (:foreground ,lavandula-fl-string :weight medium))))
   `(font-lock-keyword-face ((,class (:foreground ,lavandula-fl-keyword :weight medium))))
   `(font-lock-builtin-face ((,class (:foreground ,lavandula-fl-builtin :weight medium))))
   `(font-lock-type-face ((,class (:foreground ,lavandula-fl-type :weight medium))))
   `(font-lock-function-name-face ((,class (:foreground ,lavandula-fl-function-name :weight medium))))
   `(font-lock-variable-name-face ((,class (:foreground ,lavandula-fl-variable-name :weight medium))))
   `(font-lock-constant-face ((,class (:foreground ,lavandula-fl-constant :weight medium))))
   `(font-lock-warning-face ((,class (:inherit warning))))
   `(font-lock-punctuation-face ((,class (:foreground ,lavandula-fl-punctuation :weight medium))))
   `(font-lock-negation-char-face ((,class (:foreground ,lavandula-fl-negation-char :weight medium))))

   ;; cursor
   `(cursor ((,class (:foreground ,lavandula-white :background ,lavandula-mode-line))))

   ;; fringe
   `(fringe ((,class (:foreground ,lavandula-fl-builtin :background ,lavandula-bg-1))))

   ;; line-number
   `(line-number ((,class (:foreground ,lavandula-fg-1 :inherit default))))
   `(line-number-current-line ((,class (:foreground ,lavandula-mode-line :weight bold :inherit (highlight line-number)))))
   `(line-number-minor-tick ((,class (:foreground ,lavandula-white :background ,lavandula-tab-2 :inherit line-number))))
   `(line-number-major-tick ((,class (:foreground ,lavandula-white :background ,lavandula-tab-3 :inherit line-number))))

   ;; mode-line
   `(mode-line ((,class (:foreground ,lavandula-white :background ,lavandula-mode-line
                                               :box ,(if guava-themes-boxed-mode-line
                                                         '(:line-width -1 :style released-button)
                                                       'unspecified)))))
   `(mode-line-inactive ((,class (:background ,lavandula-mode-line-inactive :inherit mode-line))))
   `(mode-line-emphasis ((,class (:weight bold))))
   `(mode-line-highlight ((,class (:foreground unspecified :background unspecified :box (:line-width 2 :color "grey40" :style released-button)))))

   ;; minibuffer
   `(minibuffer-prompt ((,class (:weight bold :foreground ,lavandula-mode-line))))

   ;; borders
   `(vertical-border ((,class (:foreground ,lavandula-mode-line))))

   ;; header-line
   `(header-line ((,class (:background ,lavandula-tab-1 :inherit mode-line))))
   `(which-func ((,class (:weight bold :foreground ,lavandula-mode-line-modified))))

   ;; tab-bar
   `(tab-bar ((,class (:foreground ,lavandula-white :background ,lavandula-tab-2 :weight bold :inherit mode-line))))
   `(tab-bar-tab ((,class (:foreground ,lavandula-white :background ,lavandula-tab-1 :inherit tab-bar))))
   `(tab-bar-tab-inactive ((,class (:foreground ,lavandula-white :background ,lavandula-tab-2 :inherit tab-bar-tab))))

   ;; tab-line
   `(tab-line ((,class (:foreground ,lavandula-white :background ,lavandula-tab-2 :weight bold :inherit mode-line))))
   `(tab-line-tab ((,class (:foreground ,lavandula-white :background ,lavandula-tab-2 :inherit tab-line))))
   `(tab-line-tab-current ((,class (:foreground ,lavandula-white :background ,lavandula-tab-1 :inherit tab-line-tab))))
   `(tab-line-tab-inactive ((,class (:foreground ,lavandula-white :background ,lavandula-tab-2 :inherit tab-line-tab))))
   `(tab-line-tab-inactive-alternate ((,class (:foreground ,lavandula-white :background ,lavandula-tab-3 :inherit tab-line-tab))))
   `(tab-line-tab-modified ((,class (:foreground ,lavandula-mode-line-modified :weight bold))))
   `(tab-line-tab-special ((,class (:slant italic :weight bold))))
   `(tab-line-highlight ((,class (:foreground unspecified :background unspecified :box (:line-width 2 :style released-button)))))

   ;; parentheses
   `(show-paren-match ((,class (:foreground ,lavandula-bg-1 :background ,lavandula-paren))))
   `(show-paren-mismatch ((,class (:background ,lavandula-error :inherit show-paren-match))))

   ;; trailing whitespaces
   `(trailing-whitespace ((,class (:background ,lavandula-error))))

   ;; links
   `(link ((,class (:foreground ,lavandula-cyan :underline t :weight bold))))
   `(link-visited ((,class (:foreground ,lavandula-dark-cyan :underline t :weight bold))))

   ;; outline
   `(outline-1 ((,class (:foreground ,lavandula-purple :weight medium))))
   `(outline-2 ((,class (:foreground ,lavandula-deep-green :weight medium))))
   `(outline-3 ((,class (:foreground ,lavandula-deep-red :weight medium))))
   `(outline-4 ((,class (:foreground ,lavandula-deep-blue :weight medium))))
   `(outline-5 ((,class (:inherit outline-1))))
   `(outline-6 ((,class (:inherit outline-2))))
   `(outline-7 ((,class (:inherit outline-3))))
   `(outline-8 ((,class (:inherit outline-4))))

   ;; homoglyph, escape-glyph, nobreak-space (C-x 8 RET "FORM FEED") (C-x 8 RET "NO-BREAK SPACE")
   `(homoglyph ((,class (:foreground ,lavandula-cyan))))
   `(escape-glyph ((,class (:inherit homoglyph))))
   `(nobreak-space ((,class (:box (:line-width (2 . 2)) :inherit homoglyph))))
   `(nobreak-hyphen ((,class (:inherit homoglyph))))

   ;; pulse-highlight-start-face
   ;; M-: (pulse-momentary-highlight-region (point-min) (point-max))
   `(pulse-highlight-start-face ((,class (:background ,lavandula-cyan))))

   ;; help-key-binding
   `(help-key-binding ((,class (:foreground ,lavandula-dark-cyan :background "grey96" :box (:line-width (-1 . -1) :color "grey80") :inherit fixed-pitch))))

   ;; diff
   `(diff-added ((,class (:foreground ,lavandula-black :background ,lavandula-diff-added :extend t :inherit diff-changed))))
   `(diff-removed ((,class (:foreground ,lavandula-black :background ,lavandula-diff-removed :extend t :inherit diff-changed))))
   `(diff-refine-added ((,class (:foreground ,lavandula-black :background ,lavandula-diff-refine-added :inherit diff-refine-changed))))
   `(diff-refine-removed ((,class (:foreground ,lavandula-black :background ,lavandula-diff-refine-removed :inherit diff-refine-changed))))
   `(diff-header ((,class (:foreground ,lavandula-black :background ,lavandula-diff-header :extend t))))
   `(diff-file-header ((,class (:weight bold :foreground ,lavandula-black :background ,lavandula-diff-file-header :extend t))))
   `(diff-context ((,class (:foreground ,lavandula-black :background ,lavandula-diff-context :extend t))))

   ;; smerge
   `(smerge-lower ((,class (:extend t :inherit diff-added))))
   `(smerge-upper ((,class (:extend t :inherit diff-removed))))
   `(smerge-markers ((,class (:extend t :inherit diff-context))))
   `(smerge-refined-added ((,class (:extend t :inherit diff-refine-added))))
   `(smerge-refined-removed ((,class (:extend t :inherit diff-refine-removed))))
   `(smerge-base ((,class (:foreground ,lavandula-black :background ,lavandula-smerge-base :extend t))))

   ;; completions
   `(completions-highlight ((,class (:weight medium :background ,lavandula-hl-2 :inherit highlight))))
   `(completions-common-part ((,class (:foreground ,lavandula-change :weight bold))))
   `(completions-first-difference ((,class (:foreground ,lavandula-error :weight bold))))

   ;; org-faces
   `(org-todo ((,class (:foreground ,lavandula-error :weight bold))))
   `(org-done ((,class (:foreground ,lavandula-success :weight bold))))
   `(org-hide ((,class (:foreground ,lavandula-bg-1))))
   `(org-table ((,class (:foreground ,lavandula-lavender))))
   `(org-table-header ((,class (:inverse-video t :inherit org-table))))
   `(org-date ((,class (:foreground ,lavandula-red))))
   `(org-date-selected ((,class (:foreground unspecified :inverse-video t :inherit org-date))))
   `(org-headline-todo ((,class (:foreground ,lavandula-tetradic-b-2))))
   `(org-headline-done ((,class (:foreground ,lavandula-tetradic-b-1))))
   `(org-document-title ((,class (:inherit font-lock-keyword-face))))
   `(org-document-info-keyword ((,class (:inherit shadow))))
   `(org-meta-line ((,class (:inherit font-lock-comment-face))))
   `(org-ellipsis ((,class (:foreground unspecified :underline nil))))

   ;; window-divider
   `(window-divider ((,class (:foreground ,lavandula-tab-3))))
   `(window-divider-first-pixel ((,class (:inherit window-divider))))
   `(window-divider-last-pixel ((,class (:inherit window-divider))))

   ;; isearch (use "M-x isearch-forward-regexp foo-\([0-9]+\)\([a-z]+\)\([0-9]+\)" to check the group faces)
   `(isearch ((,class (:foreground ,lavandula-white :background ,lavandula-tetradic-b-2))))
   `(isearch-fail ((,class (:foreground ,lavandula-white :background ,lavandula-error))))
   `(lazy-highlight ((,class (:foreground ,lavandula-white :background ,lavandula-tetradic-b-3))))
   `(isearch-group-1 ((,class (:foreground ,lavandula-white :background ,lavandula-tetradic-b-0))))
   `(isearch-group-2 ((,class (:foreground ,lavandula-white :background ,lavandula-tetradic-b-1))))

   ;; replace (use "M-x occur" to check the match face)
   `(query-replace ((,class (:inherit isearch))))
   `(match ((,class (:inherit lazy-highlight))))

   ;; re-builder
   `(reb-match-0 ((,class (:background ,lavandula-tetradic-b-0 :foreground ,lavandula-white))))
   `(reb-match-1 ((,class (:background ,lavandula-tetradic-b-1 :foreground ,lavandula-white))))
   `(reb-match-2 ((,class (:background ,lavandula-tetradic-b-2 :foreground ,lavandula-white))))
   `(reb-match-3 ((,class (:background ,lavandula-tetradic-b-3 :foreground ,lavandula-white))))

   ;; custom
   ;; (progn (setopt custom-raised-buttons nil) (setq mouse-highlight t))
   `(custom-button ((,class (:foreground ,lavandula-white :background ,lavandula-mode-line :box (:line-width 2 :style released-button)))))
   `(custom-button-pressed ((,class (:foreground ,lavandula-white :background ,lavandula-mode-line :box (:line-width 2 :style pressed-button)))))
   `(custom-button-mouse ((,class (:foreground ,lavandula-white :background ,lavandula-tab-3 :box (:line-width 2 :style released-button)))))
   `(custom-button-unraised ((,class (:foreground ,lavandula-mode-line :inherit underline))))
   `(custom-button-pressed-unraised ((,class (:foreground ,lavandula-bell :inherit custom-button-unraised))))
   `(custom-comment ((,class (:foreground ,lavandula-white :background ,lavandula-tab-3))))
   `(custom-variable-tag ((,class (:weight bold :foreground ,lavandula-tab-2))))
   `(custom-group-tag ((,class (:height 1.2 :inherit (custom-variable-tag variable-pitch)))))
   `(custom-state ((,class (:foreground ,lavandula-fl-keyword))))

   ;; widget
   `(widget-field ((,class (:foreground ,lavandula-white :background ,lavandula-tab-3 :box (:line-width (1 . -1) :color "gray46") :extend t))))
   `(widget-single-line-field ((,class (:foreground ,lavandula-white :background ,lavandula-tab-3))))

   ;; package
   `(package-status-dependency ((,class (:inherit (font-lock-string-face)))))
   `(package-mark-install-line ((,class (:foreground ,lavandula-success :background ,lavandula-hl-2 :extend t))))
   `(package-mark-delete-line ((,class (:foreground ,lavandula-error :background ,lavandula-hl-2 :extend t))))

   ;; icomplete
   `(icomplete-first-match ((,class (:foreground ,lavandula-mode-line :inherit bold))))
   `(icomplete-selected-match ((,class (:weight medium :background ,lavandula-hl-2 :extend t :inherit highlight))))

   ;; bookmark
   `(bookmark-face ((,class (:foreground ,lavandula-mode-line :distant-foreground unspecified))))
   `(bookmark-menu-bookmark ((,class (:weight bold :inherit bookmark-face))))

   ;; flymake
   `(flymake-note ((,class (:underline (:style wave :color ,lavandula-success)))))
   `(flymake-warning ((,class (:underline (:style wave :color ,lavandula-warning)))))
   `(flymake-error ((,class (:underline (:style wave :color ,lavandula-error)))))

   ;; eww
   `(eww-valid-certificate ((,class (:weight bold :foreground ,lavandula-success))))
   `(eww-invalid-certificate ((,class (:weight bold :foreground ,lavandula-error))))
   ;; Example of eww-form-text: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-text ((,class (:foreground ,lavandula-white :background ,lavandula-tab-3 :box (:line-width 1)))))
   ;; Example of eww-form-file: https://html.com/input-type-file/
   `(eww-form-file ((,class (:foreground ,lavandula-white :background ,lavandula-tab-2 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-select: http://savannah.gnu.org/projects/emacs/
   ;; Example of eww-form-select: https://git.kernel.org/pub/scm/editors/uemacs/uemacs.git/
   `(eww-form-select ((,class (:foreground ,lavandula-white :background ,lavandula-tab-1 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-submit: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-submit ((,class (:foreground ,lavandula-white :background ,lavandula-tab-2 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-checkbox: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-checkbox ((,class (:foreground ,lavandula-white :background ,lavandula-tab-1 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-textarea: https://en.wikipedia.org/w/index.php?title=Main_Page&action=edit
   `(eww-form-textarea ((,class (:foreground ,lavandula-white :background ,lavandula-tab-3 :box (:line-width 1 :color ,lavandula-tab-1)))))


   ;; third-party packages

   ;; guava-themes
   `(guava-themes-visible-bell ((,class (:foreground ,lavandula-white :background ,lavandula-bell))))

   ;; diff-hl
   `(diff-hl-change ((,class (:foreground ,lavandula-shadow :background ,lavandula-change))))
   `(diff-hl-insert ((,class (:foreground ,lavandula-shadow :background ,lavandula-success))))
   `(diff-hl-delete ((,class (:foreground ,lavandula-shadow :background ,lavandula-error))))

   ;; elfeed
   `(elfeed-search-tag-face ((,class (:foreground ,lavandula-blue))))
   `(elfeed-search-date-face ((,class (:foreground ,lavandula-deep-blue))))
   `(elfeed-search-feed-face ((,class (:foreground ,lavandula-purple))))
   `(elfeed-search-title-face ((,class (:foreground ,lavandula-gray))))
   `(elfeed-search-unread-title-face ((,class (:weight bold :foreground ,lavandula-green))))
   `(elfeed-search-filter-face ((,class (:weight bold :foreground ,lavandula-tetradic-a-1))))
   `(elfeed-search-last-update-face ((,class (:weight bold :foreground ,lavandula-tetradic-a-1))))
   `(elfeed-search-unread-count-face ((,class (:weight bold :foreground ,lavandula-tetradic-a-1))))

   `(elfeed-show-header-face ((,class (:inherit elfeed-search-date-face))))
   `(elfeed-show-author-face ((,class (:inherit elfeed-search-unread-title-face))))
   `(elfeed-show-title-face ((,class (:inherit elfeed-search-unread-title-face))))
   `(elfeed-show-date-face ((,class (:inherit elfeed-search-feed-face))))
   `(elfeed-show-feed-face ((,class (:inherit elfeed-search-feed-face))))
   `(elfeed-show-tags-face ((,class (:inherit elfeed-search-tag-face))))

   `(elfeed-log-info-level-face ((,class (:foreground ,lavandula-success))))
   `(elfeed-log-debug-level-face ((,class (:foreground ,lavandula-change))))
   `(elfeed-log-warn-level-face ((,class (:foreground ,lavandula-warning))))
   `(elfeed-log-error-level-face ((,class (:foreground ,lavandula-error))))

   ;; doom-modeline
   ;; doom-modeline-buffer-file-name-style
   `(doom-modeline-project-name ((,class (:foreground ,lavandula-tetradic-a-3 :inherit (doom-modeline bold italic)))))
   `(doom-modeline-project-dir ((,class (:foreground ,lavandula-tetradic-a-3 :inherit (doom-modeline bold)))))
   `(doom-modeline-project-root-dir ((,class (:foreground ,lavandula-tetradic-a-2 :inherit (doom-modeline bold)))))
   `(doom-modeline-project-parent-dir ((,class (:foreground ,lavandula-tetradic-a-2 :inherit (doom-modeline bold)))))
   `(doom-modeline-buffer-minor-mode ((,class (:foreground ,lavandula-tetradic-a-1 :inherit (doom-modeline)))))
   `(doom-modeline-buffer-modified ((,class (:foreground ,lavandula-tetradic-a-0 :inherit (doom-modeline warning bold)))))
   `(doom-modeline-overwrite ((,class (:foreground ,lavandula-tetradic-a-2 :inherit (doom-modeline-urgent)))))

   ;; vertico
   `(vertico-current ((,class (:weight medium :background ,lavandula-hl-2 :extend t :inherit highlight))))

   ;; corfu
   `(corfu-default ((,class (:foreground ,lavandula-fg-1 :background ,lavandula-bg-1))))
   `(corfu-current ((,class (:weight medium :background ,lavandula-hl-2 :extend t :inherit highlight))))
   `(corfu-bar ((,class (:background ,lavandula-shadow))))
   `(corfu-border ((,class (:background ,lavandula-shadow))))

   ;; orderless
   `(orderless-match-face-0 ((,class (:foreground ,lavandula-tetradic-b-0 :weight bold))))
   `(orderless-match-face-1 ((,class (:foreground ,lavandula-tetradic-b-1 :weight bold))))
   `(orderless-match-face-2 ((,class (:foreground ,lavandula-tetradic-b-2 :weight bold))))
   `(orderless-match-face-3 ((,class (:foreground ,lavandula-tetradic-b-3 :weight bold))))

   ;; prescient (vertico-prescient-enable-filtering, corfu-prescient-enable-filtering)
   `(prescient-primary-highlight ((,class (:foreground ,lavandula-complementary-a-0 :weight bold))))
   `(prescient-secondary-highlight ((,class (:foreground ,lavandula-complementary-a-1 :underline t :weight bold))))

   ;; envrc
   `(envrc-mode-line-error-face ((,class (:inherit error))))
   `(envrc-mode-line-denied-face ((,class (:inherit warning))))
   `(envrc-mode-line-on-face ((,class (:inherit success))))
   `(envrc-mode-line-none-face ((,class (:inherit warning))))
   `(envrc-mode-line-running-face ((,class (:inherit warning))))

   ;; devdocs
   `(devdocs-code-block ((,class (:weight bold :background ,lavandula-hl-1 :extend t))))

   ;; pdf-tools
   `(pdf-view-region ((,class (:foreground ,lavandula-white :background ,lavandula-tetradic-b-3 :inherit region))))

   ;; idle-highlight
   `(idle-highlight ((,class (:foreground ,lavandula-fg-1 :background ,lavandula-hl-2 :inherit region))))

   ;; keycast
   `(keycast-command ((,class (:weight bold))))
   `(keycast-key ((,class (:foreground ,lavandula-white :background ,lavandula-tab-3 :box (:line-width -3 :style released-button) :inherit fixed-pitch))))

   ;; nerd-icons
   ;; nerd-icons-completion
   `(nerd-icons-completion-dir-face ((,class (:foreground unspecified :inherit font-lock-function-name-face))))))

(provide-theme 'guava-themes-lavandula)

;; Local Variables:
;; no-byte-compile: t
;; End:

;;; guava-themes-lavandula-theme.el ends here
