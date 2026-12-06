;;; guava-themes-acer-theme.el --- A theme inspired by maple colors -*- lexical-binding: t; -*-

;; Copyright (C) 2025-2026

;; Author: Geralld Borbón <geralldborbon@gmail.com>
;; Created: Jan 12, 2026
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
;; A theme inspired by maple colors.
;;
;;; Code:

(require 'guava-themes)

(deftheme guava-themes-acer
  "A theme inspired by maple colors."
  :background-mode 'light
  :family 'guava-themes
  :kind 'color-scheme)

(let* (
       (class '((class color) (min-colors 257)))

       ;; Effective colors
       (acer-black                     "#000000")
       (acer-white                     "#FFFFFF")

       (acer-green                     "#237c34")
       (acer-green-cyan                "#277a6a")
       (acer-deep-green                "#006041")

       (acer-light-orange              "#eb8c4e")
       (acer-orange                    "#e76144")
       (acer-orange-pink               "#cd475f")
       (acer-autumn                    "#ff8c4e")

       (acer-deep-brown                "#8c695a")

       (acer-light-blue                "#3a9187")
       (acer-deep-blue                 "#1B3B4D")
       (acer-cyan                      "#009b9b")
       (acer-dark-cyan                 "#006969")

       (acer-purple                    "#8a618a")
       (acer-deep-purple               "#60366e")
       (acer-purple-red                "#9b234b")
       (acer-purple-pink               "#5f2258")

       ;; Harmonic colors
       (acer-complementary-a-0         "#4680DE")
       (acer-complementary-a-1         "#DE4680")

       (acer-tetradic-a-0              "#CEB2D7")
       (acer-tetradic-a-1              "#D7BBB2")
       (acer-tetradic-a-2              "#B2CED7")
       (acer-tetradic-a-3              "#BBD7B2")

       (acer-tetradic-b-0              "#9C50AA")
       (acer-tetradic-b-1              "#5DAA50")
       (acer-tetradic-b-2              "#AA6F50")
       (acer-tetradic-b-3              "#508AAA")

       ;; Symbolic colors
       (acer-mode-line                 acer-orange)
       (acer-mode-line-inactive        acer-light-orange)
       (acer-mode-line-modified        acer-tetradic-a-0)

       (acer-fg-1                      "#000000")
       (acer-fg-2                      "#3c3c3c")
       (acer-bg-1                      "#f0bb78")
       (acer-hl-1                      (guava-themes--add-offsets-to-hex acer-bg-1 15 15 15))
       (acer-hl-2                      (guava-themes--color-interpolation acer-bg-1 acer-mode-line 0.25))
       (acer-shadow                    "#717171")
       (acer-tooltip                   "#ffffe0")
       (acer-region-1                  "#c89964")
       (acer-region-2                  "#b49978")
       (acer-paren                     acer-mode-line)
       (acer-bell                      "#4478E7")

       (acer-tab-1                     acer-mode-line)
       (acer-tab-2                     acer-mode-line-inactive)
       (acer-tab-3                     "#dca56e")

       (acer-error                     "#d70000")
       (acer-warning                   "#b4a000")
       (acer-success                   "#28823c")
       (acer-change                    "#2134d5")

       (acer-diff-added                "#c8f0c8")
       (acer-diff-removed              "#f0c8c8")
       (acer-diff-refine-added         "#78f078")
       (acer-diff-refine-removed       "#f07878")
       (acer-diff-header               "#b4b4b4")
       (acer-diff-file-header          "#8c8c8c")
       (acer-diff-context              "#dcdcdc")
       (acer-smerge-base               "#C8C8F0")

       (acer-fl-comment                acer-deep-green)
       (acer-fl-string                 acer-deep-brown)
       (acer-fl-keyword                acer-deep-purple)
       (acer-fl-builtin                acer-orange)
       (acer-fl-type                   acer-green)
       (acer-fl-function-name          acer-purple-red)
       (acer-fl-variable-name          acer-orange-pink)
       (acer-fl-constant               acer-green-cyan)
       (acer-fl-warning                acer-warning)
       (acer-fl-punctuation            acer-fg-2)
       (acer-fl-negation-char          acer-light-blue))

  (custom-theme-set-faces
   'guava-themes-acer

   ;; built-in faces

   ;; default
   `(default ((,class (:foreground ,acer-fg-1 :background ,acer-bg-1))))

   ;; error, warning, success
   `(error ((,class (:foreground ,acer-error :weight bold))))
   `(warning ((,class (:foreground ,acer-warning :weight bold))))
   `(success ((,class (:foreground ,acer-success :weight bold))))

   ;; highlight
   `(highlight ((,class (:background ,acer-hl-1))))

   ;; shadow
   `(shadow ((,class (:foreground ,acer-shadow))))

   ;; tooltip
   `(tooltip ((,class (:weight bold :foreground ,acer-black :background ,acer-tooltip :inherit variable-pitch))))

   ;; region
   `(region ((,class (:background ,acer-region-1 :extend t))))
   `(secondary-selection ((,class (:background ,acer-region-2 :extend t))))

   ;; font-lock
   `(font-lock-comment-face ((,class (:foreground ,acer-fl-comment :weight medium))))
   `(font-lock-string-face ((,class (:foreground ,acer-fl-string :weight medium))))
   `(font-lock-keyword-face ((,class (:foreground ,acer-fl-keyword :weight medium))))
   `(font-lock-builtin-face ((,class (:foreground ,acer-fl-builtin :weight medium))))
   `(font-lock-type-face ((,class (:foreground ,acer-fl-type :weight medium))))
   `(font-lock-function-name-face ((,class (:foreground ,acer-fl-function-name :weight medium))))
   `(font-lock-variable-name-face ((,class (:foreground ,acer-fl-variable-name :weight medium))))
   `(font-lock-constant-face ((,class (:foreground ,acer-fl-constant :weight medium))))
   `(font-lock-warning-face ((,class (:inherit warning))))
   `(font-lock-punctuation-face ((,class (:foreground ,acer-fl-punctuation :weight medium))))
   `(font-lock-negation-char-face ((,class (:foreground ,acer-fl-negation-char :weight medium))))

   ;; cursor
   `(cursor ((,class (:foreground ,acer-black :background ,acer-mode-line))))

   ;; fringe
   `(fringe ((,class (:foreground ,acer-fl-builtin :background ,acer-bg-1))))

   ;; line-number
   `(line-number ((,class (:foreground ,acer-fg-1 :inherit default))))
   `(line-number-current-line ((,class (:foreground ,acer-mode-line :weight bold :inherit (highlight line-number)))))
   `(line-number-minor-tick ((,class (:foreground ,acer-white :background ,acer-tab-2 :inherit line-number))))
   `(line-number-major-tick ((,class (:foreground ,acer-white :background ,acer-tab-3 :inherit line-number))))

   ;; mode-line
   `(mode-line ((,class (:foreground ,acer-white :background ,acer-mode-line
                                          :box ,(if guava-themes-boxed-mode-line
                                                    '(:line-width -1 :style released-button)
                                                  'unspecified)))))
   `(mode-line-inactive ((,class (:background ,acer-mode-line-inactive :inherit mode-line))))
   `(mode-line-emphasis ((,class (:weight bold))))
   `(mode-line-highlight ((,class (:foreground unspecified :background unspecified :box (:line-width 2 :color "grey40" :style released-button)))))

   ;; minibuffer
   `(minibuffer-prompt ((,class (:weight bold :foreground ,acer-mode-line))))

   ;; borders
   `(vertical-border ((,class (:foreground ,acer-mode-line))))

   ;; header-line
   `(header-line ((,class (:background ,acer-tab-1 :inherit mode-line))))
   `(which-func ((,class (:weight bold :foreground ,acer-mode-line-modified))))

   ;; tab-bar
   `(tab-bar ((,class (:foreground ,acer-white :background ,acer-tab-2 :weight bold :inherit mode-line))))
   `(tab-bar-tab ((,class (:foreground ,acer-white :background ,acer-tab-1 :inherit tab-bar))))
   `(tab-bar-tab-inactive ((,class (:foreground ,acer-white :background ,acer-tab-2 :inherit tab-bar-tab))))

   ;; tab-line
   `(tab-line ((,class (:foreground ,acer-white :background ,acer-tab-2 :weight bold :inherit mode-line))))
   `(tab-line-tab ((,class (:foreground ,acer-white :background ,acer-tab-2 :inherit tab-line))))
   `(tab-line-tab-current ((,class (:foreground ,acer-white :background ,acer-tab-1 :inherit tab-line-tab))))
   `(tab-line-tab-inactive ((,class (:foreground ,acer-white :background ,acer-tab-2 :inherit tab-line-tab))))
   `(tab-line-tab-inactive-alternate ((,class (:foreground ,acer-white :background ,acer-tab-3 :inherit tab-line-tab))))
   `(tab-line-tab-modified ((,class (:foreground ,acer-mode-line-modified :weight bold))))
   `(tab-line-tab-special ((,class (:slant italic :weight bold))))
   `(tab-line-highlight ((,class (:foreground unspecified :background unspecified :box (:line-width 2 :style released-button)))))

   ;; parentheses
   `(show-paren-match ((,class (:foreground ,acer-bg-1 :background ,acer-paren))))
   `(show-paren-mismatch ((,class (:background ,acer-error :inherit show-paren-match))))

   ;; trailing whitespaces
   `(trailing-whitespace ((,class (:background ,acer-error))))

   ;; links
   `(link ((,class (:foreground ,acer-cyan :underline t :weight bold))))
   `(link-visited ((,class (:foreground ,acer-dark-cyan :underline t :weight bold))))

   ;; outline
   `(outline-1 ((,class (:foreground ,acer-purple-red :weight medium))))
   `(outline-2 ((,class (:foreground ,acer-deep-green :weight medium))))
   `(outline-3 ((,class (:foreground ,acer-purple :weight medium))))
   `(outline-4 ((,class (:foreground ,acer-deep-blue :weight medium))))
   `(outline-5 ((,class (:inherit outline-1))))
   `(outline-6 ((,class (:inherit outline-2))))
   `(outline-7 ((,class (:inherit outline-3))))
   `(outline-8 ((,class (:inherit outline-4))))

   ;; homoglyph, escape-glyph, nobreak-space (C-x 8 RET "FORM FEED") (C-x 8 RET "NO-BREAK SPACE")
   `(homoglyph ((,class (:foreground ,acer-cyan))))
   `(escape-glyph ((,class (:inherit homoglyph))))
   `(nobreak-space ((,class (:box (:line-width (2 . 2)) :inherit homoglyph))))
   `(nobreak-hyphen ((,class (:inherit homoglyph))))

   ;; pulse-highlight-start-face
   ;; M-: (pulse-momentary-highlight-region (point-min) (point-max))
   `(pulse-highlight-start-face ((,class (:background ,acer-cyan))))

   ;; help-key-binding
   `(help-key-binding ((,class (:foreground ,acer-dark-cyan :background "grey96" :box (:line-width (-1 . -1) :color "grey80") :inherit fixed-pitch))))

   ;; diff
   `(diff-added ((,class (:foreground ,acer-black :background ,acer-diff-added :extend t :inherit diff-changed))))
   `(diff-removed ((,class (:foreground ,acer-black :background ,acer-diff-removed :extend t :inherit diff-changed))))
   `(diff-refine-added ((,class (:foreground ,acer-black :background ,acer-diff-refine-added :inherit diff-refine-changed))))
   `(diff-refine-removed ((,class (:foreground ,acer-black :background ,acer-diff-refine-removed :inherit diff-refine-changed))))
   `(diff-header ((,class (:foreground ,acer-black :background ,acer-diff-header :extend t))))
   `(diff-file-header ((,class (:weight bold :foreground ,acer-black :background ,acer-diff-file-header :extend t))))
   `(diff-context ((,class (:foreground ,acer-black :background ,acer-diff-context :extend t))))

   ;; smerge
   `(smerge-lower ((,class (:extend t :inherit diff-added))))
   `(smerge-upper ((,class (:extend t :inherit diff-removed))))
   `(smerge-markers ((,class (:extend t :inherit diff-context))))
   `(smerge-refined-added ((,class (:extend t :inherit diff-refine-added))))
   `(smerge-refined-removed ((,class (:extend t :inherit diff-refine-removed))))
   `(smerge-base ((,class (:foreground ,acer-black :background ,acer-smerge-base :extend t))))

   ;; completions
   `(completions-highlight ((,class (:weight medium :background ,acer-hl-2 :inherit highlight))))
   `(completions-common-part ((,class (:foreground ,acer-change :weight bold))))
   `(completions-first-difference ((,class (:foreground ,acer-error :weight bold))))

   ;; org-faces
   `(org-todo ((,class (:foreground ,acer-error :weight bold))))
   `(org-done ((,class (:foreground ,acer-success :weight bold))))
   `(org-hide ((,class (:foreground ,acer-bg-1))))
   `(org-table ((,class (:foreground ,acer-deep-green))))
   `(org-table-header ((,class (:inverse-video t :inherit org-table))))
   `(org-date ((,class (:foreground ,acer-light-blue))))
   `(org-date-selected ((,class (:foreground unspecified :inverse-video t :inherit org-date))))
   `(org-headline-todo ((,class (:foreground ,acer-tetradic-b-0))))
   `(org-headline-done ((,class (:foreground ,acer-tetradic-b-3))))
   `(org-document-title ((,class (:inherit font-lock-keyword-face))))
   `(org-document-info-keyword ((,class (:inherit shadow))))
   `(org-meta-line ((,class (:inherit font-lock-comment-face))))
   `(org-ellipsis ((,class (:foreground unspecified :underline nil))))

   ;; window-divider
   `(window-divider ((,class (:foreground ,acer-tab-3))))
   `(window-divider-first-pixel ((,class (:inherit window-divider))))
   `(window-divider-last-pixel ((,class (:inherit window-divider))))

   ;; isearch (use "M-x isearch-forward-regexp foo-\([0-9]+\)\([a-z]+\)\([0-9]+\)" to check the group faces)
   `(isearch ((,class (:foreground ,acer-white :background ,acer-tetradic-b-2))))
   `(isearch-fail ((,class (:foreground ,acer-white :background ,acer-error))))
   `(lazy-highlight ((,class (:foreground ,acer-white :background ,acer-tetradic-b-3))))
   `(isearch-group-1 ((,class (:foreground ,acer-white :background ,acer-tetradic-b-0))))
   `(isearch-group-2 ((,class (:foreground ,acer-white :background ,acer-tetradic-b-1))))

   ;; replace (use "M-x occur" to check the match face)
   `(query-replace ((,class (:inherit isearch))))
   `(match ((,class (:inherit lazy-highlight))))

   ;; re-builder
   `(reb-match-0 ((,class (:background ,acer-tetradic-b-0 :foreground ,acer-white))))
   `(reb-match-1 ((,class (:background ,acer-tetradic-b-1 :foreground ,acer-white))))
   `(reb-match-2 ((,class (:background ,acer-tetradic-b-2 :foreground ,acer-white))))
   `(reb-match-3 ((,class (:background ,acer-tetradic-b-3 :foreground ,acer-white))))

   ;; custom
   ;; (progn (setopt custom-raised-buttons nil) (setq mouse-highlight t))
   `(custom-button ((,class (:foreground ,acer-white :background ,acer-mode-line :box (:line-width 2 :style released-button)))))
   `(custom-button-pressed ((,class (:foreground ,acer-white :background ,acer-mode-line :box (:line-width 2 :style pressed-button)))))
   `(custom-button-mouse ((,class (:foreground ,acer-white :background ,acer-tab-3 :box (:line-width 2 :style released-button)))))
   `(custom-button-unraised ((,class (:foreground ,acer-mode-line :inherit underline))))
   `(custom-button-pressed-unraised ((,class (:foreground ,acer-bell :inherit custom-button-unraised))))
   `(custom-comment ((,class (:background ,acer-tab-3))))
   `(custom-variable-tag ((,class (:weight bold :foreground ,acer-tab-2))))
   `(custom-group-tag ((,class (:height 1.2 :inherit (custom-variable-tag variable-pitch)))))
   `(custom-state ((,class (:foreground ,acer-fl-keyword))))

   ;; widget
   `(widget-field ((,class (:background ,acer-tab-3 :box (:line-width (1 . -1) :color "gray46") :extend t))))
   `(widget-single-line-field ((,class (:background ,acer-tab-3))))

   ;; package
   `(package-status-dependency ((,class (:inherit (font-lock-string-face)))))
   `(package-mark-install-line ((,class (:foreground ,acer-success :background ,acer-hl-2 :extend t))))
   `(package-mark-delete-line ((,class (:foreground ,acer-error :background ,acer-hl-2 :extend t))))

   ;; icomplete
   `(icomplete-first-match ((,class (:foreground ,acer-mode-line :inherit bold))))
   `(icomplete-selected-match ((,class (:weight medium :background ,acer-hl-2 :extend t :inherit highlight))))

   ;; bookmark
   `(bookmark-face ((,class (:foreground ,acer-mode-line :distant-foreground unspecified))))
   `(bookmark-menu-bookmark ((,class (:weight bold :inherit bookmark-face))))

   ;; flymake
   `(flymake-note ((,class (:underline (:style wave :color ,acer-success)))))
   `(flymake-warning ((,class (:underline (:style wave :color ,acer-warning)))))
   `(flymake-error ((,class (:underline (:style wave :color ,acer-error)))))

   ;; eww
   `(eww-valid-certificate ((,class (:weight bold :foreground ,acer-success))))
   `(eww-invalid-certificate ((,class (:weight bold :foreground ,acer-error))))
   ;; Example of eww-form-text: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-text ((,class (:foreground ,acer-fg-1 :background ,acer-tab-3 :box (:line-width 1)))))
   ;; Example of eww-form-file: https://html.com/input-type-file/
   `(eww-form-file ((,class (:foreground ,acer-fg-1 :background ,acer-tab-2 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-select: http://savannah.gnu.org/projects/emacs/
   ;; Example of eww-form-select: https://git.kernel.org/pub/scm/editors/uemacs/uemacs.git/
   `(eww-form-select ((,class (:foreground ,acer-fg-1 :background ,acer-tab-1 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-submit: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-submit ((,class (:foreground ,acer-fg-1 :background ,acer-tab-2 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-checkbox: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-checkbox ((,class (:foreground ,acer-fg-1 :background ,acer-tab-1 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-textarea: https://en.wikipedia.org/w/index.php?title=Main_Page&action=edit
   `(eww-form-textarea ((,class (:foreground ,acer-fg-1 :background ,acer-tab-3 :box (:line-width 1 :color ,acer-tab-1)))))


   ;; third-party packages

   ;; guava-themes
   `(guava-themes-visible-bell ((,class (:foreground ,acer-white :background ,acer-bell))))

   ;; diff-hl
   `(diff-hl-change ((,class (:foreground ,acer-shadow :background ,acer-change))))
   `(diff-hl-insert ((,class (:foreground ,acer-shadow :background ,acer-success))))
   `(diff-hl-delete ((,class (:foreground ,acer-shadow :background ,acer-error))))

   ;; elfeed
   `(elfeed-search-tag-face ((,class (:foreground ,acer-orange-pink))))
   `(elfeed-search-date-face ((,class (:foreground ,acer-deep-green))))
   `(elfeed-search-feed-face ((,class (:foreground ,acer-purple))))
   `(elfeed-search-title-face ((,class (:foreground ,acer-deep-brown))))
   `(elfeed-search-unread-title-face ((,class (:weight bold :foreground ,acer-deep-purple))))
   `(elfeed-search-filter-face ((,class (:weight bold :foreground ,acer-tetradic-a-1))))
   `(elfeed-search-last-update-face ((,class (:weight bold :foreground ,acer-tetradic-a-1))))
   `(elfeed-search-unread-count-face ((,class (:weight bold :foreground ,acer-tetradic-a-1))))

   `(elfeed-show-header-face ((,class (:inherit elfeed-search-date-face))))
   `(elfeed-show-author-face ((,class (:inherit elfeed-search-unread-title-face))))
   `(elfeed-show-title-face ((,class (:inherit elfeed-search-unread-title-face))))
   `(elfeed-show-date-face ((,class (:inherit elfeed-search-feed-face))))
   `(elfeed-show-feed-face ((,class (:inherit elfeed-search-feed-face))))
   `(elfeed-show-tags-face ((,class (:inherit elfeed-search-tag-face))))

   `(elfeed-log-info-level-face ((,class (:foreground ,acer-success))))
   `(elfeed-log-debug-level-face ((,class (:foreground ,acer-change))))
   `(elfeed-log-warn-level-face ((,class (:foreground ,acer-warning))))
   `(elfeed-log-error-level-face ((,class (:foreground ,acer-error))))

   ;; doom-modeline
   ;; doom-modeline-buffer-file-name-style
   `(doom-modeline-project-name ((,class (:foreground ,acer-tetradic-a-3 :inherit (doom-modeline bold italic)))))
   `(doom-modeline-project-dir ((,class (:foreground ,acer-tetradic-a-3 :inherit (doom-modeline bold)))))
   `(doom-modeline-project-root-dir ((,class (:foreground ,acer-tetradic-a-2 :inherit (doom-modeline bold)))))
   `(doom-modeline-project-parent-dir ((,class (:foreground ,acer-tetradic-a-2 :inherit (doom-modeline bold)))))
   `(doom-modeline-buffer-minor-mode ((,class (:foreground ,acer-tetradic-a-1 :inherit (doom-modeline)))))
   `(doom-modeline-buffer-modified ((,class (:foreground ,acer-tetradic-a-0 :inherit (doom-modeline warning bold)))))
   `(doom-modeline-overwrite ((,class (:foreground ,acer-tetradic-a-2 :inherit (doom-modeline-urgent)))))

   ;; vertico
   `(vertico-current ((,class (:weight medium :background ,acer-hl-2 :extend t :inherit highlight))))

   ;; corfu
   `(corfu-default ((,class (:foreground ,acer-fg-1 :background ,acer-bg-1))))
   `(corfu-current ((,class (:weight medium :background ,acer-hl-2 :extend t :inherit highlight))))
   `(corfu-bar ((,class (:background ,acer-shadow))))
   `(corfu-border ((,class (:background ,acer-shadow))))

   ;; orderless
   `(orderless-match-face-0 ((,class (:foreground ,acer-tetradic-b-0 :weight bold))))
   `(orderless-match-face-1 ((,class (:foreground ,acer-tetradic-b-1 :weight bold))))
   `(orderless-match-face-2 ((,class (:foreground ,acer-tetradic-b-2 :weight bold))))
   `(orderless-match-face-3 ((,class (:foreground ,acer-tetradic-b-3 :weight bold))))

   ;; prescient (vertico-prescient-enable-filtering, corfu-prescient-enable-filtering)
   `(prescient-primary-highlight ((,class (:foreground ,acer-complementary-a-0 :weight bold))))
   `(prescient-secondary-highlight ((,class (:foreground ,acer-complementary-a-1 :underline t :weight bold))))

   ;; envrc
   `(envrc-mode-line-error-face ((,class (:inherit error))))
   `(envrc-mode-line-denied-face ((,class (:inherit warning))))
   `(envrc-mode-line-on-face ((,class (:inherit success))))
   `(envrc-mode-line-none-face ((,class (:inherit warning))))
   `(envrc-mode-line-running-face ((,class (:inherit warning))))

   ;; devdocs
   `(devdocs-code-block ((,class (:weight bold :background ,acer-hl-1 :extend t))))

   ;; pdf-tools
   `(pdf-view-region ((,class (:foreground ,acer-white :background ,acer-tetradic-b-3 :inherit region))))

   ;; idle-highlight
   `(idle-highlight ((,class (:foreground ,acer-fg-1 :background ,acer-hl-2 :inherit region))))

   ;; keycast
   `(keycast-command ((,class (:weight bold))))
   `(keycast-key ((,class (:foreground ,acer-white :background ,acer-tab-3 :box (:line-width -3 :style released-button) :inherit fixed-pitch))))

   ;; nerd-icons
   ;; nerd-icons-completion
   `(nerd-icons-completion-dir-face ((,class (:foreground unspecified :inherit font-lock-function-name-face))))))

(provide-theme 'guava-themes-acer)

;; Local Variables:
;; no-byte-compile: t
;; End:

;;; guava-themes-acer-theme.el ends here
