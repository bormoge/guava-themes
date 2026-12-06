;;; guava-themes-pyrus-theme.el --- A theme inspired by pear colors -*- lexical-binding: t; -*-

;; Copyright (C) 2025-2026

;; Author: Geralld Borbón <geralldborbon@gmail.com>
;; Created: Apr 16, 2026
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
;; A theme inspired by pear colors.
;;
;;; Code:

(require 'guava-themes)

(deftheme guava-themes-pyrus
  "A theme inspired by pear colors."
  :background-mode 'light
  :family 'guava-themes
  :kind 'color-scheme)

(let* (
       (class '((class color) (min-colors 257)))

       ;; Effective colors
       (pyrus-black                     "#000000")
       (pyrus-white                     "#FFFFFF")

       (pyrus-light-green               "#97ad24")
       (pyrus-green-grass               "#4f8b13")
       (pyrus-deep-green                "#295323")

       (pyrus-deep-orange               "#eb4b37")
       (pyrus-orange-subdued            "#c06747")
       (pyrus-red-pink                  "#ab3755")
       (pyrus-red                       "#dc2828")
       (pyrus-orange-pink               "#f38866")

       (pyrus-light-blue                "#4ba5e6")
       (pyrus-blue                      "#2a4ad9")
       (pyrus-deep-blue                 "#483d8b")
       (pyrus-cyan                      "#00a5a5")
       (pyrus-dark-cyan                 "#005f5f")
       (pyrus-blue-green                "#13774f")

       (pyrus-light-purple              "#8787e1")
       (pyrus-purple                    "#874be1")
       (pyrus-deep-magenta              "#642864")

       ;; Harmonic colors
       (pyrus-complementary-a-0         "#4680DE")
       (pyrus-complementary-a-1         "#DE4680")

       (pyrus-tetradic-a-0              "#F3A5A2")
       (pyrus-tetradic-a-1              "#C8F3A2")
       (pyrus-tetradic-a-2              "#CDA2F3")
       (pyrus-tetradic-a-3              "#A2F0F3")

       (pyrus-tetradic-b-0              "#8F82BE")
       (pyrus-tetradic-b-1              "#B1BE82")
       (pyrus-tetradic-b-2              "#BE8293")
       (pyrus-tetradic-b-3              "#82BEAD")

       ;; Symbolic colors
       (pyrus-mode-line                 pyrus-deep-green)
       (pyrus-mode-line-inactive        pyrus-green-grass)
       (pyrus-mode-line-modified        pyrus-tetradic-a-0)

       (pyrus-fg-1                      "#6e0000")
       (pyrus-fg-2                      "#b43c3c")
       (pyrus-bg-1                      "#f9fefd")
       (pyrus-hl-1                      (guava-themes--add-offsets-to-hex pyrus-bg-1 -15 -15 -15))
       (pyrus-hl-2                      (guava-themes--color-interpolation pyrus-bg-1 pyrus-mode-line 0.25))
       (pyrus-shadow                    "#898989")
       (pyrus-tooltip                   "#ffffe0")
       (pyrus-region-1                  "#c8c887")
       (pyrus-region-2                  "#e5e73b")
       (pyrus-paren                     pyrus-mode-line)
       (pyrus-bell                      "#532341")

       (pyrus-tab-1                     pyrus-mode-line)
       (pyrus-tab-2                     pyrus-mode-line-inactive)
       (pyrus-tab-3                     "#6da931")

       (pyrus-error                     "#ff0000")
       (pyrus-warning                   "#ffd200")
       (pyrus-success                   "#228B22")
       (pyrus-change                    "#2a4ad9")

       (pyrus-diff-added                "#c8f0c8")
       (pyrus-diff-removed              "#f0c8c8")
       (pyrus-diff-refine-added         "#78f078")
       (pyrus-diff-refine-removed       "#f07878")
       (pyrus-diff-header               "#b4b4b4")
       (pyrus-diff-file-header          "#8c8c8c")
       (pyrus-diff-context              "#dcdcdc")
       (pyrus-smerge-base               "#C8C8F0")

       (pyrus-fl-comment                pyrus-light-green)
       (pyrus-fl-string                 pyrus-orange-pink)
       (pyrus-fl-keyword                pyrus-blue-green)
       (pyrus-fl-builtin                pyrus-deep-green)
       (pyrus-fl-type                   pyrus-green-grass)
       (pyrus-fl-function-name          pyrus-red-pink)
       (pyrus-fl-variable-name          pyrus-deep-orange)
       (pyrus-fl-constant               pyrus-deep-blue)
       (pyrus-fl-warning                pyrus-warning)
       (pyrus-fl-punctuation            pyrus-fg-2)
       (pyrus-fl-negation-char          pyrus-orange-subdued))

  (custom-theme-set-faces
   'guava-themes-pyrus

   ;; built-in faces

   ;; default
   `(default ((,class (:foreground ,pyrus-fg-1 :background ,pyrus-bg-1))))

   ;; error, warning, success
   `(error ((,class (:foreground ,pyrus-error :weight bold))))
   `(warning ((,class (:foreground ,pyrus-warning :weight bold))))
   `(success ((,class (:foreground ,pyrus-success :weight bold))))

   ;; highlight
   `(highlight ((,class (:background ,pyrus-hl-1))))

   ;; shadow
   `(shadow ((,class (:foreground ,pyrus-shadow))))

   ;; tooltip
   `(tooltip ((,class (:weight bold :foreground ,pyrus-black :background ,pyrus-tooltip :inherit variable-pitch))))

   ;; region
   `(region ((,class (:background ,pyrus-region-1 :extend t))))
   `(secondary-selection ((,class (:background ,pyrus-region-2 :extend t))))

   ;; font-lock
   `(font-lock-comment-face ((,class (:foreground ,pyrus-fl-comment :weight medium))))
   `(font-lock-string-face ((,class (:foreground ,pyrus-fl-string :weight medium))))
   `(font-lock-keyword-face ((,class (:foreground ,pyrus-fl-keyword :weight medium))))
   `(font-lock-builtin-face ((,class (:foreground ,pyrus-fl-builtin :weight medium))))
   `(font-lock-type-face ((,class (:foreground ,pyrus-fl-type :weight medium))))
   `(font-lock-function-name-face ((,class (:foreground ,pyrus-fl-function-name :weight medium))))
   `(font-lock-variable-name-face ((,class (:foreground ,pyrus-fl-variable-name :weight medium))))
   `(font-lock-constant-face ((,class (:foreground ,pyrus-fl-constant :weight medium))))
   `(font-lock-warning-face ((,class (:inherit warning))))
   `(font-lock-punctuation-face ((,class (:foreground ,pyrus-fl-punctuation :weight medium))))
   `(font-lock-negation-char-face ((,class (:foreground ,pyrus-fl-negation-char :weight medium))))

   ;; cursor
   `(cursor ((,class (:foreground ,pyrus-white :background ,pyrus-mode-line))))

   ;; fringe
   `(fringe ((,class (:foreground ,pyrus-fl-builtin :background ,pyrus-bg-1))))

   ;; line-number
   `(line-number ((,class (:foreground ,pyrus-fg-1 :inherit default))))
   `(line-number-current-line ((,class (:foreground ,pyrus-mode-line :weight bold :inherit (highlight line-number)))))
   `(line-number-minor-tick ((,class (:foreground ,pyrus-white :background ,pyrus-tab-2 :inherit line-number))))
   `(line-number-major-tick ((,class (:foreground ,pyrus-white :background ,pyrus-tab-3 :inherit line-number))))

   ;; mode-line
   `(mode-line ((,class (:foreground ,pyrus-white :background ,pyrus-mode-line
                                           :box ,(if guava-themes-boxed-mode-line
                                                     '(:line-width -1 :style released-button)
                                                   'unspecified)))))
   `(mode-line-inactive ((,class (:background ,pyrus-mode-line-inactive :inherit mode-line))))
   `(mode-line-emphasis ((,class (:weight bold))))
   `(mode-line-highlight ((,class (:foreground unspecified :background unspecified :box (:line-width 2 :color "grey40" :style released-button)))))

   ;; minibuffer
   `(minibuffer-prompt ((,class (:weight bold :foreground ,pyrus-mode-line))))

   ;; borders
   `(vertical-border ((,class (:foreground ,pyrus-mode-line))))

   ;; header-line
   `(header-line ((,class (:background ,pyrus-tab-1 :inherit mode-line))))
   `(which-func ((,class (:weight bold :foreground ,pyrus-mode-line-modified))))

   ;; tab-bar
   `(tab-bar ((,class (:foreground ,pyrus-white :background ,pyrus-tab-2 :weight bold :inherit mode-line))))
   `(tab-bar-tab ((,class (:foreground ,pyrus-white :background ,pyrus-tab-1 :inherit tab-bar))))
   `(tab-bar-tab-inactive ((,class (:foreground ,pyrus-white :background ,pyrus-tab-2 :inherit tab-bar-tab))))

   ;; tab-line
   `(tab-line ((,class (:foreground ,pyrus-white :background ,pyrus-tab-2 :weight bold :inherit mode-line))))
   `(tab-line-tab ((,class (:foreground ,pyrus-white :background ,pyrus-tab-2 :inherit tab-line))))
   `(tab-line-tab-current ((,class (:foreground ,pyrus-white :background ,pyrus-tab-1 :inherit tab-line-tab))))
   `(tab-line-tab-inactive ((,class (:foreground ,pyrus-white :background ,pyrus-tab-2 :inherit tab-line-tab))))
   `(tab-line-tab-inactive-alternate ((,class (:foreground ,pyrus-white :background ,pyrus-tab-3 :inherit tab-line-tab))))
   `(tab-line-tab-modified ((,class (:foreground ,pyrus-mode-line-modified :weight bold))))
   `(tab-line-tab-special ((,class (:slant italic :weight bold))))
   `(tab-line-highlight ((,class (:foreground unspecified :background unspecified :box (:line-width 2 :style released-button)))))

   ;; parentheses
   `(show-paren-match ((,class (:foreground ,pyrus-bg-1 :background ,pyrus-paren))))
   `(show-paren-mismatch ((,class (:background ,pyrus-error :inherit show-paren-match))))

   ;; trailing whitespaces
   `(trailing-whitespace ((,class (:background ,pyrus-error))))

   ;; links
   `(link ((,class (:foreground ,pyrus-cyan :underline t :weight bold))))
   `(link-visited ((,class (:foreground ,pyrus-dark-cyan :underline t :weight bold))))

   ;; outline
   `(outline-1 ((,class (:foreground ,pyrus-green-grass :weight medium))))
   `(outline-2 ((,class (:foreground ,pyrus-light-blue :weight medium))))
   `(outline-3 ((,class (:foreground ,pyrus-deep-orange :weight medium))))
   `(outline-4 ((,class (:foreground ,pyrus-purple :weight medium))))
   `(outline-5 ((,class (:inherit outline-1))))
   `(outline-6 ((,class (:inherit outline-2))))
   `(outline-7 ((,class (:inherit outline-3))))
   `(outline-8 ((,class (:inherit outline-4))))

   ;; homoglyph, escape-glyph, nobreak-space (C-x 8 RET "FORM FEED") (C-x 8 RET "NO-BREAK SPACE")
   `(homoglyph ((,class (:foreground ,pyrus-cyan))))
   `(escape-glyph ((,class (:inherit homoglyph))))
   `(nobreak-space ((,class (:box (:line-width (2 . 2)) :inherit homoglyph))))
   `(nobreak-hyphen ((,class (:inherit homoglyph))))

   ;; pulse-highlight-start-face
   ;; M-: (pulse-momentary-highlight-region (point-min) (point-max))
   `(pulse-highlight-start-face ((,class (:background ,pyrus-cyan))))

   ;; help-key-binding
   `(help-key-binding ((,class (:foreground ,pyrus-dark-cyan :background "grey96" :box (:line-width (-1 . -1) :color "grey80") :inherit fixed-pitch))))

   ;; diff
   `(diff-added ((,class (:foreground ,pyrus-black :background ,pyrus-diff-added :extend t :inherit diff-changed))))
   `(diff-removed ((,class (:foreground ,pyrus-black :background ,pyrus-diff-removed :extend t :inherit diff-changed))))
   `(diff-refine-added ((,class (:foreground ,pyrus-black :background ,pyrus-diff-refine-added :inherit diff-refine-changed))))
   `(diff-refine-removed ((,class (:foreground ,pyrus-black :background ,pyrus-diff-refine-removed :inherit diff-refine-changed))))
   `(diff-header ((,class (:foreground ,pyrus-black :background ,pyrus-diff-header :extend t))))
   `(diff-file-header ((,class (:weight bold :foreground ,pyrus-black :background ,pyrus-diff-file-header :extend t))))
   `(diff-context ((,class (:foreground ,pyrus-black :background ,pyrus-diff-context :extend t))))

   ;; smerge
   `(smerge-lower ((,class (:extend t :inherit diff-added))))
   `(smerge-upper ((,class (:extend t :inherit diff-removed))))
   `(smerge-markers ((,class (:extend t :inherit diff-context))))
   `(smerge-refined-added ((,class (:extend t :inherit diff-refine-added))))
   `(smerge-refined-removed ((,class (:extend t :inherit diff-refine-removed))))
   `(smerge-base ((,class (:foreground ,pyrus-black :background ,pyrus-smerge-base :extend t))))

   ;; completions
   `(completions-highlight ((,class (:weight medium :background ,pyrus-hl-2 :inherit highlight))))
   `(completions-common-part ((,class (:foreground ,pyrus-change :weight bold))))
   `(completions-first-difference ((,class (:foreground ,pyrus-error :weight bold))))

   ;; org-faces
   `(org-todo ((,class (:foreground ,pyrus-error :weight bold))))
   `(org-done ((,class (:foreground ,pyrus-success :weight bold))))
   `(org-hide ((,class (:foreground ,pyrus-bg-1))))
   `(org-table ((,class (:foreground ,pyrus-green-grass))))
   `(org-table-header ((,class (:inverse-video t :inherit org-table))))
   `(org-date ((,class (:foreground ,pyrus-orange-subdued))))
   `(org-date-selected ((,class (:foreground unspecified :inverse-video t :inherit org-date))))
   `(org-headline-todo ((,class (:foreground ,pyrus-tetradic-b-0))))
   `(org-headline-done ((,class (:foreground ,pyrus-tetradic-b-3))))
   `(org-document-title ((,class (:inherit font-lock-keyword-face))))
   `(org-document-info-keyword ((,class (:inherit shadow))))
   `(org-meta-line ((,class (:inherit font-lock-comment-face))))
   `(org-ellipsis ((,class (:foreground unspecified :underline nil))))

   ;; window-divider
   `(window-divider ((,class (:foreground ,pyrus-tab-3))))
   `(window-divider-first-pixel ((,class (:inherit window-divider))))
   `(window-divider-last-pixel ((,class (:inherit window-divider))))

   ;; isearch (use "M-x isearch-forward-regexp foo-\([0-9]+\)\([a-z]+\)\([0-9]+\)" to check the group faces)
   `(isearch ((,class (:foreground ,pyrus-white :background ,pyrus-tetradic-b-2))))
   `(isearch-fail ((,class (:foreground ,pyrus-white :background ,pyrus-error))))
   `(lazy-highlight ((,class (:foreground ,pyrus-white :background ,pyrus-tetradic-b-3))))
   `(isearch-group-1 ((,class (:foreground ,pyrus-white :background ,pyrus-tetradic-b-0))))
   `(isearch-group-2 ((,class (:foreground ,pyrus-white :background ,pyrus-tetradic-b-1))))

   ;; replace (use "M-x occur" to check the match face)
   `(query-replace ((,class (:inherit isearch))))
   `(match ((,class (:inherit lazy-highlight))))

   ;; re-builder
   `(reb-match-0 ((,class (:background ,pyrus-tetradic-b-0 :foreground ,pyrus-white))))
   `(reb-match-1 ((,class (:background ,pyrus-tetradic-b-1 :foreground ,pyrus-white))))
   `(reb-match-2 ((,class (:background ,pyrus-tetradic-b-2 :foreground ,pyrus-white))))
   `(reb-match-3 ((,class (:background ,pyrus-tetradic-b-3 :foreground ,pyrus-white))))

   ;; custom
   ;; (progn (setopt custom-raised-buttons nil) (setq mouse-highlight t))
   `(custom-button ((,class (:foreground ,pyrus-white :background ,pyrus-mode-line :box (:line-width 2 :style released-button)))))
   `(custom-button-pressed ((,class (:foreground ,pyrus-white :background ,pyrus-mode-line :box (:line-width 2 :style pressed-button)))))
   `(custom-button-mouse ((,class (:foreground ,pyrus-white :background ,pyrus-tab-3 :box (:line-width 2 :style released-button)))))
   `(custom-button-unraised ((,class (:foreground ,pyrus-mode-line :inherit underline))))
   `(custom-button-pressed-unraised ((,class (:foreground ,pyrus-bell :inherit custom-button-unraised))))
   `(custom-comment ((,class (:background ,pyrus-tab-3))))
   `(custom-variable-tag ((,class (:weight bold :foreground ,pyrus-tab-2))))
   `(custom-group-tag ((,class (:height 1.2 :inherit (custom-variable-tag variable-pitch)))))
   `(custom-state ((,class (:foreground ,pyrus-fl-keyword))))

   ;; widget
   `(widget-field ((,class (:foreground ,pyrus-white :background ,pyrus-tab-3 :box (:line-width (1 . -1) :color "gray46") :extend t))))
   `(widget-single-line-field ((,class (:foreground ,pyrus-white :background ,pyrus-tab-3))))

   ;; package
   `(package-status-dependency ((,class (:inherit (font-lock-string-face)))))
   `(package-mark-install-line ((,class (:foreground ,pyrus-success :background ,pyrus-hl-2 :extend t))))
   `(package-mark-delete-line ((,class (:foreground ,pyrus-error :background ,pyrus-hl-2 :extend t))))

   ;; icomplete
   `(icomplete-first-match ((,class (:foreground ,pyrus-mode-line :inherit bold))))
   `(icomplete-selected-match ((,class (:weight medium :background ,pyrus-hl-2 :extend t :inherit highlight))))

   ;; bookmark
   `(bookmark-face ((,class (:foreground ,pyrus-mode-line :distant-foreground unspecified))))
   `(bookmark-menu-bookmark ((,class (:weight bold :inherit bookmark-face))))

   ;; flymake
   `(flymake-note ((,class (:underline (:style wave :color ,pyrus-success)))))
   `(flymake-warning ((,class (:underline (:style wave :color ,pyrus-warning)))))
   `(flymake-error ((,class (:underline (:style wave :color ,pyrus-error)))))

   ;; eww
   `(eww-valid-certificate ((,class (:weight bold :foreground ,pyrus-success))))
   `(eww-invalid-certificate ((,class (:weight bold :foreground ,pyrus-error))))
   ;; Example of eww-form-text: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-text ((,class (:foreground ,pyrus-white :background ,pyrus-tab-3 :box (:line-width 1)))))
   ;; Example of eww-form-file: https://html.com/input-type-file/
   `(eww-form-file ((,class (:foreground ,pyrus-white :background ,pyrus-tab-2 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-select: http://savannah.gnu.org/projects/emacs/
   ;; Example of eww-form-select: https://git.kernel.org/pub/scm/editors/uemacs/uemacs.git/
   `(eww-form-select ((,class (:foreground ,pyrus-white :background ,pyrus-tab-1 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-submit: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-submit ((,class (:foreground ,pyrus-white :background ,pyrus-tab-2 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-checkbox: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-checkbox ((,class (:foreground ,pyrus-white :background ,pyrus-tab-1 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-textarea: https://en.wikipedia.org/w/index.php?title=Main_Page&action=edit
   `(eww-form-textarea ((,class (:foreground ,pyrus-white :background ,pyrus-tab-3 :box (:line-width 1 :color ,pyrus-tab-1)))))


   ;; third-party packages

   ;; guava-themes
   `(guava-themes-visible-bell ((,class (:foreground ,pyrus-white :background ,pyrus-bell))))

   ;; diff-hl
   `(diff-hl-change ((,class (:foreground ,pyrus-shadow :background ,pyrus-change))))
   `(diff-hl-insert ((,class (:foreground ,pyrus-shadow :background ,pyrus-success))))
   `(diff-hl-delete ((,class (:foreground ,pyrus-shadow :background ,pyrus-error))))

   ;; elfeed
   `(elfeed-search-tag-face ((,class (:foreground ,pyrus-light-purple))))
   `(elfeed-search-date-face ((,class (:foreground ,pyrus-deep-blue))))
   `(elfeed-search-feed-face ((,class (:foreground ,pyrus-cyan))))
   `(elfeed-search-title-face ((,class (:foreground ,pyrus-blue-green))))
   `(elfeed-search-unread-title-face ((,class (:weight bold :foreground ,pyrus-green-grass))))
   `(elfeed-search-filter-face ((,class (:weight bold :foreground ,pyrus-tetradic-a-1))))
   `(elfeed-search-last-update-face ((,class (:weight bold :foreground ,pyrus-tetradic-a-1))))
   `(elfeed-search-unread-count-face ((,class (:weight bold :foreground ,pyrus-tetradic-a-1))))

   `(elfeed-show-header-face ((,class (:inherit elfeed-search-date-face))))
   `(elfeed-show-author-face ((,class (:inherit elfeed-search-unread-title-face))))
   `(elfeed-show-title-face ((,class (:inherit elfeed-search-unread-title-face))))
   `(elfeed-show-date-face ((,class (:inherit elfeed-search-feed-face))))
   `(elfeed-show-feed-face ((,class (:inherit elfeed-search-feed-face))))
   `(elfeed-show-tags-face ((,class (:inherit elfeed-search-tag-face))))

   `(elfeed-log-info-level-face ((,class (:foreground ,pyrus-success))))
   `(elfeed-log-debug-level-face ((,class (:foreground ,pyrus-change))))
   `(elfeed-log-warn-level-face ((,class (:foreground ,pyrus-warning))))
   `(elfeed-log-error-level-face ((,class (:foreground ,pyrus-error))))

   ;; doom-modeline
   ;; doom-modeline-buffer-file-name-style
   `(doom-modeline-project-name ((,class (:foreground ,pyrus-tetradic-a-3 :inherit (doom-modeline bold italic)))))
   `(doom-modeline-project-dir ((,class (:foreground ,pyrus-tetradic-a-3 :inherit (doom-modeline bold)))))
   `(doom-modeline-project-root-dir ((,class (:foreground ,pyrus-tetradic-a-2 :inherit (doom-modeline bold)))))
   `(doom-modeline-project-parent-dir ((,class (:foreground ,pyrus-tetradic-a-2 :inherit (doom-modeline bold)))))
   `(doom-modeline-buffer-minor-mode ((,class (:foreground ,pyrus-tetradic-a-1 :inherit (doom-modeline)))))
   `(doom-modeline-buffer-modified ((,class (:foreground ,pyrus-tetradic-a-0 :inherit (doom-modeline warning bold)))))
   `(doom-modeline-overwrite ((,class (:foreground ,pyrus-tetradic-a-2 :inherit (doom-modeline-urgent)))))

   ;; vertico
   `(vertico-current ((,class (:weight medium :background ,pyrus-hl-2 :extend t :inherit highlight))))

   ;; corfu
   `(corfu-default ((,class (:foreground ,pyrus-fg-1 :background ,pyrus-bg-1))))
   `(corfu-current ((,class (:weight medium :background ,pyrus-hl-2 :extend t :inherit highlight))))
   `(corfu-bar ((,class (:background ,pyrus-shadow))))
   `(corfu-border ((,class (:background ,pyrus-shadow))))

   ;; orderless
   `(orderless-match-face-0 ((,class (:foreground ,pyrus-tetradic-b-0 :weight bold))))
   `(orderless-match-face-1 ((,class (:foreground ,pyrus-tetradic-b-1 :weight bold))))
   `(orderless-match-face-2 ((,class (:foreground ,pyrus-tetradic-b-2 :weight bold))))
   `(orderless-match-face-3 ((,class (:foreground ,pyrus-tetradic-b-3 :weight bold))))

   ;; prescient (vertico-prescient-enable-filtering, corfu-prescient-enable-filtering)
   `(prescient-primary-highlight ((,class (:foreground ,pyrus-complementary-a-0 :weight bold))))
   `(prescient-secondary-highlight ((,class (:foreground ,pyrus-complementary-a-1 :underline t :weight bold))))

   ;; envrc
   `(envrc-mode-line-error-face ((,class (:inherit error))))
   `(envrc-mode-line-denied-face ((,class (:inherit warning))))
   `(envrc-mode-line-on-face ((,class (:inherit success))))
   `(envrc-mode-line-none-face ((,class (:inherit warning))))
   `(envrc-mode-line-running-face ((,class (:inherit warning))))

   ;; devdocs
   `(devdocs-code-block ((,class (:weight bold :background ,pyrus-hl-1 :extend t))))

   ;; pdf-tools
   `(pdf-view-region ((,class (:foreground ,pyrus-white :background ,pyrus-tetradic-b-3 :inherit region))))

   ;; idle-highlight
   `(idle-highlight ((,class (:foreground ,pyrus-fg-1 :background ,pyrus-hl-2 :inherit region))))

   ;; keycast
   `(keycast-command ((,class (:weight bold))))
   `(keycast-key ((,class (:foreground ,pyrus-white :background ,pyrus-tab-3 :box (:line-width -3 :style released-button) :inherit fixed-pitch))))

   ;; nerd-icons
   ;; nerd-icons-completion
   `(nerd-icons-completion-dir-face ((,class (:foreground unspecified :inherit font-lock-function-name-face))))))

(provide-theme 'guava-themes-pyrus)

;; Local Variables:
;; no-byte-compile: t
;; End:

;;; guava-themes-pyrus-theme.el ends here
