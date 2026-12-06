;;; guava-themes-jacaranda-theme.el --- A theme inspired by jacaranda colors -*- lexical-binding: t; -*-

;; Copyright (C) 2025-2026

;; Author: Geralld Borbón <geralldborbon@gmail.com>
;; Created: Dec 27, 2025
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
;; A theme inspired by jacaranda colors.
;;
;;; Code:

(require 'guava-themes)

(deftheme guava-themes-jacaranda
  "A theme inspired by jacaranda colors."
  :background-mode 'light
  :family 'guava-themes
  :kind 'color-scheme)

(let* (
       (class '((class color) (min-colors 257)))

       ;; Effective colors
       (jacaranda-black                     "#000000")
       (jacaranda-white                     "#FFFFFF")

       (jacaranda-light-green               "#52aa63")
       (jacaranda-green                     "#8ec654")
       (jacaranda-deep-green                "#267a63")
       (jacaranda-oceanic-green             "#10a575")
       (jacaranda-gray-green                "#646e64")

       (jacaranda-orange                    "#ff9f79")
       (jacaranda-red                       "#af2a36")

       (jacaranda-light-blue                "#699be1")
       (jacaranda-blue                      "#4b7dc3")
       (jacaranda-deep-blue                 "#3246e3")
       (jacaranda-cyan                      "#00afaf")
       (jacaranda-dark-cyan                 "#005f5f")

       (jacaranda-purple                    "#aa69e6")
       (jacaranda-deep-purple               "#640cbe")
       (jacaranda-purple-red                "#8b2252")
       (jacaranda-purple-blue               "#655db0")

       ;; Harmonic colors
       (jacaranda-complementary-a-0         "#4680DE")
       (jacaranda-complementary-a-1         "#DE4680")

       (jacaranda-tetradic-a-0              "#FFAA8D")
       (jacaranda-tetradic-a-1              "#8DE3FF")
       (jacaranda-tetradic-a-2              "#AAFF8D")
       (jacaranda-tetradic-a-3              "#E38DFF")

       (jacaranda-tetradic-b-0              "#9D50B4")
       (jacaranda-tetradic-b-1              "#67B450")
       (jacaranda-tetradic-b-2              "#B46B50")
       (jacaranda-tetradic-b-3              "#5099B4")

       ;; Symbolic colors
       (jacaranda-mode-line                 jacaranda-purple-blue)
       (jacaranda-mode-line-inactive        jacaranda-purple)
       (jacaranda-mode-line-modified        jacaranda-tetradic-a-0)

       (jacaranda-fg-1                      "#000000")
       (jacaranda-fg-2                      "#3c3c3c")
       (jacaranda-bg-1                      "#e9d9f9")
       (jacaranda-hl-1                      (guava-themes--add-offsets-to-hex jacaranda-bg-1 -20 -20 -20))
       (jacaranda-hl-2                      (guava-themes--color-interpolation jacaranda-bg-1 jacaranda-mode-line 0.20))
       (jacaranda-shadow                    "#898989")
       (jacaranda-tooltip                   "#ffffe0")
       (jacaranda-region-1                  "#be87e6")
       (jacaranda-region-2                  "#ff9f79")
       (jacaranda-paren                     jacaranda-mode-line)
       (jacaranda-bell                      "#7EB05D")

       (jacaranda-tab-1                     jacaranda-mode-line)
       (jacaranda-tab-2                     jacaranda-mode-line-inactive)
       (jacaranda-tab-3                     "#be87e6")

       (jacaranda-error                     "#FF0000")
       (jacaranda-warning                   "#ebb515")
       (jacaranda-success                   "#00c200")
       (jacaranda-change                    "#4534e3")

       (jacaranda-diff-added                "#c8f0c8")
       (jacaranda-diff-removed              "#f0c8c8")
       (jacaranda-diff-refine-added         "#78f078")
       (jacaranda-diff-refine-removed       "#f07878")
       (jacaranda-diff-header               "#b4b4b4")
       (jacaranda-diff-file-header          "#8c8c8c")
       (jacaranda-diff-context              "#dcdcdc")
       (jacaranda-smerge-base               "#C8C8F0")

       (jacaranda-fl-comment                jacaranda-deep-green)
       (jacaranda-fl-string                 jacaranda-purple-red)
       (jacaranda-fl-keyword                jacaranda-deep-purple)
       (jacaranda-fl-builtin                jacaranda-purple-blue)
       (jacaranda-fl-type                   jacaranda-blue)
       (jacaranda-fl-function-name          jacaranda-deep-blue)
       (jacaranda-fl-variable-name          jacaranda-light-blue)
       (jacaranda-fl-constant               jacaranda-oceanic-green)
       (jacaranda-fl-warning                jacaranda-warning)
       (jacaranda-fl-punctuation            jacaranda-fg-2)
       (jacaranda-fl-negation-char          jacaranda-red))

  (custom-theme-set-faces
   'guava-themes-jacaranda

   ;; built-in faces

   ;; default
   `(default ((,class (:foreground ,jacaranda-fg-1 :background ,jacaranda-bg-1))))

   ;; error, warning, success
   `(error ((,class (:foreground ,jacaranda-error :weight bold))))
   `(warning ((,class (:foreground ,jacaranda-warning :weight bold))))
   `(success ((,class (:foreground ,jacaranda-success :weight bold))))

   ;; highlight
   `(highlight ((,class (:background ,jacaranda-hl-1))))

   ;; shadow
   `(shadow ((,class (:foreground ,jacaranda-shadow))))

   ;; tooltip
   `(tooltip ((,class (:weight bold :foreground ,jacaranda-black :background ,jacaranda-tooltip :inherit variable-pitch))))

   ;; region
   `(region ((,class (:background ,jacaranda-region-1 :extend t))))
   `(secondary-selection ((,class (:background ,jacaranda-region-2 :extend t))))

   ;; font-lock
   `(font-lock-comment-face ((,class (:foreground ,jacaranda-fl-comment :weight medium))))
   `(font-lock-string-face ((,class (:foreground ,jacaranda-fl-string :weight medium))))
   `(font-lock-keyword-face ((,class (:foreground ,jacaranda-fl-keyword :weight medium))))
   `(font-lock-builtin-face ((,class (:foreground ,jacaranda-fl-builtin :weight medium))))
   `(font-lock-type-face ((,class (:foreground ,jacaranda-fl-type :weight medium))))
   `(font-lock-function-name-face ((,class (:foreground ,jacaranda-fl-function-name :weight medium))))
   `(font-lock-variable-name-face ((,class (:foreground ,jacaranda-fl-variable-name :weight medium))))
   `(font-lock-constant-face ((,class (:foreground ,jacaranda-fl-constant :weight medium))))
   `(font-lock-warning-face ((,class (:inherit warning))))
   `(font-lock-punctuation-face ((,class (:foreground ,jacaranda-fl-punctuation :weight medium))))
   `(font-lock-negation-char-face ((,class (:foreground ,jacaranda-fl-negation-char :weight medium))))

   ;; cursor
   `(cursor ((,class (:foreground ,jacaranda-white :background ,jacaranda-mode-line))))

   ;; fringe
   `(fringe ((,class (:foreground ,jacaranda-fl-builtin :background ,jacaranda-bg-1))))

   ;; line-number
   `(line-number ((,class (:foreground ,jacaranda-fg-1 :inherit default))))
   `(line-number-current-line ((,class (:foreground ,jacaranda-mode-line :weight bold :inherit (highlight line-number)))))
   `(line-number-minor-tick ((,class (:foreground ,jacaranda-white :background ,jacaranda-tab-2 :inherit line-number))))
   `(line-number-major-tick ((,class (:foreground ,jacaranda-white :background ,jacaranda-tab-3 :inherit line-number))))

   ;; mode-line
   `(mode-line ((,class (:foreground ,jacaranda-white :background ,jacaranda-mode-line
                                               :box ,(if guava-themes-boxed-mode-line
                                                         '(:line-width -1 :style released-button)
                                                       'unspecified)))))
   `(mode-line-inactive ((,class (:background ,jacaranda-mode-line-inactive :inherit mode-line))))
   `(mode-line-emphasis ((,class (:weight bold))))
   `(mode-line-highlight ((,class (:foreground unspecified :background unspecified :box (:line-width 2 :color "grey40" :style released-button)))))

   ;; minibuffer
   `(minibuffer-prompt ((,class (:weight bold :foreground ,jacaranda-mode-line))))

   ;; borders
   `(vertical-border ((,class (:foreground ,jacaranda-mode-line))))

   ;; header-line
   `(header-line ((,class (:background ,jacaranda-tab-1 :inherit mode-line))))
   `(which-func ((,class (:weight bold :foreground ,jacaranda-mode-line-modified))))

   ;; tab-bar
   `(tab-bar ((,class (:foreground ,jacaranda-white :background ,jacaranda-tab-2 :weight bold :inherit mode-line))))
   `(tab-bar-tab ((,class (:foreground ,jacaranda-white :background ,jacaranda-tab-1 :inherit tab-bar))))
   `(tab-bar-tab-inactive ((,class (:foreground ,jacaranda-white :background ,jacaranda-tab-2 :inherit tab-bar-tab))))

   ;; tab-line
   `(tab-line ((,class (:foreground ,jacaranda-white :background ,jacaranda-tab-2 :weight bold :inherit mode-line))))
   `(tab-line-tab ((,class (:foreground ,jacaranda-white :background ,jacaranda-tab-2 :inherit tab-line))))
   `(tab-line-tab-current ((,class (:foreground ,jacaranda-white :background ,jacaranda-tab-1 :inherit tab-line-tab))))
   `(tab-line-tab-inactive ((,class (:foreground ,jacaranda-white :background ,jacaranda-tab-2 :inherit tab-line-tab))))
   `(tab-line-tab-inactive-alternate ((,class (:foreground ,jacaranda-white :background ,jacaranda-tab-3 :inherit tab-line-tab))))
   `(tab-line-tab-modified ((,class (:foreground ,jacaranda-mode-line-modified :weight bold))))
   `(tab-line-tab-special ((,class (:slant italic :weight bold))))
   `(tab-line-highlight ((,class (:foreground unspecified :background unspecified :box (:line-width 2 :style released-button)))))

   ;; parentheses
   `(show-paren-match ((,class (:foreground ,jacaranda-bg-1 :background ,jacaranda-paren))))
   `(show-paren-mismatch ((,class (:background ,jacaranda-error :inherit show-paren-match))))

   ;; trailing whitespaces
   `(trailing-whitespace ((,class (:background ,jacaranda-error))))

   ;; links
   `(link ((,class (:foreground ,jacaranda-cyan :underline t :weight bold))))
   `(link-visited ((,class (:foreground ,jacaranda-dark-cyan :underline t :weight bold))))

   ;; outline
   `(outline-1 ((,class (:foreground ,jacaranda-purple :weight medium))))
   `(outline-2 ((,class (:foreground ,jacaranda-light-blue :weight medium))))
   `(outline-3 ((,class (:foreground ,jacaranda-light-green :weight medium))))
   `(outline-4 ((,class (:foreground ,jacaranda-red :weight medium))))
   `(outline-5 ((,class (:inherit outline-1))))
   `(outline-6 ((,class (:inherit outline-2))))
   `(outline-7 ((,class (:inherit outline-3))))
   `(outline-8 ((,class (:inherit outline-4))))

   ;; homoglyph, escape-glyph, nobreak-space (C-x 8 RET "FORM FEED") (C-x 8 RET "NO-BREAK SPACE")
   `(homoglyph ((,class (:foreground ,jacaranda-cyan))))
   `(escape-glyph ((,class (:inherit homoglyph))))
   `(nobreak-space ((,class (:box (:line-width (2 . 2)) :inherit homoglyph))))
   `(nobreak-hyphen ((,class (:inherit homoglyph))))

   ;; pulse-highlight-start-face
   ;; M-: (pulse-momentary-highlight-region (point-min) (point-max))
   `(pulse-highlight-start-face ((,class (:background ,jacaranda-cyan))))

   ;; help-key-binding
   `(help-key-binding ((,class (:foreground ,jacaranda-dark-cyan :background "grey96" :box (:line-width (-1 . -1) :color "grey80") :inherit fixed-pitch))))

   ;; diff
   `(diff-added ((,class (:foreground ,jacaranda-black :background ,jacaranda-diff-added :extend t :inherit diff-changed))))
   `(diff-removed ((,class (:foreground ,jacaranda-black :background ,jacaranda-diff-removed :extend t :inherit diff-changed))))
   `(diff-refine-added ((,class (:foreground ,jacaranda-black :background ,jacaranda-diff-refine-added :inherit diff-refine-changed))))
   `(diff-refine-removed ((,class (:foreground ,jacaranda-black :background ,jacaranda-diff-refine-removed :inherit diff-refine-changed))))
   `(diff-header ((,class (:foreground ,jacaranda-black :background ,jacaranda-diff-header :extend t))))
   `(diff-file-header ((,class (:weight bold :foreground ,jacaranda-black :background ,jacaranda-diff-file-header :extend t))))
   `(diff-context ((,class (:foreground ,jacaranda-black :background ,jacaranda-diff-context :extend t))))

   ;; smerge
   `(smerge-lower ((,class (:extend t :inherit diff-added))))
   `(smerge-upper ((,class (:extend t :inherit diff-removed))))
   `(smerge-markers ((,class (:extend t :inherit diff-context))))
   `(smerge-refined-added ((,class (:extend t :inherit diff-refine-added))))
   `(smerge-refined-removed ((,class (:extend t :inherit diff-refine-removed))))
   `(smerge-base ((,class (:foreground ,jacaranda-black :background ,jacaranda-smerge-base :extend t))))

   ;; completions
   `(completions-highlight ((,class (:weight medium :background ,jacaranda-hl-2 :inherit highlight))))
   `(completions-common-part ((,class (:foreground ,jacaranda-change :weight bold))))
   `(completions-first-difference ((,class (:foreground ,jacaranda-error :weight bold))))

   ;; org-faces
   `(org-todo ((,class (:foreground ,jacaranda-error :weight bold))))
   `(org-done ((,class (:foreground ,jacaranda-success :weight bold))))
   `(org-hide ((,class (:foreground ,jacaranda-bg-1))))
   `(org-table ((,class (:foreground ,jacaranda-purple-blue))))
   `(org-table-header ((,class (:inverse-video t :inherit org-table))))
   `(org-date ((,class (:foreground ,jacaranda-red))))
   `(org-date-selected ((,class (:foreground unspecified :inverse-video t :inherit org-date))))
   `(org-headline-todo ((,class (:foreground ,jacaranda-tetradic-b-2))))
   `(org-headline-done ((,class (:foreground ,jacaranda-tetradic-b-1))))
   `(org-document-title ((,class (:inherit font-lock-keyword-face))))
   `(org-document-info-keyword ((,class (:inherit shadow))))
   `(org-meta-line ((,class (:inherit font-lock-comment-face))))
   `(org-ellipsis ((,class (:foreground unspecified :underline nil))))

   ;; window-divider
   `(window-divider ((,class (:foreground ,jacaranda-tab-3))))
   `(window-divider-first-pixel ((,class (:inherit window-divider))))
   `(window-divider-last-pixel ((,class (:inherit window-divider))))

   ;; isearch (use "M-x isearch-forward-regexp foo-\([0-9]+\)\([a-z]+\)\([0-9]+\)" to check the group faces)
   `(isearch ((,class (:foreground ,jacaranda-white :background ,jacaranda-tetradic-b-2))))
   `(isearch-fail ((,class (:foreground ,jacaranda-white :background ,jacaranda-error))))
   `(lazy-highlight ((,class (:foreground ,jacaranda-white :background ,jacaranda-tetradic-b-3))))
   `(isearch-group-1 ((,class (:foreground ,jacaranda-white :background ,jacaranda-tetradic-b-0))))
   `(isearch-group-2 ((,class (:foreground ,jacaranda-white :background ,jacaranda-tetradic-b-1))))

   ;; replace (use "M-x occur" to check the match face)
   `(query-replace ((,class (:inherit isearch))))
   `(match ((,class (:inherit lazy-highlight))))

   ;; re-builder
   `(reb-match-0 ((,class (:background ,jacaranda-tetradic-b-0 :foreground ,jacaranda-white))))
   `(reb-match-1 ((,class (:background ,jacaranda-tetradic-b-1 :foreground ,jacaranda-white))))
   `(reb-match-2 ((,class (:background ,jacaranda-tetradic-b-2 :foreground ,jacaranda-white))))
   `(reb-match-3 ((,class (:background ,jacaranda-tetradic-b-3 :foreground ,jacaranda-white))))

   ;; custom
   ;; (progn (setopt custom-raised-buttons nil) (setq mouse-highlight t))
   `(custom-button ((,class (:foreground ,jacaranda-white :background ,jacaranda-mode-line :box (:line-width 2 :style released-button)))))
   `(custom-button-pressed ((,class (:foreground ,jacaranda-white :background ,jacaranda-mode-line :box (:line-width 2 :style pressed-button)))))
   `(custom-button-mouse ((,class (:foreground ,jacaranda-white :background ,jacaranda-tab-3 :box (:line-width 2 :style released-button)))))
   `(custom-button-unraised ((,class (:foreground ,jacaranda-mode-line :inherit underline))))
   `(custom-button-pressed-unraised ((,class (:foreground ,jacaranda-bell :inherit custom-button-unraised))))
   `(custom-comment ((,class (:background ,jacaranda-tab-3))))
   `(custom-variable-tag ((,class (:weight bold :foreground ,jacaranda-tab-2))))
   `(custom-group-tag ((,class (:height 1.2 :inherit (custom-variable-tag variable-pitch)))))
   `(custom-state ((,class (:foreground ,jacaranda-fl-keyword))))

   ;; widget
   `(widget-field ((,class (:background ,jacaranda-tab-3 :box (:line-width (1 . -1) :color "gray46") :extend t))))
   `(widget-single-line-field ((,class (:background ,jacaranda-tab-3))))

   ;; package
   `(package-status-dependency ((,class (:inherit (font-lock-string-face)))))
   `(package-mark-install-line ((,class (:foreground ,jacaranda-success :background ,jacaranda-hl-2 :extend t))))
   `(package-mark-delete-line ((,class (:foreground ,jacaranda-error :background ,jacaranda-hl-2 :extend t))))

   ;; icomplete
   `(icomplete-first-match ((,class (:foreground ,jacaranda-mode-line :inherit bold))))
   `(icomplete-selected-match ((,class (:weight medium :background ,jacaranda-hl-2 :extend t :inherit highlight))))

   ;; bookmark
   `(bookmark-face ((,class (:foreground ,jacaranda-mode-line :distant-foreground unspecified))))
   `(bookmark-menu-bookmark ((,class (:weight bold :inherit bookmark-face))))

   ;; flymake
   `(flymake-note ((,class (:underline (:style wave :color ,jacaranda-success)))))
   `(flymake-warning ((,class (:underline (:style wave :color ,jacaranda-warning)))))
   `(flymake-error ((,class (:underline (:style wave :color ,jacaranda-error)))))

   ;; eww
   `(eww-valid-certificate ((,class (:weight bold :foreground ,jacaranda-success))))
   `(eww-invalid-certificate ((,class (:weight bold :foreground ,jacaranda-error))))
   ;; Example of eww-form-text: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-text ((,class (:foreground ,jacaranda-fg-1 :background ,jacaranda-tab-3 :box (:line-width 1)))))
   ;; Example of eww-form-file: https://html.com/input-type-file/
   `(eww-form-file ((,class (:foreground ,jacaranda-fg-1 :background ,jacaranda-tab-2 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-select: http://savannah.gnu.org/projects/emacs/
   ;; Example of eww-form-select: https://git.kernel.org/pub/scm/editors/uemacs/uemacs.git/
   `(eww-form-select ((,class (:foreground ,jacaranda-white :background ,jacaranda-tab-1 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-submit: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-submit ((,class (:foreground ,jacaranda-fg-1 :background ,jacaranda-tab-2 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-checkbox: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-checkbox ((,class (:foreground ,jacaranda-white :background ,jacaranda-tab-1 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-textarea: https://en.wikipedia.org/w/index.php?title=Main_Page&action=edit
   `(eww-form-textarea ((,class (:foreground ,jacaranda-fg-1 :background ,jacaranda-tab-3 :box (:line-width 1 :color ,jacaranda-tab-1)))))


   ;; third-party packages

   ;; guava-themes
   `(guava-themes-visible-bell ((,class (:foreground ,jacaranda-white :background ,jacaranda-bell))))

   ;; diff-hl
   `(diff-hl-change ((,class (:foreground ,jacaranda-shadow :background ,jacaranda-change))))
   `(diff-hl-insert ((,class (:foreground ,jacaranda-shadow :background ,jacaranda-success))))
   `(diff-hl-delete ((,class (:foreground ,jacaranda-shadow :background ,jacaranda-error))))

   ;; elfeed
   `(elfeed-search-tag-face ((,class (:foreground ,jacaranda-purple-red))))
   `(elfeed-search-date-face ((,class (:foreground ,jacaranda-purple-blue))))
   `(elfeed-search-feed-face ((,class (:foreground ,jacaranda-deep-purple))))
   `(elfeed-search-title-face ((,class (:foreground ,jacaranda-gray-green))))
   `(elfeed-search-unread-title-face ((,class (:weight bold :foreground ,jacaranda-deep-green))))
   `(elfeed-search-filter-face ((,class (:weight bold :foreground ,jacaranda-tetradic-a-1))))
   `(elfeed-search-last-update-face ((,class (:weight bold :foreground ,jacaranda-tetradic-a-1))))
   `(elfeed-search-unread-count-face ((,class (:weight bold :foreground ,jacaranda-tetradic-a-1))))

   `(elfeed-show-header-face ((,class (:inherit elfeed-search-date-face))))
   `(elfeed-show-author-face ((,class (:inherit elfeed-search-unread-title-face))))
   `(elfeed-show-title-face ((,class (:inherit elfeed-search-unread-title-face))))
   `(elfeed-show-date-face ((,class (:inherit elfeed-search-feed-face))))
   `(elfeed-show-feed-face ((,class (:inherit elfeed-search-feed-face))))
   `(elfeed-show-tags-face ((,class (:inherit elfeed-search-tag-face))))

   `(elfeed-log-info-level-face ((,class (:foreground ,jacaranda-success))))
   `(elfeed-log-debug-level-face ((,class (:foreground ,jacaranda-change))))
   `(elfeed-log-warn-level-face ((,class (:foreground ,jacaranda-warning))))
   `(elfeed-log-error-level-face ((,class (:foreground ,jacaranda-error))))

   ;; doom-modeline
   ;; doom-modeline-buffer-file-name-style
   `(doom-modeline-project-name ((,class (:foreground ,jacaranda-tetradic-a-3 :inherit (doom-modeline bold italic)))))
   `(doom-modeline-project-dir ((,class (:foreground ,jacaranda-tetradic-a-3 :inherit (doom-modeline bold)))))
   `(doom-modeline-project-root-dir ((,class (:foreground ,jacaranda-tetradic-a-2 :inherit (doom-modeline bold)))))
   `(doom-modeline-project-parent-dir ((,class (:foreground ,jacaranda-tetradic-a-2 :inherit (doom-modeline bold)))))
   `(doom-modeline-buffer-minor-mode ((,class (:foreground ,jacaranda-tetradic-a-1 :inherit (doom-modeline)))))
   `(doom-modeline-buffer-modified ((,class (:foreground ,jacaranda-tetradic-a-0 :inherit (doom-modeline warning bold)))))
   `(doom-modeline-overwrite ((,class (:foreground ,jacaranda-tetradic-a-2 :inherit (doom-modeline-urgent)))))

   ;; vertico
   `(vertico-current ((,class (:weight medium :background ,jacaranda-hl-2 :extend t :inherit highlight))))

   ;; corfu
   `(corfu-default ((,class (:foreground ,jacaranda-fg-1 :background ,jacaranda-bg-1))))
   `(corfu-current ((,class (:weight medium :background ,jacaranda-hl-2 :extend t :inherit highlight))))
   `(corfu-bar ((,class (:background ,jacaranda-shadow))))
   `(corfu-border ((,class (:background ,jacaranda-shadow))))

   ;; orderless
   `(orderless-match-face-0 ((,class (:foreground ,jacaranda-tetradic-b-0 :weight bold))))
   `(orderless-match-face-1 ((,class (:foreground ,jacaranda-tetradic-b-1 :weight bold))))
   `(orderless-match-face-2 ((,class (:foreground ,jacaranda-tetradic-b-2 :weight bold))))
   `(orderless-match-face-3 ((,class (:foreground ,jacaranda-tetradic-b-3 :weight bold))))

   ;; prescient (vertico-prescient-enable-filtering, corfu-prescient-enable-filtering)
   `(prescient-primary-highlight ((,class (:foreground ,jacaranda-complementary-a-0 :weight bold))))
   `(prescient-secondary-highlight ((,class (:foreground ,jacaranda-complementary-a-1 :underline t :weight bold))))

   ;; envrc
   `(envrc-mode-line-error-face ((,class (:inherit error))))
   `(envrc-mode-line-denied-face ((,class (:inherit warning))))
   `(envrc-mode-line-on-face ((,class (:inherit success))))
   `(envrc-mode-line-none-face ((,class (:inherit warning))))
   `(envrc-mode-line-running-face ((,class (:inherit warning))))

   ;; devdocs
   `(devdocs-code-block ((,class (:weight bold :background ,jacaranda-hl-1 :extend t))))

   ;; pdf-tools
   `(pdf-view-region ((,class (:foreground ,jacaranda-white :background ,jacaranda-tetradic-b-3 :inherit region))))

   ;; idle-highlight
   `(idle-highlight ((,class (:foreground ,jacaranda-fg-1 :background ,jacaranda-hl-2 :inherit region))))

   ;; keycast
   `(keycast-command ((,class (:weight bold))))
   `(keycast-key ((,class (:foreground ,jacaranda-white :background ,jacaranda-tab-3 :box (:line-width -3 :style released-button) :inherit fixed-pitch))))

   ;; nerd-icons
   ;; nerd-icons-completion
   `(nerd-icons-completion-dir-face ((,class (:foreground unspecified :inherit font-lock-function-name-face))))))

(provide-theme 'guava-themes-jacaranda)

;; Local Variables:
;; no-byte-compile: t
;; End:

;;; guava-themes-jacaranda-theme.el ends here
