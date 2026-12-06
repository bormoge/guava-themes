;;; guava-themes-prunus-theme.el --- A theme inspired by cherry colors -*- lexical-binding: t; -*-

;; Copyright (C) 2025-2026

;; Author: Geralld Borbón <geralldborbon@gmail.com>
;; Created: Dec 29, 2025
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
;; A theme inspired by cherry colors.
;;
;;; Code:

(require 'guava-themes)

(deftheme guava-themes-prunus
  "A theme inspired by cherry colors."
  :background-mode 'dark
  :family 'guava-themes
  :kind 'color-scheme)

(let* (
       (class '((class color) (min-colors 257)))

       ;; Effective colors
       (prunus-black                     "#000000")
       (prunus-white                     "#FFFFFF")

       (prunus-light-brown               "#826455")
       (prunus-alt-light-brown           "#9b7d6e")
       (prunus-brown                     "#50463c")
       (prunus-alt-brown                 "#645a50")
       (prunus-coffee                    "#bea091")

       (prunus-light-green               "#50a05f")
       (prunus-green-forest              "#007341")
       (prunus-green-subdued             "#2d5519")
       (prunus-oxidized-green            "#4e584e")

       (prunus-light-red                 "#be3c32")
       (prunus-red                       "#a01e14")
       (prunus-deep-red                  "#781e14")
       (prunus-light-pink                "#cd7888")
       (prunus-pink                      "#cd3c88")

       (prunus-blue                      "#4650e1")
       (prunus-deep-blue                 "#4650af")
       (prunus-cyan                      "#00b9b9")
       (prunus-dark-cyan                 "#006969")

       (prunus-purple                    "#7350a0")
       (prunus-purple-red                "#8B2252")

       ;; Harmonic colors
       (prunus-complementary-a-0         "#46C8A5")
       (prunus-complementary-a-1         "#C84669")

       (prunus-tetradic-a-0              "#D2DCA0")
       (prunus-tetradic-a-1              "#A0DCC8")
       (prunus-tetradic-a-2              "#AAA0DC")
       (prunus-tetradic-a-3              "#DCA0B4")

       (prunus-tetradic-b-0              "#A646B9")
       (prunus-tetradic-b-1              "#59B946")
       (prunus-tetradic-b-2              "#B96C46")
       (prunus-tetradic-b-3              "#4693B9")

       ;; Symbolic colors
       (prunus-mode-line                 prunus-brown)
       (prunus-mode-line-inactive        prunus-alt-brown)
       (prunus-mode-line-modified        prunus-tetradic-a-0)

       (prunus-fg-1                      "#ebafc8")
       (prunus-fg-2                      "#af738c")
       (prunus-bg-1                      "#190f05")
       (prunus-hl-1                      (guava-themes--add-offsets-to-hex prunus-bg-1 20 20 20))
       (prunus-hl-2                      (guava-themes--color-interpolation prunus-bg-1 prunus-mode-line 0.35))
       (prunus-shadow                    "#b3b3b3")
       (prunus-tooltip                   "#ffffe0")
       (prunus-region-1                  "#3c3228")
       (prunus-region-2                  "#645a50")
       (prunus-paren                     prunus-mode-line)
       (prunus-bell                      "#465a5a")

       (prunus-tab-1                     prunus-mode-line)
       (prunus-tab-2                     prunus-mode-line-inactive)
       (prunus-tab-3                     "#9b7d6e")

       (prunus-error                     "#FF0000")
       (prunus-warning                   "#f6d911")
       (prunus-success                   "#23D734")
       (prunus-change                    "#4650e1")

       (prunus-diff-added                "#5aa05a")
       (prunus-diff-removed              "#a05a5a")
       (prunus-diff-refine-added         "#007800")
       (prunus-diff-refine-removed       "#780000")
       (prunus-diff-header               "#5a5a5a")
       (prunus-diff-file-header          "#3c3c3c")
       (prunus-diff-context              "#828282")
       (prunus-smerge-base               "#5A5AA0")

       (prunus-fl-comment                prunus-green-forest)
       (prunus-fl-string                 prunus-purple-red)
       (prunus-fl-keyword                prunus-light-brown)
       (prunus-fl-builtin                prunus-pink)
       (prunus-fl-type                   prunus-coffee)
       (prunus-fl-function-name          prunus-red)
       (prunus-fl-variable-name          prunus-green-subdued)
       (prunus-fl-constant               prunus-purple)
       (prunus-fl-warning                prunus-warning)
       (prunus-fl-punctuation            prunus-fg-2)
       (prunus-fl-negation-char          prunus-deep-red))

  (custom-theme-set-faces
   'guava-themes-prunus

   ;; built-in faces

   ;; default
   `(default ((,class (:foreground ,prunus-fg-1 :background ,prunus-bg-1))))

   ;; error, warning, success
   `(error ((,class (:foreground ,prunus-error :weight bold))))
   `(warning ((,class (:foreground ,prunus-warning :weight bold))))
   `(success ((,class (:foreground ,prunus-success :weight bold))))

   ;; highlight
   `(highlight ((,class (:background ,prunus-hl-1))))

   ;; shadow
   `(shadow ((,class (:foreground ,prunus-shadow))))

   ;; tooltip
   `(tooltip ((,class (:weight bold :foreground ,prunus-black :background ,prunus-tooltip :inherit variable-pitch))))

   ;; region
   `(region ((,class (:background ,prunus-region-1 :extend t))))
   `(secondary-selection ((,class (:background ,prunus-region-2 :extend t))))

   ;; font-lock
   `(font-lock-comment-face ((,class (:foreground ,prunus-fl-comment :weight medium))))
   `(font-lock-string-face ((,class (:foreground ,prunus-fl-string :weight medium))))
   `(font-lock-keyword-face ((,class (:foreground ,prunus-fl-keyword :weight medium))))
   `(font-lock-builtin-face ((,class (:foreground ,prunus-fl-builtin :weight medium))))
   `(font-lock-type-face ((,class (:foreground ,prunus-fl-type :weight medium))))
   `(font-lock-function-name-face ((,class (:foreground ,prunus-fl-function-name :weight medium))))
   `(font-lock-variable-name-face ((,class (:foreground ,prunus-fl-variable-name :weight medium))))
   `(font-lock-constant-face ((,class (:foreground ,prunus-fl-constant :weight medium))))
   `(font-lock-warning-face ((,class (:inherit warning))))
   `(font-lock-punctuation-face ((,class (:foreground ,prunus-fl-punctuation :weight medium))))
   `(font-lock-negation-char-face ((,class (:foreground ,prunus-fl-negation-char :weight medium))))

   ;; cursor
   `(cursor ((,class (:foreground ,prunus-white :background ,prunus-mode-line))))

   ;; fringe
   `(fringe ((,class (:foreground ,prunus-fl-builtin :background ,prunus-bg-1))))

   ;; line-number
   `(line-number ((,class (:foreground ,prunus-fg-1 :inherit default))))
   `(line-number-current-line ((,class (:foreground ,prunus-mode-line :weight bold :inherit (highlight line-number)))))
   `(line-number-minor-tick ((,class (:foreground ,prunus-white :background ,prunus-tab-2 :inherit line-number))))
   `(line-number-major-tick ((,class (:foreground ,prunus-white :background ,prunus-tab-3 :inherit line-number))))

   ;; mode-line
   `(mode-line ((,class (:foreground ,prunus-white :background ,prunus-mode-line
                                            :box ,(if guava-themes-boxed-mode-line
                                                      '(:line-width -1 :style released-button)
                                                    'unspecified)))))
   `(mode-line-inactive ((,class (:background ,prunus-mode-line-inactive :inherit mode-line))))
   `(mode-line-emphasis ((,class (:weight bold))))
   `(mode-line-highlight ((,class (:foreground unspecified :background unspecified :box (:line-width 2 :color "grey40" :style released-button)))))

   ;; minibuffer
   `(minibuffer-prompt ((,class (:weight bold :foreground ,prunus-mode-line))))

   ;; borders
   `(vertical-border ((,class (:foreground ,prunus-mode-line))))

   ;; header-line
   `(header-line ((,class (:background ,prunus-tab-1 :inherit mode-line))))
   `(which-func ((,class (:weight bold :foreground ,prunus-mode-line-modified))))

   ;; tab-bar
   `(tab-bar ((,class (:foreground ,prunus-white :background ,prunus-tab-2 :weight bold :inherit mode-line))))
   `(tab-bar-tab ((,class (:foreground ,prunus-white :background ,prunus-tab-1 :inherit tab-bar))))
   `(tab-bar-tab-inactive ((,class (:foreground ,prunus-white :background ,prunus-tab-2 :inherit tab-bar))))

   ;; tab-line
   `(tab-line ((,class (:foreground ,prunus-white :background ,prunus-tab-2 :weight bold :inherit mode-line))))
   `(tab-line-tab ((,class (:foreground ,prunus-white :background ,prunus-tab-2 :inherit tab-line))))
   `(tab-line-tab-current ((,class (:foreground ,prunus-white :background ,prunus-tab-1 :inherit tab-line-tab))))
   `(tab-line-tab-inactive ((,class (:foreground ,prunus-white :background ,prunus-tab-2 :inherit tab-line-tab))))
   `(tab-line-tab-inactive-alternate ((,class (:foreground ,prunus-white :background ,prunus-tab-3 :inherit tab-line-tab))))
   `(tab-line-tab-modified ((,class (:foreground ,prunus-mode-line-modified :weight bold))))
   `(tab-line-tab-special ((,class (:slant italic :weight bold))))
   `(tab-line-highlight ((,class (:foreground unspecified :background unspecified :box (:line-width 2 :style released-button)))))

   ;; parentheses
   `(show-paren-match ((,class (:foreground ,prunus-bg-1 :background ,prunus-paren))))
   `(show-paren-mismatch ((,class (:background ,prunus-error :inherit show-paren-match))))

   ;; trailing whitespaces
   `(trailing-whitespace ((,class (:background ,prunus-error))))

   ;; links
   `(link ((,class (:foreground ,prunus-cyan :underline t :weight bold))))
   `(link-visited ((,class (:foreground ,prunus-dark-cyan :underline t :weight bold))))

   ;; outline
   `(outline-1 ((,class (:foreground ,prunus-coffee :weight medium))))
   `(outline-2 ((,class (:foreground ,prunus-green-forest :weight medium))))
   `(outline-4 ((,class (:foreground ,prunus-deep-blue :weight medium))))
   `(outline-3 ((,class (:foreground ,prunus-red :weight medium))))
   `(outline-5 ((,class (:inherit outline-1))))
   `(outline-6 ((,class (:inherit outline-2))))
   `(outline-7 ((,class (:inherit outline-3))))
   `(outline-8 ((,class (:inherit outline-4))))

   ;; homoglyph, escape-glyph, nobreak-space (C-x 8 RET "FORM FEED") (C-x 8 RET "NO-BREAK SPACE")
   `(homoglyph ((,class (:foreground ,prunus-cyan))))
   `(escape-glyph ((,class (:inherit homoglyph))))
   `(nobreak-space ((,class (:box (:line-width (2 . 2)) :inherit homoglyph))))
   `(nobreak-hyphen ((,class (:inherit homoglyph))))

   ;; pulse-highlight-start-face
   ;; M-: (pulse-momentary-highlight-region (point-min) (point-max))
   `(pulse-highlight-start-face ((,class (:background ,prunus-cyan))))

   ;; help-key-binding
   `(help-key-binding ((,class (:foreground ,prunus-cyan :background "grey19" :box (:line-width (-1 . -1) :color "grey35") :inherit fixed-pitch))))

   ;; diff
   `(diff-added ((,class (:foreground ,prunus-white :background ,prunus-diff-added :extend t :inherit diff-changed))))
   `(diff-removed ((,class (:foreground ,prunus-white :background ,prunus-diff-removed :extend t :inherit diff-changed))))
   `(diff-refine-added ((,class (:foreground ,prunus-white :background ,prunus-diff-refine-added :inherit diff-refine-changed))))
   `(diff-refine-removed ((,class (:foreground ,prunus-white :background ,prunus-diff-refine-removed :inherit diff-refine-changed))))
   `(diff-header ((,class (:foreground ,prunus-white :background ,prunus-diff-header :extend t))))
   `(diff-file-header ((,class (:weight bold :foreground ,prunus-white :background ,prunus-diff-file-header :extend t))))
   `(diff-context ((,class (:foreground ,prunus-white :background ,prunus-diff-context :extend t))))

   ;; smerge
   `(smerge-lower ((,class (:extend t :inherit diff-added))))
   `(smerge-upper ((,class (:extend t :inherit diff-removed))))
   `(smerge-markers ((,class (:extend t :inherit diff-context))))
   `(smerge-refined-added ((,class (:extend t :inherit diff-refine-added))))
   `(smerge-refined-removed ((,class (:extend t :inherit diff-refine-removed))))
   `(smerge-base ((,class (:foreground ,prunus-white :background ,prunus-smerge-base :extend t))))

   ;; completions
   `(completions-highlight ((,class (:weight medium :background ,prunus-hl-2 :inherit highlight))))
   `(completions-common-part ((,class (:foreground ,prunus-warning :weight bold))))
   `(completions-first-difference ((,class (:foreground ,prunus-error :weight bold))))

   ;; org-faces
   `(org-todo ((,class (:foreground ,prunus-error :weight bold))))
   `(org-done ((,class (:foreground ,prunus-success :weight bold))))
   `(org-hide ((,class (:foreground ,prunus-bg-1))))
   `(org-table ((,class (:foreground ,prunus-light-pink))))
   `(org-table-header ((,class (:inverse-video t :inherit org-table))))
   `(org-date ((,class (:foreground ,prunus-deep-red))))
   `(org-date-selected ((,class (:foreground unspecified :inverse-video t :inherit org-date))))
   `(org-headline-todo ((,class (:foreground ,prunus-tetradic-b-2))))
   `(org-headline-done ((,class (:foreground ,prunus-tetradic-b-3))))
   `(org-document-title ((,class (:inherit font-lock-keyword-face))))
   `(org-document-info-keyword ((,class (:inherit shadow))))
   `(org-meta-line ((,class (:inherit font-lock-comment-face))))
   `(org-ellipsis ((,class (:foreground unspecified :underline nil))))

   ;; window-divider
   `(window-divider ((,class (:foreground ,prunus-tab-3))))
   `(window-divider-first-pixel ((,class (:inherit window-divider))))
   `(window-divider-last-pixel ((,class (:inherit window-divider))))

   ;; isearch (use "M-x isearch-forward-regexp foo-\([0-9]+\)\([a-z]+\)\([0-9]+\)" to check the group faces)
   `(isearch ((,class (:foreground ,prunus-white :background ,prunus-tetradic-b-2))))
   `(isearch-fail ((,class (:foreground ,prunus-white :background ,prunus-error))))
   `(lazy-highlight ((,class (:foreground ,prunus-white :background ,prunus-tetradic-b-3))))
   `(isearch-group-1 ((,class (:foreground ,prunus-white :background ,prunus-tetradic-b-0))))
   `(isearch-group-2 ((,class (:foreground ,prunus-white :background ,prunus-tetradic-b-1))))

   ;; replace (use "M-x occur" to check the match face)
   `(query-replace ((,class (:inherit isearch))))
   `(match ((,class (:inherit lazy-highlight))))

   ;; re-builder
   `(reb-match-0 ((,class (:background ,prunus-tetradic-b-0 :foreground ,prunus-white))))
   `(reb-match-1 ((,class (:background ,prunus-tetradic-b-1 :foreground ,prunus-white))))
   `(reb-match-2 ((,class (:background ,prunus-tetradic-b-2 :foreground ,prunus-white))))
   `(reb-match-3 ((,class (:background ,prunus-tetradic-b-3 :foreground ,prunus-white))))

   ;; custom
   ;; (progn (setopt custom-raised-buttons nil) (setq mouse-highlight t))
   `(custom-button ((,class (:foreground ,prunus-white :background ,prunus-mode-line :box (:line-width 2 :style released-button)))))
   `(custom-button-pressed ((,class (:foreground ,prunus-white :background ,prunus-mode-line :box (:line-width 2 :style pressed-button)))))
   `(custom-button-mouse ((,class (:foreground ,prunus-white :background ,prunus-tab-3 :box (:line-width 2 :style released-button)))))
   `(custom-button-unraised ((,class (:foreground ,prunus-mode-line :inherit underline))))
   `(custom-button-pressed-unraised ((,class (:foreground ,prunus-bell :inherit custom-button-unraised))))
   `(custom-comment ((,class (:background ,prunus-tab-3))))
   `(custom-variable-tag ((,class (:weight bold :foreground ,prunus-tab-2))))
   `(custom-group-tag ((,class (:height 1.2 :inherit (custom-variable-tag variable-pitch)))))
   `(custom-state ((,class (:foreground ,prunus-fl-keyword))))

   ;; widget
   `(widget-field ((,class (:foreground ,prunus-white :background ,prunus-tab-3 :box (:line-width (1 . -1) :color "gray46") :extend t))))
   `(widget-single-line-field ((,class (:foreground ,prunus-white :background ,prunus-tab-3))))

   ;; package
   `(package-status-dependency ((,class (:inherit (font-lock-string-face)))))
   `(package-mark-install-line ((,class (:foreground ,prunus-success :background ,prunus-hl-2 :extend t))))
   `(package-mark-delete-line ((,class (:foreground ,prunus-error :background ,prunus-hl-2 :extend t))))

   ;; icomplete
   `(icomplete-first-match ((,class (:foreground ,prunus-mode-line :inherit bold))))
   `(icomplete-selected-match ((,class (:weight medium :background ,prunus-hl-2 :extend t :inherit highlight))))

   ;; bookmark
   `(bookmark-face ((,class (:foreground ,prunus-mode-line :distant-foreground unspecified))))
   `(bookmark-menu-bookmark ((,class (:weight bold :inherit bookmark-face))))

   ;; flymake
   `(flymake-note ((,class (:underline (:style wave :color ,prunus-success)))))
   `(flymake-warning ((,class (:underline (:style wave :color ,prunus-warning)))))
   `(flymake-error ((,class (:underline (:style wave :color ,prunus-error)))))

   ;; eww
   `(eww-valid-certificate ((,class (:weight bold :foreground ,prunus-success))))
   `(eww-invalid-certificate ((,class (:weight bold :foreground ,prunus-error))))
   ;; Example of eww-form-text: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-text ((,class (:foreground ,prunus-fg-1 :background ,prunus-tab-3 :box (:line-width 1)))))
   ;; Example of eww-form-file: https://html.com/input-type-file/
   `(eww-form-file ((,class (:foreground ,prunus-fg-1 :background ,prunus-tab-2 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-select: http://savannah.gnu.org/projects/emacs/
   ;; Example of eww-form-select: https://git.kernel.org/pub/scm/editors/uemacs/uemacs.git/
   `(eww-form-select ((,class (:foreground ,prunus-fg-1 :background ,prunus-tab-1 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-submit: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-submit ((,class (:foreground ,prunus-fg-1 :background ,prunus-tab-2 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-checkbox: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-checkbox ((,class (:foreground ,prunus-fg-1 :background ,prunus-tab-1 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-textarea: https://en.wikipedia.org/w/index.php?title=Main_Page&action=edit
   `(eww-form-textarea ((,class (:foreground ,prunus-fg-1 :background ,prunus-tab-3 :box (:line-width 1 :color ,prunus-tab-1)))))


   ;; third-party packages

   ;; guava-themes
   `(guava-themes-visible-bell ((,class (:foreground ,prunus-white :background ,prunus-bell))))

   ;; diff-hl
   `(diff-hl-change ((,class (:foreground ,prunus-shadow :background ,prunus-change))))
   `(diff-hl-insert ((,class (:foreground ,prunus-shadow :background ,prunus-success))))
   `(diff-hl-delete ((,class (:foreground ,prunus-shadow :background ,prunus-error))))

   ;; elfeed
   `(elfeed-search-tag-face ((,class (:foreground ,prunus-light-pink))))
   `(elfeed-search-date-face ((,class (:foreground ,prunus-light-red))))
   `(elfeed-search-feed-face ((,class (:foreground ,prunus-pink))))
   `(elfeed-search-title-face ((,class (:foreground ,prunus-alt-brown))))
   `(elfeed-search-unread-title-face ((,class (:weight bold :foreground ,prunus-alt-light-brown))))
   `(elfeed-search-filter-face ((,class (:weight bold :foreground ,prunus-tetradic-a-1))))
   `(elfeed-search-last-update-face ((,class (:weight bold :foreground ,prunus-tetradic-a-1))))
   `(elfeed-search-unread-count-face ((,class (:weight bold :foreground ,prunus-tetradic-a-1))))

   `(elfeed-show-header-face ((,class (:inherit elfeed-search-date-face))))
   `(elfeed-show-author-face ((,class (:inherit elfeed-search-unread-title-face))))
   `(elfeed-show-title-face ((,class (:inherit elfeed-search-unread-title-face))))
   `(elfeed-show-date-face ((,class (:inherit elfeed-search-feed-face))))
   `(elfeed-show-feed-face ((,class (:inherit elfeed-search-feed-face))))
   `(elfeed-show-tags-face ((,class (:inherit elfeed-search-tag-face))))

   `(elfeed-log-info-level-face ((,class (:foreground ,prunus-success))))
   `(elfeed-log-debug-level-face ((,class (:foreground ,prunus-change))))
   `(elfeed-log-warn-level-face ((,class (:foreground ,prunus-warning))))
   `(elfeed-log-error-level-face ((,class (:foreground ,prunus-error))))

   ;; doom-modeline
   ;; doom-modeline-buffer-file-name-style
   `(doom-modeline-project-name ((,class (:foreground ,prunus-tetradic-a-3 :inherit (doom-modeline bold italic)))))
   `(doom-modeline-project-dir ((,class (:foreground ,prunus-tetradic-a-3 :inherit (doom-modeline bold)))))
   `(doom-modeline-project-root-dir ((,class (:foreground ,prunus-tetradic-a-2 :inherit (doom-modeline bold)))))
   `(doom-modeline-project-parent-dir ((,class (:foreground ,prunus-tetradic-a-2 :inherit (doom-modeline bold)))))
   `(doom-modeline-buffer-minor-mode ((,class (:foreground ,prunus-tetradic-a-1 :inherit (doom-modeline)))))
   `(doom-modeline-buffer-modified ((,class (:foreground ,prunus-tetradic-a-0 :inherit (doom-modeline warning bold)))))
   `(doom-modeline-overwrite ((,class (:foreground ,prunus-tetradic-a-2 :inherit (doom-modeline-urgent)))))

   ;; vertico
   `(vertico-current ((,class (:weight medium :background ,prunus-hl-2 :extend t :inherit highlight))))

   ;; corfu
   `(corfu-default ((,class (:foreground ,prunus-fg-1 :background ,prunus-bg-1))))
   `(corfu-current ((,class (:weight medium :background ,prunus-hl-2 :extend t :inherit highlight))))
   `(corfu-bar ((,class (:background ,prunus-shadow))))
   `(corfu-border ((,class (:background ,prunus-shadow))))

   ;; orderless
   `(orderless-match-face-0 ((,class (:foreground ,prunus-tetradic-b-0 :weight bold))))
   `(orderless-match-face-1 ((,class (:foreground ,prunus-tetradic-b-1 :weight bold))))
   `(orderless-match-face-2 ((,class (:foreground ,prunus-tetradic-b-2 :weight bold))))
   `(orderless-match-face-3 ((,class (:foreground ,prunus-tetradic-b-3 :weight bold))))

   ;; prescient (vertico-prescient-enable-filtering, corfu-prescient-enable-filtering)
   `(prescient-primary-highlight ((,class (:foreground ,prunus-complementary-a-0 :weight bold))))
   `(prescient-secondary-highlight ((,class (:foreground ,prunus-complementary-a-1 :underline t :weight bold))))

   ;; envrc
   `(envrc-mode-line-error-face ((,class (:inherit error))))
   `(envrc-mode-line-denied-face ((,class (:inherit warning))))
   `(envrc-mode-line-on-face ((,class (:inherit success))))
   `(envrc-mode-line-none-face ((,class (:inherit warning))))
   `(envrc-mode-line-running-face ((,class (:inherit warning))))

   ;; devdocs
   `(devdocs-code-block ((,class (:weight bold :background ,prunus-hl-1 :extend t))))

   ;; pdf-tools
   `(pdf-view-region ((,class (:foreground ,prunus-white :background ,prunus-tetradic-b-3 :inherit region))))

   ;; idle-highlight
   `(idle-highlight ((,class (:foreground ,prunus-white :background ,prunus-hl-2 :inherit region))))

   ;; keycast
   `(keycast-command ((,class (:weight bold))))
   `(keycast-key ((,class (:foreground ,prunus-white :background ,prunus-tab-3 :box (:line-width -3 :style released-button) :inherit fixed-pitch))))

   ;; nerd-icons
   ;; nerd-icons-completion
   `(nerd-icons-completion-dir-face ((,class (:foreground unspecified :inherit font-lock-function-name-face))))))

(provide-theme 'guava-themes-prunus)

;; Local Variables:
;; no-byte-compile: t
;; End:

;;; guava-themes-prunus-theme.el ends here
