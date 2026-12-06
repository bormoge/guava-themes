;;; guava-themes-citrus-theme.el --- A theme inspired by orange colors -*- lexical-binding: t; -*-

;; Copyright (C) 2025-2026

;; Author: Geralld Borbón <geralldborbon@gmail.com>
;; Created: Feb 15, 2026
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
;; A theme inspired by orange, lime, lemon, and grapefruit colors.
;;
;;; Code:

(require 'guava-themes)

(deftheme guava-themes-citrus
  "A theme inspired by orange, lime, lemon, and grapefruit colors."
  :background-mode 'light
  :family 'guava-themes
  :kind 'color-scheme)

(let* (
       (class '((class color) (min-colors 257)))

       ;; Effective colors
       (citrus-black                     "#000000")
       (citrus-white                     "#edf2ed")

       (citrus-light-green               "#6ea56e")
       (citrus-green-lime                "#589337")
       (citrus-deep-green                "#0a6b0a")
       (citrus-green-blue                "#197d5a")

       (citrus-yellow                    "#f5d49b")
       (citrus-deep-yellow               "#b99869")

       (citrus-red                       "#df352c")
       (citrus-deep-red                  "#a0352c")
       (citrus-orange-red                "#ce462c")
       (citrus-orange-orange             "#f29a43")
       (citrus-deep-orange               "#c85802")

       (citrus-brown                     "#735f50")

       (citrus-light-blue                "#4eb096")
       (citrus-blue                      "#3275a5")
       (citrus-deep-blue                 "#2327dc")
       (citrus-cyan                      "#00a5a5")
       (citrus-dark-cyan                 "#005f5f")

       (citrus-light-purple              "#bec8ff")
       (citrus-deep-purple               "#6d4393")
       (citrus-purple-red                "#77003a")

       ;; Harmonic colors
       (citrus-complementary-a-0         "#4680DE")
       (citrus-complementary-a-1         "#DE4680")

       (citrus-tetradic-a-0              "#E6F0B4")
       (citrus-tetradic-a-1              "#B4F0DC")
       (citrus-tetradic-a-2              "#BEB4F0")
       (citrus-tetradic-a-3              "#F0B4C8")

       (citrus-tetradic-b-0              "#7B6EAA")
       (citrus-tetradic-b-1              "#9DAA6E")
       (citrus-tetradic-b-2              "#AA6E7F")
       (citrus-tetradic-b-3              "#6EAA99")

       ;; Symbolic colors
       (citrus-mode-line                 citrus-green-lime)
       (citrus-mode-line-inactive        citrus-light-green)
       (citrus-mode-line-modified        citrus-tetradic-a-0)

       (citrus-fg-1                      "#000000")
       (citrus-fg-2                      "#3c3c3c")
       (citrus-bg-1                      "#edf2ed")
       (citrus-hl-1                      (guava-themes--add-offsets-to-hex citrus-bg-1 -20 -20 -20))
       (citrus-hl-2                      (guava-themes--color-interpolation citrus-bg-1 citrus-mode-line 0.25))
       (citrus-shadow                    "#6b6b6b")
       (citrus-tooltip                   "#ffffe0")
       (citrus-region-1                  "#f5d49b")
       (citrus-region-2                  "#f29a43")
       (citrus-paren                     citrus-mode-line)
       (citrus-bell                      "#933787")

       (citrus-tab-1                     citrus-orange-red)
       (citrus-tab-2                     citrus-orange-orange)
       (citrus-tab-3                     "#f26e43")

       (citrus-error                     "#FF0000")
       (citrus-warning                   "#ffbe00")
       (citrus-success                   "#2bdc26")
       (citrus-change                    "#2327dc")

       (citrus-diff-added                "#c8f0c8")
       (citrus-diff-removed              "#f0c8c8")
       (citrus-diff-refine-added         "#78f078")
       (citrus-diff-refine-removed       "#f07878")
       (citrus-diff-header               "#b4b4b4")
       (citrus-diff-file-header          "#8c8c8c")
       (citrus-diff-context              "#dcdcdc")
       (citrus-smerge-base               "#C8C8F0")

       (citrus-fl-comment                citrus-green-blue)
       (citrus-fl-string                 citrus-light-green)
       (citrus-fl-keyword                citrus-red)
       (citrus-fl-builtin                citrus-deep-orange)
       (citrus-fl-type                   citrus-blue)
       (citrus-fl-function-name          citrus-deep-green)
       (citrus-fl-variable-name          citrus-green-lime)
       (citrus-fl-constant               citrus-deep-blue)
       (citrus-fl-warning                citrus-warning)
       (citrus-fl-punctuation            citrus-fg-2)
       (citrus-fl-negation-char          citrus-purple-red))

  (custom-theme-set-faces
   'guava-themes-citrus

   ;; built-in faces

   ;; default
   `(default ((,class (:foreground ,citrus-fg-1 :background ,citrus-bg-1))))

   ;; error, warning, success
   `(error ((,class (:foreground ,citrus-error :weight bold))))
   `(warning ((,class (:foreground ,citrus-warning :weight bold))))
   `(success ((,class (:foreground ,citrus-success :weight bold))))

   ;; highlight
   `(highlight ((,class (:background ,citrus-hl-1))))

   ;; shadow
   `(shadow ((,class (:foreground ,citrus-shadow))))

   ;; tooltip
   `(tooltip ((,class (:weight bold :foreground ,citrus-black :background ,citrus-tooltip :inherit variable-pitch))))

   ;; region
   `(region ((,class (:background ,citrus-region-1 :extend t))))
   `(secondary-selection ((,class (:background ,citrus-region-2 :extend t))))

   ;; font-lock
   `(font-lock-comment-face ((,class (:foreground ,citrus-fl-comment :weight medium))))
   `(font-lock-string-face ((,class (:foreground ,citrus-fl-string :weight medium))))
   `(font-lock-keyword-face ((,class (:foreground ,citrus-fl-keyword :weight medium))))
   `(font-lock-builtin-face ((,class (:foreground ,citrus-fl-builtin :weight medium))))
   `(font-lock-type-face ((,class (:foreground ,citrus-fl-type :weight medium))))
   `(font-lock-function-name-face ((,class (:foreground ,citrus-fl-function-name :weight medium))))
   `(font-lock-variable-name-face ((,class (:foreground ,citrus-fl-variable-name :weight medium))))
   `(font-lock-constant-face ((,class (:foreground ,citrus-fl-constant :weight medium))))
   `(font-lock-warning-face ((,class (:inherit warning))))
   `(font-lock-punctuation-face ((,class (:foreground ,citrus-fl-punctuation :weight medium))))
   `(font-lock-negation-char-face ((,class (:foreground ,citrus-fl-negation-char :weight medium))))

   ;; cursor
   `(cursor ((,class (:foreground ,citrus-white :background ,citrus-mode-line))))

   ;; fringe
   `(fringe ((,class (:foreground ,citrus-fl-builtin :background ,citrus-bg-1))))

   ;; line-number
   `(line-number ((,class (:foreground ,citrus-fg-1 :inherit default))))
   `(line-number-current-line ((,class (:foreground ,citrus-tab-1 :weight bold :inherit (highlight line-number)))))
   `(line-number-minor-tick ((,class (:foreground ,citrus-white :background ,citrus-tab-2 :inherit line-number))))
   `(line-number-major-tick ((,class (:foreground ,citrus-white :background ,citrus-tab-3 :inherit line-number))))

   ;; mode-line
   `(mode-line ((,class (:foreground ,citrus-white :background ,citrus-mode-line
                                            :box ,(if guava-themes-boxed-mode-line
                                                      '(:line-width -1 :style released-button)
                                                    'unspecified)))))
   `(mode-line-inactive ((,class (:background ,citrus-mode-line-inactive :inherit mode-line))))
   `(mode-line-emphasis ((,class (:weight bold))))
   `(mode-line-highlight ((,class (:foreground unspecified :background unspecified :box (:line-width 2 :color "grey40" :style released-button)))))

   ;; minibuffer
   `(minibuffer-prompt ((,class (:weight bold :foreground ,citrus-mode-line))))

   ;; borders
   `(vertical-border ((,class (:foreground ,citrus-mode-line))))

   ;; header-line
   `(header-line ((,class (:background ,citrus-tab-1 :inherit mode-line))))
   `(which-func ((,class (:weight bold :foreground ,citrus-mode-line-modified))))

   ;; tab-bar
   `(tab-bar ((,class (:foreground ,citrus-white :background ,citrus-tab-2 :weight bold :inherit mode-line))))
   `(tab-bar-tab ((,class (:foreground ,citrus-white :background ,citrus-tab-1 :inherit tab-bar))))
   `(tab-bar-tab-inactive ((,class (:foreground ,citrus-white :background ,citrus-tab-2 :inherit tab-bar-tab))))

   ;; tab-line
   `(tab-line ((,class (:foreground ,citrus-white :background ,citrus-tab-2 :weight bold :inherit mode-line))))
   `(tab-line-tab ((,class (:foreground ,citrus-white :background ,citrus-tab-2 :inherit tab-line))))
   `(tab-line-tab-current ((,class (:foreground ,citrus-white :background ,citrus-tab-1 :inherit tab-line-tab))))
   `(tab-line-tab-inactive ((,class (:foreground ,citrus-white :background ,citrus-tab-2 :inherit tab-line-tab))))
   `(tab-line-tab-inactive-alternate ((,class (:foreground ,citrus-white :background ,citrus-tab-3 :inherit tab-line-tab))))
   `(tab-line-tab-modified ((,class (:foreground ,citrus-mode-line-modified :weight bold))))
   `(tab-line-tab-special ((,class (:slant italic :weight bold))))
   `(tab-line-highlight ((,class (:foreground unspecified :background unspecified :box (:line-width 2 :style released-button)))))

   ;; parentheses
   `(show-paren-match ((,class (:foreground ,citrus-bg-1 :background ,citrus-paren))))
   `(show-paren-mismatch ((,class (:background ,citrus-error :inherit show-paren-match))))

   ;; trailing whitespaces
   `(trailing-whitespace ((,class (:background ,citrus-error))))

   ;; links
   `(link ((,class (:foreground ,citrus-cyan :underline t :weight bold))))
   `(link-visited ((,class (:foreground ,citrus-dark-cyan :underline t :weight bold))))

   ;; outline
   `(outline-1 ((,class (:foreground ,citrus-blue :weight medium))))
   `(outline-2 ((,class (:foreground ,citrus-green-blue :weight medium))))
   `(outline-3 ((,class (:foreground ,citrus-deep-purple :weight medium))))
   `(outline-4 ((,class (:foreground ,citrus-deep-red :weight medium))))
   `(outline-5 ((,class (:inherit outline-1))))
   `(outline-6 ((,class (:inherit outline-2))))
   `(outline-7 ((,class (:inherit outline-3))))
   `(outline-8 ((,class (:inherit outline-4))))

   ;; homoglyph, escape-glyph, nobreak-space (C-x 8 RET "FORM FEED") (C-x 8 RET "NO-BREAK SPACE")
   `(homoglyph ((,class (:foreground ,citrus-cyan))))
   `(escape-glyph ((,class (:inherit homoglyph))))
   `(nobreak-space ((,class (:box (:line-width (2 . 2)) :inherit homoglyph))))
   `(nobreak-hyphen ((,class (:inherit homoglyph))))

   ;; pulse-highlight-start-face
   ;; M-: (pulse-momentary-highlight-region (point-min) (point-max))
   `(pulse-highlight-start-face ((,class (:background ,citrus-cyan))))

   ;; help-key-binding
   `(help-key-binding ((,class (:foreground ,citrus-dark-cyan :background "grey96" :box (:line-width (-1 . -1) :color "grey80") :inherit fixed-pitch))))

   ;; diff
   `(diff-added ((,class (:foreground ,citrus-black :background ,citrus-diff-added :extend t :inherit diff-changed))))
   `(diff-removed ((,class (:foreground ,citrus-black :background ,citrus-diff-removed :extend t :inherit diff-changed))))
   `(diff-refine-added ((,class (:foreground ,citrus-black :background ,citrus-diff-refine-added :inherit diff-refine-changed))))
   `(diff-refine-removed ((,class (:foreground ,citrus-black :background ,citrus-diff-refine-removed :inherit diff-refine-changed))))
   `(diff-header ((,class (:foreground ,citrus-black :background ,citrus-diff-header :extend t))))
   `(diff-file-header ((,class (:weight bold :foreground ,citrus-black :background ,citrus-diff-file-header :extend t))))
   `(diff-context ((,class (:foreground ,citrus-black :background ,citrus-diff-context :extend t))))

   ;; smerge
   `(smerge-lower ((,class (:extend t :inherit diff-added))))
   `(smerge-upper ((,class (:extend t :inherit diff-removed))))
   `(smerge-markers ((,class (:extend t :inherit diff-context))))
   `(smerge-refined-added ((,class (:extend t :inherit diff-refine-added))))
   `(smerge-refined-removed ((,class (:extend t :inherit diff-refine-removed))))
   `(smerge-base ((,class (:foreground ,citrus-black :background ,citrus-smerge-base :extend t))))

   ;; completions
   `(completions-highlight ((,class (:weight medium :background ,citrus-hl-2 :inherit highlight))))
   `(completions-common-part ((,class (:foreground ,citrus-change :weight bold))))
   `(completions-first-difference ((,class (:foreground ,citrus-error :weight bold))))

   ;; org-faces
   `(org-todo ((,class (:foreground ,citrus-error :weight bold))))
   `(org-done ((,class (:foreground ,citrus-success :weight bold))))
   `(org-hide ((,class (:foreground ,citrus-bg-1))))
   `(org-table ((,class (:foreground ,citrus-orange-red))))
   `(org-table-header ((,class (:inverse-video t :inherit org-table))))
   `(org-date ((,class (:foreground ,citrus-purple-red))))
   `(org-date-selected ((,class (:foreground unspecified :inverse-video t :inherit org-date))))
   `(org-headline-todo ((,class (:foreground ,citrus-tetradic-b-2))))
   `(org-headline-done ((,class (:foreground ,citrus-tetradic-b-1))))
   `(org-document-title ((,class (:inherit font-lock-keyword-face))))
   `(org-document-info-keyword ((,class (:inherit shadow))))
   `(org-meta-line ((,class (:inherit font-lock-comment-face))))
   `(org-ellipsis ((,class (:foreground unspecified :underline nil))))

   ;; window-divider
   `(window-divider ((,class (:foreground ,citrus-tab-3))))
   `(window-divider-first-pixel ((,class (:inherit window-divider))))
   `(window-divider-last-pixel ((,class (:inherit window-divider))))

   ;; isearch (use "M-x isearch-forward-regexp foo-\([0-9]+\)\([a-z]+\)\([0-9]+\)" to check the group faces)
   `(isearch ((,class (:foreground ,citrus-white :background ,citrus-tetradic-b-2))))
   `(isearch-fail ((,class (:foreground ,citrus-white :background ,citrus-error))))
   `(lazy-highlight ((,class (:foreground ,citrus-white :background ,citrus-tetradic-b-3))))
   `(isearch-group-1 ((,class (:foreground ,citrus-white :background ,citrus-tetradic-b-0))))
   `(isearch-group-2 ((,class (:foreground ,citrus-white :background ,citrus-tetradic-b-1))))

   ;; replace (use "M-x occur" to check the match face)
   `(query-replace ((,class (:inherit isearch))))
   `(match ((,class (:inherit lazy-highlight))))

   ;; re-builder
   `(reb-match-0 ((,class (:background ,citrus-tetradic-b-0 :foreground ,citrus-white))))
   `(reb-match-1 ((,class (:background ,citrus-tetradic-b-1 :foreground ,citrus-white))))
   `(reb-match-2 ((,class (:background ,citrus-tetradic-b-2 :foreground ,citrus-white))))
   `(reb-match-3 ((,class (:background ,citrus-tetradic-b-3 :foreground ,citrus-white))))

   ;; custom
   ;; (progn (setopt custom-raised-buttons nil) (setq mouse-highlight t))
   `(custom-button ((,class (:foreground ,citrus-white :background ,citrus-tab-1 :box (:line-width 2 :style released-button)))))
   `(custom-button-pressed ((,class (:foreground ,citrus-white :background ,citrus-tab-1 :box (:line-width 2 :style pressed-button)))))
   `(custom-button-mouse ((,class (:foreground ,citrus-white :background ,citrus-tab-3 :box (:line-width 2 :style released-button)))))
   `(custom-button-unraised ((,class (:foreground ,citrus-mode-line :inherit underline))))
   `(custom-button-pressed-unraised ((,class (:foreground ,citrus-bell :inherit custom-button-unraised))))
   `(custom-comment ((,class (:background ,citrus-tab-3))))
   `(custom-variable-tag ((,class (:weight bold :foreground ,citrus-tab-2))))
   `(custom-group-tag ((,class (:height 1.2 :inherit (custom-variable-tag variable-pitch)))))
   `(custom-state ((,class (:foreground ,citrus-fl-keyword))))

   ;; widget
   `(widget-field ((,class (:background ,citrus-tab-3 :box (:line-width (1 . -1) :color "gray46") :extend t))))
   `(widget-single-line-field ((,class (:background ,citrus-tab-3))))

   ;; package
   `(package-status-dependency ((,class (:inherit (font-lock-string-face)))))
   `(package-mark-install-line ((,class (:foreground ,citrus-success :background ,citrus-hl-2 :extend t))))
   `(package-mark-delete-line ((,class (:foreground ,citrus-error :background ,citrus-hl-2 :extend t))))

   ;; icomplete
   `(icomplete-first-match ((,class (:foreground ,citrus-mode-line :inherit bold))))
   `(icomplete-selected-match ((,class (:weight medium :background ,citrus-hl-2 :extend t :inherit highlight))))

   ;; bookmark
   `(bookmark-face ((,class (:foreground ,citrus-mode-line :distant-foreground unspecified))))
   `(bookmark-menu-bookmark ((,class (:weight bold :inherit bookmark-face))))

   ;; flymake
   `(flymake-note ((,class (:underline (:style wave :color ,citrus-success)))))
   `(flymake-warning ((,class (:underline (:style wave :color ,citrus-warning)))))
   `(flymake-error ((,class (:underline (:style wave :color ,citrus-error)))))

   ;; eww
   `(eww-valid-certificate ((,class (:weight bold :foreground ,citrus-success))))
   `(eww-invalid-certificate ((,class (:weight bold :foreground ,citrus-error))))
   ;; Example of eww-form-text: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-text ((,class (:foreground ,citrus-fg-1 :background ,citrus-tab-3 :box (:line-width 1)))))
   ;; Example of eww-form-file: https://html.com/input-type-file/
   `(eww-form-file ((,class (:foreground ,citrus-fg-1 :background ,citrus-tab-2 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-select: http://savannah.gnu.org/projects/emacs/
   ;; Example of eww-form-select: https://git.kernel.org/pub/scm/editors/uemacs/uemacs.git/
   `(eww-form-select ((,class (:foreground ,citrus-fg-1 :background ,citrus-tab-1 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-submit: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-submit ((,class (:foreground ,citrus-fg-1 :background ,citrus-tab-2 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-checkbox: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-checkbox ((,class (:foreground ,citrus-fg-1 :background ,citrus-tab-1 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-textarea: https://en.wikipedia.org/w/index.php?title=Main_Page&action=edit
   `(eww-form-textarea ((,class (:foreground ,citrus-fg-1 :background ,citrus-tab-3 :box (:line-width 1 :color ,citrus-tab-1)))))


   ;; third-party packages

   ;; guava-themes
   `(guava-themes-visible-bell ((,class (:foreground ,citrus-white :background ,citrus-bell))))

   ;; diff-hl
   `(diff-hl-change ((,class (:foreground ,citrus-shadow :background ,citrus-change))))
   `(diff-hl-insert ((,class (:foreground ,citrus-shadow :background ,citrus-success))))
   `(diff-hl-delete ((,class (:foreground ,citrus-shadow :background ,citrus-error))))

   ;; elfeed
   `(elfeed-search-tag-face ((,class (:foreground ,citrus-deep-yellow))))
   `(elfeed-search-date-face ((,class (:foreground ,citrus-green-blue))))
   `(elfeed-search-feed-face ((,class (:foreground ,citrus-green-lime))))
   `(elfeed-search-title-face ((,class (:foreground ,citrus-brown))))
   `(elfeed-search-unread-title-face ((,class (:weight bold :foreground ,citrus-deep-orange))))
   `(elfeed-search-filter-face ((,class (:weight bold :foreground ,citrus-tetradic-a-1))))
   `(elfeed-search-last-update-face ((,class (:weight bold :foreground ,citrus-tetradic-a-1))))
   `(elfeed-search-unread-count-face ((,class (:weight bold :foreground ,citrus-tetradic-a-1))))

   `(elfeed-show-header-face ((,class (:inherit elfeed-search-date-face))))
   `(elfeed-show-author-face ((,class (:inherit elfeed-search-unread-title-face))))
   `(elfeed-show-title-face ((,class (:inherit elfeed-search-unread-title-face))))
   `(elfeed-show-date-face ((,class (:inherit elfeed-search-feed-face))))
   `(elfeed-show-feed-face ((,class (:inherit elfeed-search-feed-face))))
   `(elfeed-show-tags-face ((,class (:inherit elfeed-search-tag-face))))

   `(elfeed-log-info-level-face ((,class (:foreground ,citrus-success))))
   `(elfeed-log-debug-level-face ((,class (:foreground ,citrus-change))))
   `(elfeed-log-warn-level-face ((,class (:foreground ,citrus-warning))))
   `(elfeed-log-error-level-face ((,class (:foreground ,citrus-error))))

   ;; doom-modeline
   ;; doom-modeline-buffer-file-name-style
   `(doom-modeline-project-name ((,class (:foreground ,citrus-tetradic-a-3 :inherit (doom-modeline bold italic)))))
   `(doom-modeline-project-dir ((,class (:foreground ,citrus-tetradic-a-3 :inherit (doom-modeline bold)))))
   `(doom-modeline-project-root-dir ((,class (:foreground ,citrus-tetradic-a-2 :inherit (doom-modeline bold)))))
   `(doom-modeline-project-parent-dir ((,class (:foreground ,citrus-tetradic-a-2 :inherit (doom-modeline bold)))))
   `(doom-modeline-buffer-minor-mode ((,class (:foreground ,citrus-tetradic-a-1 :inherit (doom-modeline)))))
   `(doom-modeline-buffer-modified ((,class (:foreground ,citrus-tetradic-a-0 :inherit (doom-modeline warning bold)))))
   `(doom-modeline-overwrite ((,class (:foreground ,citrus-tetradic-a-2 :inherit (doom-modeline-urgent)))))

   ;; vertico
   `(vertico-current ((,class (:weight medium :background ,citrus-hl-2 :extend t :inherit highlight))))

   ;; corfu
   `(corfu-default ((,class (:foreground ,citrus-fg-1 :background ,citrus-bg-1))))
   `(corfu-current ((,class (:weight medium :background ,citrus-hl-2 :extend t :inherit highlight))))
   `(corfu-bar ((,class (:background ,citrus-shadow))))
   `(corfu-border ((,class (:background ,citrus-shadow))))

   ;; orderless
   `(orderless-match-face-0 ((,class (:foreground ,citrus-tetradic-b-0 :weight bold))))
   `(orderless-match-face-1 ((,class (:foreground ,citrus-tetradic-b-1 :weight bold))))
   `(orderless-match-face-2 ((,class (:foreground ,citrus-tetradic-b-2 :weight bold))))
   `(orderless-match-face-3 ((,class (:foreground ,citrus-tetradic-b-3 :weight bold))))

   ;; prescient (vertico-prescient-enable-filtering, corfu-prescient-enable-filtering)
   `(prescient-primary-highlight ((,class (:foreground ,citrus-complementary-a-0 :weight bold))))
   `(prescient-secondary-highlight ((,class (:foreground ,citrus-complementary-a-1 :underline t :weight bold))))

   ;; envrc
   `(envrc-mode-line-error-face ((,class (:inherit error))))
   `(envrc-mode-line-denied-face ((,class (:inherit warning))))
   `(envrc-mode-line-on-face ((,class (:inherit success))))
   `(envrc-mode-line-none-face ((,class (:inherit warning))))
   `(envrc-mode-line-running-face ((,class (:inherit warning))))

   ;; devdocs
   `(devdocs-code-block ((,class (:weight bold :background ,citrus-hl-1 :extend t))))

   ;; pdf-tools
   `(pdf-view-region ((,class (:foreground ,citrus-white :background ,citrus-tetradic-b-3 :inherit region))))

   ;; idle-highlight
   `(idle-highlight ((,class (:foreground ,citrus-fg-1 :background ,citrus-hl-2 :inherit region))))

   ;; keycast
   `(keycast-command ((,class (:weight bold))))
   `(keycast-key ((,class (:foreground ,citrus-white :background ,citrus-tab-3 :box (:line-width -3 :style released-button) :inherit fixed-pitch))))

   ;; nerd-icons
   ;; nerd-icons-completion
   `(nerd-icons-completion-dir-face ((,class (:foreground unspecified :inherit font-lock-function-name-face))))))

(provide-theme 'guava-themes-citrus)

;; Local Variables:
;; no-byte-compile: t
;; End:

;;; guava-themes-citrus-theme.el ends here
