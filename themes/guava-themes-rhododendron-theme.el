;;; guava-themes-rhododendron-theme.el --- A theme inspired by the azalea tree colors -*- lexical-binding: t; -*-

;; Copyright (C) 2025-2026

;; Author: Geralld Borbón <geralldborbon@gmail.com>
;; Created: Jan 19, 2026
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
;; A theme inspired by the azalea tree colors.
;;
;;; Code:

(require 'guava-themes)

(deftheme guava-themes-rhododendron
  "A theme inspired by the azalea tree colors."
  :background-mode 'light
  :family 'guava-themes
  :kind 'color-scheme)

(let* (
       (class '((class color) (min-colors 257)))

       ;; Effective colors
       (rhododendron-black                     "#000000")
       (rhododendron-white                     "#FFFFFF")

       (rhododendron-light-green               "#418769")
       (rhododendron-green                     "#0f5f0f")

       (rhododendron-red                       "#c00353")
       (rhododendron-red-orange                "#cd605f")
       (rhododendron-orange                    "#cd645f")
       (rhododendron-cream                     "#fcbdb2")

       (rhododendron-deep-blue                 "#55558b")
       (rhododendron-cyan                      "#009bcd")
       (rhododendron-dark-cyan                 "#00699b")

       (rhododendron-bright-pink               "#e9589a")
       (rhododendron-deep-pink                 "#ca1892")

       (rhododendron-light-purple              "#e0bde7")
       (rhododendron-purple                    "#826ec0")
       (rhododendron-purple-blue               "#5346cc")
       (rhododendron-purple-red                "#940c5b")
       (rhododendron-dark-purple-red           "#7d2061")

       ;; Harmonic colors
       (rhododendron-complementary-a-0         "#4680DE")
       (rhododendron-complementary-a-1         "#DE4680")

       (rhododendron-tetradic-a-0              "#94DCFD")
       (rhododendron-tetradic-a-1              "#EA94FD")
       (rhododendron-tetradic-a-2              "#A7FD94")
       (rhododendron-tetradic-a-3              "#FDB594")

       (rhododendron-tetradic-b-0              "#8946AA")
       (rhododendron-tetradic-b-1              "#67AA46")
       (rhododendron-tetradic-b-2              "#AA5746")
       (rhododendron-tetradic-b-3              "#4699AA")

       ;; Symbolic colors
       (rhododendron-mode-line                 rhododendron-red)
       (rhododendron-mode-line-inactive        rhododendron-bright-pink)
       (rhododendron-mode-line-modified        rhododendron-tetradic-a-0)

       (rhododendron-fg-1                      "#000000")
       (rhododendron-fg-2                      "#3c3c3c")
       (rhododendron-bg-1                      "#e8c7e3")
       (rhododendron-hl-1                      (guava-themes--add-offsets-to-hex rhododendron-bg-1 -20 -20 -20))
       (rhododendron-hl-2                      (guava-themes--color-interpolation rhododendron-bg-1 rhododendron-mode-line 0.15))
       (rhododendron-shadow                    "#898989")
       (rhododendron-tooltip                   "#ffffe0")
       (rhododendron-region-1                  "#e78deb")
       (rhododendron-region-2                  "#64d264")
       (rhododendron-paren                     rhododendron-mode-line)
       (rhododendron-bell                      "#03C013")

       (rhododendron-tab-1                     rhododendron-mode-line)
       (rhododendron-tab-2                     rhododendron-mode-line-inactive)
       (rhododendron-tab-3                     "#fd6cae")

       (rhododendron-error                     "#FF0000")
       (rhododendron-warning                   "#F68511")
       (rhododendron-success                   "#29b425")
       (rhododendron-change                    "#3c3cee")

       (rhododendron-diff-added                "#c8f0c8")
       (rhododendron-diff-removed              "#f0c8c8")
       (rhododendron-diff-refine-added         "#78f078")
       (rhododendron-diff-refine-removed       "#f07878")
       (rhododendron-diff-header               "#b4b4b4")
       (rhododendron-diff-file-header          "#8c8c8c")
       (rhododendron-diff-context              "#dcdcdc")
       (rhododendron-smerge-base               "#C8C8F0")

       (rhododendron-fl-comment                rhododendron-green)
       (rhododendron-fl-string                 rhododendron-purple-red)
       (rhododendron-fl-keyword                rhododendron-deep-blue)
       (rhododendron-fl-builtin                rhododendron-red)
       (rhododendron-fl-type                   rhododendron-light-green)
       (rhododendron-fl-function-name          rhododendron-deep-pink)
       (rhododendron-fl-variable-name          rhododendron-bright-pink)
       (rhododendron-fl-constant               rhododendron-orange)
       (rhododendron-fl-warning                rhododendron-warning)
       (rhododendron-fl-punctuation            rhododendron-fg-2)
       (rhododendron-fl-negation-char          rhododendron-red-orange))

  (custom-theme-set-faces
   'guava-themes-rhododendron

   ;; built-in faces

   ;; default
   `(default ((,class (:foreground ,rhododendron-fg-1 :background ,rhododendron-bg-1))))

   ;; error, warning, success
   `(error ((,class (:foreground ,rhododendron-error :weight bold))))
   `(warning ((,class (:foreground ,rhododendron-warning :weight bold))))
   `(success ((,class (:foreground ,rhododendron-success :weight bold))))

   ;; highlight
   `(highlight ((,class (:background ,rhododendron-hl-1))))

   ;; shadow
   `(shadow ((,class (:foreground ,rhododendron-shadow))))

   ;; tooltip
   `(tooltip ((,class (:weight bold :foreground ,rhododendron-black :background ,rhododendron-tooltip :inherit variable-pitch))))

   ;; region
   `(region ((,class (:background ,rhododendron-region-1 :extend t))))
   `(secondary-selection ((,class (:background ,rhododendron-region-2 :extend t))))

   ;; font-lock
   `(font-lock-comment-face ((,class (:foreground ,rhododendron-fl-comment :weight medium))))
   `(font-lock-string-face ((,class (:foreground ,rhododendron-fl-string :weight medium))))
   `(font-lock-keyword-face ((,class (:foreground ,rhododendron-fl-keyword :weight medium))))
   `(font-lock-builtin-face ((,class (:foreground ,rhododendron-fl-builtin :weight medium))))
   `(font-lock-type-face ((,class (:foreground ,rhododendron-fl-type :weight medium))))
   `(font-lock-function-name-face ((,class (:foreground ,rhododendron-fl-function-name :weight medium))))
   `(font-lock-variable-name-face ((,class (:foreground ,rhododendron-fl-variable-name :weight medium))))
   `(font-lock-constant-face ((,class (:foreground ,rhododendron-fl-constant :weight medium))))
   `(font-lock-warning-face ((,class (:inherit warning))))
   `(font-lock-punctuation-face ((,class (:foreground ,rhododendron-fl-punctuation :weight medium))))
   `(font-lock-negation-char-face ((,class (:foreground ,rhododendron-fl-negation-char :weight medium))))

   ;; cursor
   `(cursor ((,class (:foreground ,rhododendron-black :background ,rhododendron-mode-line))))

   ;; fringe
   `(fringe ((,class (:foreground ,rhododendron-fl-builtin :background ,rhododendron-bg-1))))

   ;; line-number
   `(line-number ((,class (:foreground ,rhododendron-fg-1 :inherit default))))
   `(line-number-current-line ((,class (:foreground ,rhododendron-mode-line :weight bold :inherit (highlight line-number)))))
   `(line-number-minor-tick ((,class (:foreground ,rhododendron-white :background ,rhododendron-tab-2 :inherit line-number))))
   `(line-number-major-tick ((,class (:foreground ,rhododendron-white :background ,rhododendron-tab-3 :inherit line-number))))

   ;; mode-line
   `(mode-line ((,class (:foreground ,rhododendron-white :background ,rhododendron-mode-line
                                                  :box ,(if guava-themes-boxed-mode-line
                                                            '(:line-width -1 :style released-button)
                                                          'unspecified)))))
   `(mode-line-inactive ((,class (:background ,rhododendron-mode-line-inactive :inherit mode-line))))
   `(mode-line-emphasis ((,class (:weight bold))))
   `(mode-line-highlight ((,class (:foreground unspecified :background unspecified :box (:line-width 2 :color "grey40" :style released-button)))))

   ;; minibuffer
   `(minibuffer-prompt ((,class (:weight bold :foreground ,rhododendron-mode-line))))

   ;; borders
   `(vertical-border ((,class (:foreground ,rhododendron-mode-line))))

   ;; header-line
   `(header-line ((,class (:background ,rhododendron-tab-1 :inherit mode-line))))
   `(which-func ((,class (:weight bold :foreground ,rhododendron-mode-line-modified))))

   ;; tab-bar
   `(tab-bar ((,class (:foreground ,rhododendron-white :background ,rhododendron-tab-2 :weight bold :inherit mode-line))))
   `(tab-bar-tab ((,class (:foreground ,rhododendron-white :background ,rhododendron-tab-1 :inherit tab-bar))))
   `(tab-bar-tab-inactive ((,class (:foreground ,rhododendron-white :background ,rhododendron-tab-2 :inherit tab-bar-tab))))

   ;; tab-line
   `(tab-line ((,class (:foreground ,rhododendron-white :background ,rhododendron-tab-2 :weight bold :inherit mode-line))))
   `(tab-line-tab ((,class (:foreground ,rhododendron-white :background ,rhododendron-tab-2 :inherit tab-line))))
   `(tab-line-tab-current ((,class (:foreground ,rhododendron-white :background ,rhododendron-tab-1 :inherit tab-line-tab))))
   `(tab-line-tab-inactive ((,class (:foreground ,rhododendron-white :background ,rhododendron-tab-2 :inherit tab-line-tab))))
   `(tab-line-tab-inactive-alternate ((,class (:foreground ,rhododendron-white :background ,rhododendron-tab-3 :inherit tab-line-tab))))
   `(tab-line-tab-modified ((,class (:foreground ,rhododendron-mode-line-modified :weight bold))))
   `(tab-line-tab-special ((,class (:slant italic :weight bold))))
   `(tab-line-highlight ((,class (:foreground unspecified :background unspecified :box (:line-width 2 :style released-button)))))

   ;; parentheses
   `(show-paren-match ((,class (:foreground ,rhododendron-bg-1 :background ,rhododendron-paren))))
   `(show-paren-mismatch ((,class (:background ,rhododendron-error :inherit show-paren-match))))

   ;; trailing whitespaces
   `(trailing-whitespace ((,class (:background ,rhododendron-error))))

   ;; links
   `(link ((,class (:foreground ,rhododendron-cyan :underline t :weight bold))))
   `(link-visited ((,class (:foreground ,rhododendron-dark-cyan :underline t :weight bold))))

   ;; outline
   `(outline-1 ((,class (:foreground ,rhododendron-purple-red :weight medium))))
   `(outline-2 ((,class (:foreground ,rhododendron-green :weight medium))))
   `(outline-3 ((,class (:foreground ,rhododendron-orange :weight medium))))
   `(outline-4 ((,class (:foreground ,rhododendron-purple-blue :weight medium))))
   `(outline-5 ((,class (:inherit outline-1))))
   `(outline-6 ((,class (:inherit outline-2))))
   `(outline-7 ((,class (:inherit outline-3))))
   `(outline-8 ((,class (:inherit outline-4))))

   ;; homoglyph, escape-glyph, nobreak-space (C-x 8 RET "FORM FEED") (C-x 8 RET "NO-BREAK SPACE")
   `(homoglyph ((,class (:foreground ,rhododendron-cyan))))
   `(escape-glyph ((,class (:inherit homoglyph))))
   `(nobreak-space ((,class (:box (:line-width (2 . 2)) :inherit homoglyph))))
   `(nobreak-hyphen ((,class (:inherit homoglyph))))

   ;; pulse-highlight-start-face
   ;; M-: (pulse-momentary-highlight-region (point-min) (point-max))
   `(pulse-highlight-start-face ((,class (:background ,rhododendron-cyan))))

   ;; help-key-binding
   `(help-key-binding ((,class (:foreground ,rhododendron-dark-cyan :background "grey96" :box (:line-width (-1 . -1) :color "grey80") :inherit fixed-pitch))))

   ;; diff
   `(diff-added ((,class (:foreground ,rhododendron-black :background ,rhododendron-diff-added :extend t :inherit diff-changed))))
   `(diff-removed ((,class (:foreground ,rhododendron-black :background ,rhododendron-diff-removed :extend t :inherit diff-changed))))
   `(diff-refine-added ((,class (:foreground ,rhododendron-black :background ,rhododendron-diff-refine-added :inherit diff-refine-changed))))
   `(diff-refine-removed ((,class (:foreground ,rhododendron-black :background ,rhododendron-diff-refine-removed :inherit diff-refine-changed))))
   `(diff-header ((,class (:foreground ,rhododendron-black :background ,rhododendron-diff-header :extend t))))
   `(diff-file-header ((,class (:weight bold :foreground ,rhododendron-black :background ,rhododendron-diff-file-header :extend t))))
   `(diff-context ((,class (:foreground ,rhododendron-black :background ,rhododendron-diff-context :extend t))))

   ;; smerge
   `(smerge-lower ((,class (:extend t :inherit diff-added))))
   `(smerge-upper ((,class (:extend t :inherit diff-removed))))
   `(smerge-markers ((,class (:extend t :inherit diff-context))))
   `(smerge-refined-added ((,class (:extend t :inherit diff-refine-added))))
   `(smerge-refined-removed ((,class (:extend t :inherit diff-refine-removed))))
   `(smerge-base ((,class (:foreground ,rhododendron-black :background ,rhododendron-smerge-base :extend t))))

   ;; completions
   `(completions-highlight ((,class (:weight medium :background ,rhododendron-hl-2 :inherit highlight))))
   `(completions-common-part ((,class (:foreground ,rhododendron-change :weight bold))))
   `(completions-first-difference ((,class (:foreground ,rhododendron-error :weight bold))))

   ;; org-faces
   `(org-todo ((,class (:foreground ,rhododendron-error :weight bold))))
   `(org-done ((,class (:foreground ,rhododendron-success :weight bold))))
   `(org-hide ((,class (:foreground ,rhododendron-bg-1))))
   `(org-table ((,class (:foreground ,rhododendron-red))))
   `(org-table-header ((,class (:inverse-video t :inherit org-table))))
   `(org-date ((,class (:foreground ,rhododendron-red-orange))))
   `(org-date-selected ((,class (:foreground unspecified :inverse-video t :inherit org-date))))
   `(org-headline-todo ((,class (:foreground ,rhododendron-tetradic-b-0))))
   `(org-headline-done ((,class (:foreground ,rhododendron-tetradic-b-3))))
   `(org-document-title ((,class (:inherit font-lock-keyword-face))))
   `(org-document-info-keyword ((,class (:inherit shadow))))
   `(org-meta-line ((,class (:inherit font-lock-comment-face))))
   `(org-ellipsis ((,class (:foreground unspecified :underline nil))))

   ;; window-divider
   `(window-divider ((,class (:foreground ,rhododendron-tab-3))))
   `(window-divider-first-pixel ((,class (:inherit window-divider))))
   `(window-divider-last-pixel ((,class (:inherit window-divider))))

   ;; isearch (use "M-x isearch-forward-regexp foo-\([0-9]+\)\([a-z]+\)\([0-9]+\)" to check the group faces)
   `(isearch ((,class (:foreground ,rhododendron-white :background ,rhododendron-tetradic-b-2))))
   `(isearch-fail ((,class (:foreground ,rhododendron-white :background ,rhododendron-error))))
   `(lazy-highlight ((,class (:foreground ,rhododendron-white :background ,rhododendron-tetradic-b-3))))
   `(isearch-group-1 ((,class (:foreground ,rhododendron-white :background ,rhododendron-tetradic-b-0))))
   `(isearch-group-2 ((,class (:foreground ,rhododendron-white :background ,rhododendron-tetradic-b-1))))

   ;; replace (use "M-x occur" to check the match face)
   `(query-replace ((,class (:inherit isearch))))
   `(match ((,class (:inherit lazy-highlight))))

   ;; re-builder
   `(reb-match-0 ((,class (:background ,rhododendron-tetradic-b-0 :foreground ,rhododendron-white))))
   `(reb-match-1 ((,class (:background ,rhododendron-tetradic-b-1 :foreground ,rhododendron-white))))
   `(reb-match-2 ((,class (:background ,rhododendron-tetradic-b-2 :foreground ,rhododendron-white))))
   `(reb-match-3 ((,class (:background ,rhododendron-tetradic-b-3 :foreground ,rhododendron-white))))

   ;; custom
   ;; (progn (setopt custom-raised-buttons nil) (setq mouse-highlight t))
   `(custom-button ((,class (:foreground ,rhododendron-white :background ,rhododendron-mode-line :box (:line-width 2 :style released-button)))))
   `(custom-button-pressed ((,class (:foreground ,rhododendron-white :background ,rhododendron-mode-line :box (:line-width 2 :style pressed-button)))))
   `(custom-button-mouse ((,class (:foreground ,rhododendron-white :background ,rhododendron-tab-3 :box (:line-width 2 :style released-button)))))
   `(custom-button-unraised ((,class (:foreground ,rhododendron-mode-line :inherit underline))))
   `(custom-button-pressed-unraised ((,class (:foreground ,rhododendron-bell :inherit custom-button-unraised))))
   `(custom-comment ((,class (:background ,rhododendron-tab-3))))
   `(custom-variable-tag ((,class (:weight bold :foreground ,rhododendron-tab-2))))
   `(custom-group-tag ((,class (:height 1.2 :inherit (custom-variable-tag variable-pitch)))))
   `(custom-state ((,class (:foreground ,rhododendron-fl-keyword))))

   ;; widget
   `(widget-field ((,class (:background ,rhododendron-tab-3 :box (:line-width (1 . -1) :color "gray46") :extend t))))
   `(widget-single-line-field ((,class (:background ,rhododendron-tab-3))))

   ;; package
   `(package-status-dependency ((,class (:inherit (font-lock-string-face)))))
   `(package-mark-install-line ((,class (:foreground ,rhododendron-success :background ,rhododendron-hl-2 :extend t))))
   `(package-mark-delete-line ((,class (:foreground ,rhododendron-error :background ,rhododendron-hl-2 :extend t))))

   ;; icomplete
   `(icomplete-first-match ((,class (:foreground ,rhododendron-mode-line :inherit bold))))
   `(icomplete-selected-match ((,class (:weight medium :background ,rhododendron-hl-2 :extend t :inherit highlight))))

   ;; bookmark
   `(bookmark-face ((,class (:foreground ,rhododendron-mode-line :distant-foreground unspecified))))
   `(bookmark-menu-bookmark ((,class (:weight bold :inherit bookmark-face))))

   ;; flymake
   `(flymake-note ((,class (:underline (:style wave :color ,rhododendron-success)))))
   `(flymake-warning ((,class (:underline (:style wave :color ,rhododendron-warning)))))
   `(flymake-error ((,class (:underline (:style wave :color ,rhododendron-error)))))

   ;; eww
   `(eww-valid-certificate ((,class (:weight bold :foreground ,rhododendron-success))))
   `(eww-invalid-certificate ((,class (:weight bold :foreground ,rhododendron-error))))
   ;; Example of eww-form-text: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-text ((,class (:foreground ,rhododendron-fg-1 :background ,rhododendron-tab-3 :box (:line-width 1)))))
   ;; Example of eww-form-file: https://html.com/input-type-file/
   `(eww-form-file ((,class (:foreground ,rhododendron-fg-1 :background ,rhododendron-tab-2 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-select: http://savannah.gnu.org/projects/emacs/
   ;; Example of eww-form-select: https://git.kernel.org/pub/scm/editors/uemacs/uemacs.git/
   `(eww-form-select ((,class (:foreground ,rhododendron-white :background ,rhododendron-tab-1 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-submit: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-submit ((,class (:foreground ,rhododendron-fg-1 :background ,rhododendron-tab-2 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-checkbox: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-checkbox ((,class (:foreground ,rhododendron-white :background ,rhododendron-tab-1 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-textarea: https://en.wikipedia.org/w/index.php?title=Main_Page&action=edit
   `(eww-form-textarea ((,class (:foreground ,rhododendron-fg-1 :background ,rhododendron-tab-3 :box (:line-width 1 :color ,rhododendron-tab-1)))))


   ;; third-party packages

   ;; guava-themes
   `(guava-themes-visible-bell ((,class (:foreground ,rhododendron-white :background ,rhododendron-bell))))

   ;; diff-hl
   `(diff-hl-change ((,class (:foreground ,rhododendron-shadow :background ,rhododendron-change))))
   `(diff-hl-insert ((,class (:foreground ,rhododendron-shadow :background ,rhododendron-success))))
   `(diff-hl-delete ((,class (:foreground ,rhododendron-shadow :background ,rhododendron-error))))

   ;; elfeed
   `(elfeed-search-tag-face ((,class (:foreground ,rhododendron-dark-purple-red))))
   `(elfeed-search-date-face ((,class (:foreground ,rhododendron-purple-red))))
   `(elfeed-search-feed-face ((,class (:foreground ,rhododendron-purple-blue))))
   `(elfeed-search-title-face ((,class (:foreground ,rhododendron-purple))))
   `(elfeed-search-unread-title-face ((,class (:weight bold :foreground ,rhododendron-deep-blue))))
   `(elfeed-search-filter-face ((,class (:weight bold :foreground ,rhododendron-tetradic-a-1))))
   `(elfeed-search-last-update-face ((,class (:weight bold :foreground ,rhododendron-tetradic-a-1))))
   `(elfeed-search-unread-count-face ((,class (:weight bold :foreground ,rhododendron-tetradic-a-1))))

   `(elfeed-show-header-face ((,class (:inherit elfeed-search-date-face))))
   `(elfeed-show-author-face ((,class (:inherit elfeed-search-unread-title-face))))
   `(elfeed-show-title-face ((,class (:inherit elfeed-search-unread-title-face))))
   `(elfeed-show-date-face ((,class (:inherit elfeed-search-feed-face))))
   `(elfeed-show-feed-face ((,class (:inherit elfeed-search-feed-face))))
   `(elfeed-show-tags-face ((,class (:inherit elfeed-search-tag-face))))

   `(elfeed-log-info-level-face ((,class (:foreground ,rhododendron-success))))
   `(elfeed-log-debug-level-face ((,class (:foreground ,rhododendron-change))))
   `(elfeed-log-warn-level-face ((,class (:foreground ,rhododendron-warning))))
   `(elfeed-log-error-level-face ((,class (:foreground ,rhododendron-error))))

   ;; doom-modeline
   ;; doom-modeline-buffer-file-name-style
   `(doom-modeline-project-name ((,class (:foreground ,rhododendron-tetradic-a-3 :inherit (doom-modeline bold italic)))))
   `(doom-modeline-project-dir ((,class (:foreground ,rhododendron-tetradic-a-3 :inherit (doom-modeline bold)))))
   `(doom-modeline-project-root-dir ((,class (:foreground ,rhododendron-tetradic-a-2 :inherit (doom-modeline bold)))))
   `(doom-modeline-project-parent-dir ((,class (:foreground ,rhododendron-tetradic-a-2 :inherit (doom-modeline bold)))))
   `(doom-modeline-buffer-minor-mode ((,class (:foreground ,rhododendron-tetradic-a-1 :inherit (doom-modeline)))))
   `(doom-modeline-buffer-modified ((,class (:foreground ,rhododendron-tetradic-a-0 :inherit (doom-modeline warning bold)))))
   `(doom-modeline-overwrite ((,class (:foreground ,rhododendron-tetradic-a-2 :inherit (doom-modeline-urgent)))))

   ;; vertico
   `(vertico-current ((,class (:weight medium :background ,rhododendron-hl-2 :extend t :inherit highlight))))

   ;; corfu
   `(corfu-default ((,class (:foreground ,rhododendron-fg-1 :background ,rhododendron-bg-1))))
   `(corfu-current ((,class (:weight medium :background ,rhododendron-hl-2 :extend t :inherit highlight))))
   `(corfu-bar ((,class (:background ,rhododendron-shadow))))
   `(corfu-border ((,class (:background ,rhododendron-shadow))))

   ;; orderless
   `(orderless-match-face-0 ((,class (:foreground ,rhododendron-tetradic-b-0 :weight bold))))
   `(orderless-match-face-1 ((,class (:foreground ,rhododendron-tetradic-b-1 :weight bold))))
   `(orderless-match-face-2 ((,class (:foreground ,rhododendron-tetradic-b-2 :weight bold))))
   `(orderless-match-face-3 ((,class (:foreground ,rhododendron-tetradic-b-3 :weight bold))))

   ;; prescient (vertico-prescient-enable-filtering, corfu-prescient-enable-filtering)
   `(prescient-primary-highlight ((,class (:foreground ,rhododendron-complementary-a-0 :weight bold))))
   `(prescient-secondary-highlight ((,class (:foreground ,rhododendron-complementary-a-1 :underline t :weight bold))))

   ;; envrc
   `(envrc-mode-line-error-face ((,class (:inherit error))))
   `(envrc-mode-line-denied-face ((,class (:inherit warning))))
   `(envrc-mode-line-on-face ((,class (:inherit success))))
   `(envrc-mode-line-none-face ((,class (:inherit warning))))
   `(envrc-mode-line-running-face ((,class (:inherit warning))))

   ;; devdocs
   `(devdocs-code-block ((,class (:weight bold :background ,rhododendron-hl-1 :extend t))))

   ;; pdf-tools
   `(pdf-view-region ((,class (:foreground ,rhododendron-white :background ,rhododendron-tetradic-b-3 :inherit region))))

   ;; idle-highlight
   `(idle-highlight ((,class (:foreground ,rhododendron-fg-1 :background ,rhododendron-hl-2 :inherit region))))

   ;; keycast
   `(keycast-command ((,class (:weight bold))))
   `(keycast-key ((,class (:foreground ,rhododendron-white :background ,rhododendron-tab-3 :box (:line-width -3 :style released-button) :inherit fixed-pitch))))

   ;; nerd-icons
   ;; nerd-icons-completion
   `(nerd-icons-completion-dir-face ((,class (:foreground unspecified :inherit font-lock-function-name-face))))))

(provide-theme 'guava-themes-rhododendron)

;; Local Variables:
;; no-byte-compile: t
;; End:

;;; guava-themes-rhododendron-theme.el ends here
