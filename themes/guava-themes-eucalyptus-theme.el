;;; guava-themes-eucalyptus-theme.el --- A theme inspired by the eucalyptus tree colors -*- lexical-binding: t; -*-

;; Copyright (C) 2025-2026

;; Author: Geralld Borbón <geralldborbon@gmail.com>
;; Created: Jun 12, 2026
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
;; A theme inspired by the eucalyptus tree colors.
;;
;;; Code:

(require 'guava-themes)

(deftheme guava-themes-eucalyptus
  "A theme inspired by the eucalyptus tree colors."
  :background-mode 'light
  :family 'guava-themes
  :kind 'color-scheme)

(let* (
       (class '((class color) (min-colors 257)))

       ;; Effective colors
       (eucalyptus-black                     "#000000")
       (eucalyptus-white                     "#FFFFFF")

       (eucalyptus-gray                      "#5a5a5a")
       (eucalyptus-brown                     "#6e644b")
       (eucalyptus-gray-blue                 "#737887")

       (eucalyptus-green                     "#285532")
       (eucalyptus-alt-green                 "#1c7355")

       (eucalyptus-red                       "#82312e")
       (eucalyptus-deep-red                  "#693c50")

       (eucalyptus-light-blue                "#2d7896")
       (eucalyptus-deep-blue                 "#3c5a96")
       (eucalyptus-alt-deep-blue             "#373c4b")
       (eucalyptus-cyan                      "#007daf")
       (eucalyptus-dark-cyan                 "#005f91")

       (eucalyptus-pink-purple               "#965a7d")
       (eucalyptus-deep-purple               "#644b6e") ;644b6e,644682

       ;; Harmonic colors
       (eucalyptus-complementary-a-0         "#4680DE")
       (eucalyptus-complementary-a-1         "#DE4680")

       (eucalyptus-tetradic-a-0              "#E68282")
       (eucalyptus-tetradic-a-1              "#B4E682")
       (eucalyptus-tetradic-a-2              "#B482E6")
       (eucalyptus-tetradic-a-3              "#82E6E6")

       (eucalyptus-tetradic-b-0              "#7F3C8C")
       (eucalyptus-tetradic-b-1              "#498C3C")
       (eucalyptus-tetradic-b-2              "#8C573C")
       (eucalyptus-tetradic-b-3              "#3C718C")

       ;; Symbolic colors
       (eucalyptus-mode-line                 eucalyptus-alt-deep-blue)
       (eucalyptus-mode-line-inactive        eucalyptus-gray-blue)
       (eucalyptus-mode-line-modified        eucalyptus-tetradic-a-0)

       (eucalyptus-fg-1                      "#2d3241")
       (eucalyptus-fg-2                      "#696e7d")
       (eucalyptus-bg-1                      "#a5aa96")
       (eucalyptus-hl-1                      (guava-themes--add-offsets-to-hex eucalyptus-bg-1 -15 -15 -15))
       (eucalyptus-hl-2                      (guava-themes--color-interpolation eucalyptus-bg-1 eucalyptus-mode-line 0.15))
       (eucalyptus-shadow                    "#717171")
       (eucalyptus-tooltip                   "#ffffe0")
       (eucalyptus-region-1                  "#b9beaa")
       (eucalyptus-region-2                  "#aabeb9")
       (eucalyptus-paren                     eucalyptus-mode-line)
       (eucalyptus-bell                      "#5a5f4b")

       (eucalyptus-tab-1                     eucalyptus-mode-line)
       (eucalyptus-tab-2                     eucalyptus-mode-line-inactive)
       (eucalyptus-tab-3                     "#878c9b")

       (eucalyptus-error                     "#e10000")
       (eucalyptus-warning                   "#f6c911")
       (eucalyptus-success                   "#1ea01e")
       (eucalyptus-change                    "#2327dc")

       (eucalyptus-diff-added                "#c8f0c8")
       (eucalyptus-diff-removed              "#f0c8c8")
       (eucalyptus-diff-refine-added         "#78f078")
       (eucalyptus-diff-refine-removed       "#f07878")
       (eucalyptus-diff-header               "#b4b4b4")
       (eucalyptus-diff-file-header          "#8c8c8c")
       (eucalyptus-diff-context              "#dcdcdc")
       (eucalyptus-smerge-base               "#C8C8F0")

       (eucalyptus-fl-comment                eucalyptus-green)
       (eucalyptus-fl-string                 eucalyptus-gray)
       (eucalyptus-fl-keyword                eucalyptus-deep-purple)
       (eucalyptus-fl-builtin                eucalyptus-alt-deep-blue)
       (eucalyptus-fl-type                   eucalyptus-deep-blue)
       (eucalyptus-fl-function-name          eucalyptus-alt-green)
       (eucalyptus-fl-variable-name          eucalyptus-light-blue)
       (eucalyptus-fl-constant               eucalyptus-red)
       (eucalyptus-fl-warning                eucalyptus-warning)
       (eucalyptus-fl-punctuation            eucalyptus-fg-2)
       (eucalyptus-fl-negation-char          eucalyptus-brown))

  (custom-theme-set-faces
   'guava-themes-eucalyptus

   ;; built-in faces

   ;; default
   `(default ((,class (:foreground ,eucalyptus-fg-1 :background ,eucalyptus-bg-1))))

   ;; error, warning, success
   `(error ((,class (:foreground ,eucalyptus-error :weight bold))))
   `(warning ((,class (:foreground ,eucalyptus-warning :weight bold))))
   `(success ((,class (:foreground ,eucalyptus-success :weight bold))))

   ;; highlight
   `(highlight ((,class (:background ,eucalyptus-hl-1))))

   ;; shadow
   `(shadow ((,class (:foreground ,eucalyptus-shadow))))

   ;; tooltip
   `(tooltip ((,class (:weight bold :foreground ,eucalyptus-black :background ,eucalyptus-tooltip :inherit variable-pitch))))

   ;; region
   `(region ((,class (:background ,eucalyptus-region-1 :extend t))))
   `(secondary-selection ((,class (:background ,eucalyptus-region-2 :extend t))))

   ;; font-lock
   `(font-lock-comment-face ((,class (:foreground ,eucalyptus-fl-comment :weight medium))))
   `(font-lock-string-face ((,class (:foreground ,eucalyptus-fl-string :weight medium))))
   `(font-lock-keyword-face ((,class (:foreground ,eucalyptus-fl-keyword :weight medium))))
   `(font-lock-builtin-face ((,class (:foreground ,eucalyptus-fl-builtin :weight medium))))
   `(font-lock-type-face ((,class (:foreground ,eucalyptus-fl-type :weight medium))))
   `(font-lock-function-name-face ((,class (:foreground ,eucalyptus-fl-function-name :weight medium))))
   `(font-lock-variable-name-face ((,class (:foreground ,eucalyptus-fl-variable-name :weight medium))))
   `(font-lock-constant-face ((,class (:foreground ,eucalyptus-fl-constant :weight medium))))
   `(font-lock-warning-face ((,class (:inherit warning))))
   `(font-lock-punctuation-face ((,class (:foreground ,eucalyptus-fl-punctuation :weight medium))))
   `(font-lock-negation-char-face ((,class (:foreground ,eucalyptus-fl-negation-char :weight medium))))

   ;; cursor
   `(cursor ((,class (:foreground ,eucalyptus-white :background ,eucalyptus-mode-line))))

   ;; fringe
   `(fringe ((,class (:foreground ,eucalyptus-fl-builtin :background ,eucalyptus-bg-1))))

   ;; line-number
   `(line-number ((,class (:foreground ,eucalyptus-fg-1 :inherit default))))
   `(line-number-current-line ((,class (:foreground ,eucalyptus-mode-line :weight bold :inherit (highlight line-number)))))
   `(line-number-minor-tick ((,class (:foreground ,eucalyptus-white :background ,eucalyptus-tab-2 :inherit line-number))))
   `(line-number-major-tick ((,class (:foreground ,eucalyptus-white :background ,eucalyptus-tab-3 :inherit line-number))))

   ;; mode-line
   `(mode-line ((,class (:foreground ,eucalyptus-white :background ,eucalyptus-mode-line
                                                :box ,(if guava-themes-boxed-mode-line
                                                          '(:line-width -1 :style released-button)
                                                        'unspecified)))))
   `(mode-line-inactive ((,class (:background ,eucalyptus-mode-line-inactive :inherit mode-line))))
   `(mode-line-emphasis ((,class (:weight bold))))
   `(mode-line-highlight ((,class (:foreground unspecified :background unspecified :box (:line-width 2 :color "grey40" :style released-button)))))

   ;; minibuffer
   `(minibuffer-prompt ((,class (:weight bold :foreground ,eucalyptus-mode-line))))

   ;; borders
   `(vertical-border ((,class (:foreground ,eucalyptus-mode-line))))

   ;; header-line
   `(header-line ((,class (:background ,eucalyptus-tab-1 :inherit mode-line))))
   `(which-func ((,class (:weight bold :foreground ,eucalyptus-mode-line-modified))))

   ;; tab-bar
   `(tab-bar ((,class (:foreground ,eucalyptus-white :background ,eucalyptus-tab-2 :weight bold :inherit mode-line))))
   `(tab-bar-tab ((,class (:foreground ,eucalyptus-white :background ,eucalyptus-tab-1 :inherit tab-bar))))
   `(tab-bar-tab-inactive ((,class (:foreground ,eucalyptus-white :background ,eucalyptus-tab-2 :inherit tab-bar-tab))))

   ;; tab-line
   `(tab-line ((,class (:foreground ,eucalyptus-white :background ,eucalyptus-tab-2 :weight bold :inherit mode-line))))
   `(tab-line-tab ((,class (:foreground ,eucalyptus-white :background ,eucalyptus-tab-2 :inherit tab-line))))
   `(tab-line-tab-current ((,class (:foreground ,eucalyptus-white :background ,eucalyptus-tab-1 :inherit tab-line-tab))))
   `(tab-line-tab-inactive ((,class (:foreground ,eucalyptus-white :background ,eucalyptus-tab-2 :inherit tab-line-tab))))
   `(tab-line-tab-inactive-alternate ((,class (:foreground ,eucalyptus-white :background ,eucalyptus-tab-3 :inherit tab-line-tab))))
   `(tab-line-tab-modified ((,class (:foreground ,eucalyptus-mode-line-modified :weight bold))))
   `(tab-line-tab-special ((,class (:slant italic :weight bold))))
   `(tab-line-highlight ((,class (:foreground unspecified :background unspecified :box (:line-width 2 :style released-button)))))

   ;; parentheses
   `(show-paren-match ((,class (:foreground ,eucalyptus-bg-1 :background ,eucalyptus-paren))))
   `(show-paren-mismatch ((,class (:background ,eucalyptus-error :inherit show-paren-match))))

   ;; trailing whitespaces
   `(trailing-whitespace ((,class (:background ,eucalyptus-error))))

   ;; links
   `(link ((,class (:foreground ,eucalyptus-cyan :underline t :weight bold))))
   `(link-visited ((,class (:foreground ,eucalyptus-dark-cyan :underline t :weight bold))))

   ;; outline
   `(outline-1 ((,class (:foreground ,eucalyptus-alt-deep-blue :weight medium))))
   `(outline-2 ((,class (:foreground ,eucalyptus-alt-green :weight medium))))
   `(outline-3 ((,class (:foreground ,eucalyptus-deep-blue :weight medium))))
   `(outline-4 ((,class (:foreground ,eucalyptus-deep-red :weight medium))))
   `(outline-5 ((,class (:inherit outline-1))))
   `(outline-6 ((,class (:inherit outline-2))))
   `(outline-7 ((,class (:inherit outline-3))))
   `(outline-8 ((,class (:inherit outline-4))))

   ;; homoglyph, escape-glyph, nobreak-space (C-x 8 RET "FORM FEED") (C-x 8 RET "NO-BREAK SPACE")
   `(homoglyph ((,class (:foreground ,eucalyptus-cyan))))
   `(escape-glyph ((,class (:inherit homoglyph))))
   `(nobreak-space ((,class (:box (:line-width (2 . 2)) :inherit homoglyph))))
   `(nobreak-hyphen ((,class (:inherit homoglyph))))

   ;; pulse-highlight-start-face
   ;; M-: (pulse-momentary-highlight-region (point-min) (point-max))
   `(pulse-highlight-start-face ((,class (:background ,eucalyptus-cyan))))

   ;; help-key-binding
   `(help-key-binding ((,class (:foreground ,eucalyptus-dark-cyan :background "grey96" :box (:line-width (-1 . -1) :color "grey80") :inherit fixed-pitch))))

   ;; diff
   `(diff-added ((,class (:foreground ,eucalyptus-black :background ,eucalyptus-diff-added :extend t :inherit diff-changed))))
   `(diff-removed ((,class (:foreground ,eucalyptus-black :background ,eucalyptus-diff-removed :extend t :inherit diff-changed))))
   `(diff-refine-added ((,class (:foreground ,eucalyptus-black :background ,eucalyptus-diff-refine-added :inherit diff-refine-changed))))
   `(diff-refine-removed ((,class (:foreground ,eucalyptus-black :background ,eucalyptus-diff-refine-removed :inherit diff-refine-changed))))
   `(diff-header ((,class (:foreground ,eucalyptus-black :background ,eucalyptus-diff-header :extend t))))
   `(diff-file-header ((,class (:weight bold :foreground ,eucalyptus-black :background ,eucalyptus-diff-file-header :extend t))))
   `(diff-context ((,class (:foreground ,eucalyptus-black :background ,eucalyptus-diff-context :extend t))))

   ;; smerge
   `(smerge-lower ((,class (:extend t :inherit diff-added))))
   `(smerge-upper ((,class (:extend t :inherit diff-removed))))
   `(smerge-markers ((,class (:extend t :inherit diff-context))))
   `(smerge-refined-added ((,class (:extend t :inherit diff-refine-added))))
   `(smerge-refined-removed ((,class (:extend t :inherit diff-refine-removed))))
   `(smerge-base ((,class (:foreground ,eucalyptus-black :background ,eucalyptus-smerge-base :extend t))))

   ;; completions
   `(completions-highlight ((,class (:weight medium :background ,eucalyptus-hl-2 :inherit highlight))))
   `(completions-common-part ((,class (:foreground ,eucalyptus-change :weight bold))))
   `(completions-first-difference ((,class (:foreground ,eucalyptus-error :weight bold))))

   ;; org-faces
   `(org-todo ((,class (:foreground ,eucalyptus-error :weight bold))))
   `(org-done ((,class (:foreground ,eucalyptus-success :weight bold))))
   `(org-hide ((,class (:foreground ,eucalyptus-bg-1))))
   `(org-table ((,class (:foreground ,eucalyptus-alt-deep-blue))))
   `(org-table-header ((,class (:inverse-video t :inherit org-table))))
   `(org-date ((,class (:foreground ,eucalyptus-deep-purple))))
   `(org-date-selected ((,class (:foreground unspecified :inverse-video t :inherit org-date))))
   `(org-headline-todo ((,class (:foreground ,eucalyptus-tetradic-b-2))))
   `(org-headline-done ((,class (:foreground ,eucalyptus-tetradic-b-1))))
   `(org-document-title ((,class (:inherit font-lock-keyword-face))))
   `(org-document-info-keyword ((,class (:inherit shadow))))
   `(org-meta-line ((,class (:inherit font-lock-comment-face))))
   `(org-ellipsis ((,class (:foreground unspecified :underline nil))))

   ;; window-divider
   `(window-divider ((,class (:foreground ,eucalyptus-tab-3))))
   `(window-divider-first-pixel ((,class (:inherit window-divider))))
   `(window-divider-last-pixel ((,class (:inherit window-divider))))

   ;; isearch (use "M-x isearch-forward-regexp foo-\([0-9]+\)\([a-z]+\)\([0-9]+\)" to check the group faces)
   `(isearch ((,class (:foreground ,eucalyptus-white :background ,eucalyptus-tetradic-b-2))))
   `(isearch-fail ((,class (:foreground ,eucalyptus-white :background ,eucalyptus-error))))
   `(lazy-highlight ((,class (:foreground ,eucalyptus-white :background ,eucalyptus-tetradic-b-3))))
   `(isearch-group-1 ((,class (:foreground ,eucalyptus-white :background ,eucalyptus-tetradic-b-0))))
   `(isearch-group-2 ((,class (:foreground ,eucalyptus-white :background ,eucalyptus-tetradic-b-1))))

   ;; replace (use "M-x occur" to check the match face)
   `(query-replace ((,class (:inherit isearch))))
   `(match ((,class (:inherit lazy-highlight))))

   ;; re-builder
   `(reb-match-0 ((,class (:background ,eucalyptus-tetradic-b-0 :foreground ,eucalyptus-white))))
   `(reb-match-1 ((,class (:background ,eucalyptus-tetradic-b-1 :foreground ,eucalyptus-white))))
   `(reb-match-2 ((,class (:background ,eucalyptus-tetradic-b-2 :foreground ,eucalyptus-white))))
   `(reb-match-3 ((,class (:background ,eucalyptus-tetradic-b-3 :foreground ,eucalyptus-white))))

   ;; custom
   ;; (progn (setopt custom-raised-buttons nil) (setq mouse-highlight t))
   `(custom-button ((,class (:foreground ,eucalyptus-white :background ,eucalyptus-mode-line :box (:line-width 2 :style released-button)))))
   `(custom-button-pressed ((,class (:foreground ,eucalyptus-white :background ,eucalyptus-mode-line :box (:line-width 2 :style pressed-button)))))
   `(custom-button-mouse ((,class (:foreground ,eucalyptus-white :background ,eucalyptus-tab-3 :box (:line-width 2 :style released-button)))))
   `(custom-button-unraised ((,class (:foreground ,eucalyptus-mode-line :inherit underline))))
   `(custom-button-pressed-unraised ((,class (:foreground ,eucalyptus-bell :inherit custom-button-unraised))))
   `(custom-comment ((,class (:background ,eucalyptus-tab-3))))
   `(custom-variable-tag ((,class (:weight bold :foreground ,eucalyptus-tab-2))))
   `(custom-group-tag ((,class (:height 1.2 :inherit (custom-variable-tag variable-pitch)))))
   `(custom-state ((,class (:foreground ,eucalyptus-fl-keyword))))

   ;; widget
   `(widget-field ((,class (:background ,eucalyptus-tab-3 :box (:line-width (1 . -1) :color "gray46") :extend t))))
   `(widget-single-line-field ((,class (:background ,eucalyptus-tab-3))))

   ;; package
   `(package-status-dependency ((,class (:inherit (font-lock-string-face)))))
   `(package-mark-install-line ((,class (:foreground ,eucalyptus-success :background ,eucalyptus-hl-2 :extend t))))
   `(package-mark-delete-line ((,class (:foreground ,eucalyptus-error :background ,eucalyptus-hl-2 :extend t))))

   ;; icomplete
   `(icomplete-first-match ((,class (:foreground ,eucalyptus-mode-line :inherit bold))))
   `(icomplete-selected-match ((,class (:weight medium :background ,eucalyptus-hl-2 :extend t :inherit highlight))))

   ;; bookmark
   `(bookmark-face ((,class (:foreground ,eucalyptus-mode-line :distant-foreground unspecified))))
   `(bookmark-menu-bookmark ((,class (:weight bold :inherit bookmark-face))))

   ;; flymake
   `(flymake-note ((,class (:underline (:style wave :color ,eucalyptus-success)))))
   `(flymake-warning ((,class (:underline (:style wave :color ,eucalyptus-warning)))))
   `(flymake-error ((,class (:underline (:style wave :color ,eucalyptus-error)))))

   ;; eww
   `(eww-valid-certificate ((,class (:weight bold :foreground ,eucalyptus-success))))
   `(eww-invalid-certificate ((,class (:weight bold :foreground ,eucalyptus-error))))
   ;; Example of eww-form-text: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-text ((,class (:foreground ,eucalyptus-fg-1 :background ,eucalyptus-tab-3 :box (:line-width 1)))))
   ;; Example of eww-form-file: https://html.com/input-type-file/
   `(eww-form-file ((,class (:foreground ,eucalyptus-fg-1 :background ,eucalyptus-tab-2 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-select: http://savannah.gnu.org/projects/emacs/
   ;; Example of eww-form-select: https://git.kernel.org/pub/scm/editors/uemacs/uemacs.git/
   `(eww-form-select ((,class (:foreground ,eucalyptus-white :background ,eucalyptus-tab-1 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-submit: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-submit ((,class (:foreground ,eucalyptus-fg-1 :background ,eucalyptus-tab-2 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-checkbox: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-checkbox ((,class (:foreground ,eucalyptus-white :background ,eucalyptus-tab-1 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-textarea: https://en.wikipedia.org/w/index.php?title=Main_Page&action=edit
   `(eww-form-textarea ((,class (:foreground ,eucalyptus-fg-1 :background ,eucalyptus-tab-3 :box (:line-width 1 :color ,eucalyptus-tab-1)))))


   ;; third-party packages

   ;; guava-themes
   `(guava-themes-visible-bell ((,class (:foreground ,eucalyptus-white :background ,eucalyptus-bell))))

   ;; diff-hl
   `(diff-hl-change ((,class (:foreground ,eucalyptus-shadow :background ,eucalyptus-change))))
   `(diff-hl-insert ((,class (:foreground ,eucalyptus-shadow :background ,eucalyptus-success))))
   `(diff-hl-delete ((,class (:foreground ,eucalyptus-shadow :background ,eucalyptus-error))))

   ;; elfeed
   `(elfeed-search-tag-face ((,class (:foreground ,eucalyptus-light-blue))))
   `(elfeed-search-date-face ((,class (:foreground ,eucalyptus-fg-1))))
   `(elfeed-search-feed-face ((,class (:foreground ,eucalyptus-deep-blue))))
   `(elfeed-search-title-face ((,class (:foreground ,eucalyptus-gray))))
   `(elfeed-search-unread-title-face ((,class (:weight bold :foreground ,eucalyptus-green))))
   `(elfeed-search-filter-face ((,class (:weight bold :foreground ,eucalyptus-tetradic-a-1))))
   `(elfeed-search-last-update-face ((,class (:weight bold :foreground ,eucalyptus-tetradic-a-1))))
   `(elfeed-search-unread-count-face ((,class (:weight bold :foreground ,eucalyptus-tetradic-a-1))))

   `(elfeed-show-header-face ((,class (:inherit elfeed-search-date-face))))
   `(elfeed-show-author-face ((,class (:inherit elfeed-search-unread-title-face))))
   `(elfeed-show-title-face ((,class (:inherit elfeed-search-unread-title-face))))
   `(elfeed-show-date-face ((,class (:inherit elfeed-search-feed-face))))
   `(elfeed-show-feed-face ((,class (:inherit elfeed-search-feed-face))))
   `(elfeed-show-tags-face ((,class (:inherit elfeed-search-tag-face))))

   `(elfeed-log-info-level-face ((,class (:foreground ,eucalyptus-success))))
   `(elfeed-log-debug-level-face ((,class (:foreground ,eucalyptus-change))))
   `(elfeed-log-warn-level-face ((,class (:foreground ,eucalyptus-warning))))
   `(elfeed-log-error-level-face ((,class (:foreground ,eucalyptus-error))))

   ;; doom-modeline
   ;; doom-modeline-buffer-file-name-style
   `(doom-modeline-project-name ((,class (:foreground ,eucalyptus-tetradic-a-3 :inherit (doom-modeline bold italic)))))
   `(doom-modeline-project-dir ((,class (:foreground ,eucalyptus-tetradic-a-3 :inherit (doom-modeline bold)))))
   `(doom-modeline-project-root-dir ((,class (:foreground ,eucalyptus-tetradic-a-2 :inherit (doom-modeline bold)))))
   `(doom-modeline-project-parent-dir ((,class (:foreground ,eucalyptus-tetradic-a-2 :inherit (doom-modeline bold)))))
   `(doom-modeline-buffer-minor-mode ((,class (:foreground ,eucalyptus-tetradic-a-1 :inherit (doom-modeline)))))
   `(doom-modeline-buffer-modified ((,class (:foreground ,eucalyptus-tetradic-a-0 :inherit (doom-modeline warning bold)))))
   `(doom-modeline-overwrite ((,class (:foreground ,eucalyptus-tetradic-a-2 :inherit (doom-modeline-urgent)))))

   ;; vertico
   `(vertico-current ((,class (:weight medium :background ,eucalyptus-hl-2 :extend t :inherit highlight))))

   ;; corfu
   `(corfu-default ((,class (:foreground ,eucalyptus-fg-1 :background ,eucalyptus-bg-1))))
   `(corfu-current ((,class (:weight medium :background ,eucalyptus-hl-2 :extend t :inherit highlight))))
   `(corfu-bar ((,class (:background ,eucalyptus-shadow))))
   `(corfu-border ((,class (:background ,eucalyptus-shadow))))

   ;; orderless
   `(orderless-match-face-0 ((,class (:foreground ,eucalyptus-tetradic-b-0 :weight bold))))
   `(orderless-match-face-1 ((,class (:foreground ,eucalyptus-tetradic-b-1 :weight bold))))
   `(orderless-match-face-2 ((,class (:foreground ,eucalyptus-tetradic-b-2 :weight bold))))
   `(orderless-match-face-3 ((,class (:foreground ,eucalyptus-tetradic-b-3 :weight bold))))

   ;; prescient (vertico-prescient-enable-filtering, corfu-prescient-enable-filtering)
   `(prescient-primary-highlight ((,class (:foreground ,eucalyptus-complementary-a-0 :weight bold))))
   `(prescient-secondary-highlight ((,class (:foreground ,eucalyptus-complementary-a-1 :underline t :weight bold))))

   ;; envrc
   `(envrc-mode-line-error-face ((,class (:inherit error))))
   `(envrc-mode-line-denied-face ((,class (:inherit warning))))
   `(envrc-mode-line-on-face ((,class (:inherit success))))
   `(envrc-mode-line-none-face ((,class (:inherit warning))))
   `(envrc-mode-line-running-face ((,class (:inherit warning))))

   ;; devdocs
   `(devdocs-code-block ((,class (:weight bold :background ,eucalyptus-hl-1 :extend t))))

   ;; pdf-tools
   `(pdf-view-region ((,class (:foreground ,eucalyptus-white :background ,eucalyptus-tetradic-b-3 :inherit region))))

   ;; idle-highlight
   `(idle-highlight ((,class (:foreground ,eucalyptus-fg-1 :background ,eucalyptus-hl-2 :inherit region))))

   ;; keycast
   `(keycast-command ((,class (:weight bold))))
   `(keycast-key ((,class (:foreground ,eucalyptus-white :background ,eucalyptus-tab-3 :box (:line-width -3 :style released-button) :inherit fixed-pitch))))

   ;; nerd-icons
   ;; nerd-icons-completion
   `(nerd-icons-completion-dir-face ((,class (:foreground unspecified :inherit font-lock-function-name-face))))))


(provide-theme 'guava-themes-eucalyptus)

;; Local Variables:
;; no-byte-compile: t
;; End:

;;; guava-themes-eucalyptus-theme.el ends here
