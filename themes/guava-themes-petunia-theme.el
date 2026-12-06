;;; guava-themes-petunia-theme.el --- A theme inspired by petunia colors -*- lexical-binding: t; -*-

;; Copyright (C) 2025-2026

;; Author: Geralld Borbón <geralldborbon@gmail.com>
;; Created: Apr 19, 2026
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
;; A theme inspired by petunia colors.
;;
;;; Code:

(require 'guava-themes)

(deftheme guava-themes-petunia
  "A theme inspired by petunia colors."
  :background-mode 'dark
  :family 'guava-themes
  :kind 'color-scheme)

(let* (
       (class '((class color) (min-colors 257)))

       ;; Effective colors
       (petunia-black                     "#000000")
       (petunia-white                     "#FFFFFF")

       (petunia-red                       "#e60046")
       (petunia-pink                      "#be64aa")
       (petunia-cream                     "#ffa0a0")
       (petunia-light-orange              "#ffb478")
       (petunia-orange                    "#ff8728")

       (petunia-yellow                    "#e6e678")

       (petunia-light-green               "#78c878")
       (petunia-green-forest              "#008741")

       (petunia-blue                      "#287dd7")
       (petunia-cyan                      "#00d7d7")
       (petunia-dark-cyan                 "#007373")

       (petunia-purple                    "#8264c3")

       ;; Harmonic colors
       (petunia-complementary-a-0         "#46C8A5")
       (petunia-complementary-a-1         "#C84669")

       (petunia-tetradic-a-0              "#a9c9d7")
       (petunia-tetradic-a-1              "#CEA9D7")
       (petunia-tetradic-a-2              "#D7B7A9")
       (petunia-tetradic-a-3              "#B2D7A9")

       (petunia-tetradic-b-0              "#A646B9")
       (petunia-tetradic-b-1              "#59B946")
       (petunia-tetradic-b-2              "#B96C46")
       (petunia-tetradic-b-3              "#4693B9")

       ;; Symbolic colors
       (petunia-mode-line                 petunia-purple)
       (petunia-mode-line-inactive        petunia-green-forest)
       (petunia-mode-line-modified        petunia-tetradic-a-0)

       (petunia-fg-1                      "#FFFFFF")
       (petunia-fg-2                      "#c3c3c3")
       (petunia-bg-1                      "#000000")
       (petunia-hl-1                      (guava-themes--add-offsets-to-hex petunia-bg-1 30 30 30))
       (petunia-hl-2                      (guava-themes--color-interpolation petunia-bg-1 petunia-mode-line 0.35))
       (petunia-shadow                    "#b3b3b3")
       (petunia-tooltip                   "#ffffe0")
       (petunia-region-1                  "#3246cd")
       (petunia-region-2                  "#32a0cd")
       (petunia-paren                     petunia-mode-line)
       (petunia-bell                      "#FFDB5A")

       (petunia-tab-1                     petunia-mode-line)
       (petunia-tab-2                     petunia-mode-line-inactive)
       (petunia-tab-3                     "#006941")

       (petunia-error                     "#FF0000")
       (petunia-warning                   "#ffff00")
       (petunia-success                   "#00ff00")
       (petunia-change                    "#3246cd")

       (petunia-diff-added                "#5aa05a")
       (petunia-diff-removed              "#a05a5a")
       (petunia-diff-refine-added         "#007800")
       (petunia-diff-refine-removed       "#780000")
       (petunia-diff-header               "#5a5a5a")
       (petunia-diff-file-header          "#3c3c3c")
       (petunia-diff-context              "#828282")
       (petunia-smerge-base               "#5A5AA0")

       (petunia-fl-comment                petunia-light-green)
       (petunia-fl-string                 petunia-orange)
       (petunia-fl-keyword                petunia-green-forest)
       (petunia-fl-builtin                petunia-purple)
       (petunia-fl-type                   petunia-blue)
       (petunia-fl-function-name          petunia-red)
       (petunia-fl-variable-name          petunia-pink)
       (petunia-fl-constant               petunia-yellow)
       (petunia-fl-warning                petunia-warning)
       (petunia-fl-punctuation            petunia-fg-2)
       (petunia-fl-negation-char          petunia-light-orange))

  (custom-theme-set-faces
   'guava-themes-petunia

   ;; built-in faces

   ;; default
   `(default ((,class (:foreground ,petunia-fg-1 :background ,petunia-bg-1))))

   ;; error, warning, success
   `(error ((,class (:foreground ,petunia-error :weight bold))))
   `(warning ((,class (:foreground ,petunia-warning :weight bold))))
   `(success ((,class (:foreground ,petunia-success :weight bold))))

   ;; highlight
   `(highlight ((,class (:background ,petunia-hl-1))))

   ;; shadow
   `(shadow ((,class (:foreground ,petunia-shadow))))

   ;; tooltip
   `(tooltip ((,class (:weight bold :foreground ,petunia-black :background ,petunia-tooltip :inherit variable-pitch))))

   ;; region
   `(region ((,class (:background ,petunia-region-1 :extend t))))
   `(secondary-selection ((,class (:background ,petunia-region-2 :extend t))))

   ;; font-lock
   `(font-lock-comment-face ((,class (:foreground ,petunia-fl-comment :weight medium))))
   `(font-lock-string-face ((,class (:foreground ,petunia-fl-string :weight medium))))
   `(font-lock-keyword-face ((,class (:foreground ,petunia-fl-keyword :weight medium))))
   `(font-lock-builtin-face ((,class (:foreground ,petunia-fl-builtin :weight medium))))
   `(font-lock-type-face ((,class (:foreground ,petunia-fl-type :weight medium))))
   `(font-lock-function-name-face ((,class (:foreground ,petunia-fl-function-name :weight medium))))
   `(font-lock-variable-name-face ((,class (:foreground ,petunia-fl-variable-name :weight medium))))
   `(font-lock-constant-face ((,class (:foreground ,petunia-fl-constant :weight medium))))
   `(font-lock-warning-face ((,class (:inherit warning))))
   `(font-lock-punctuation-face ((,class (:foreground ,petunia-fl-punctuation :weight medium))))
   `(font-lock-negation-char-face ((,class (:foreground ,petunia-fl-negation-char :weight medium))))

   ;; cursor
   `(cursor ((,class (:foreground ,petunia-white :background ,petunia-mode-line))))

   ;; fringe
   `(fringe ((,class (:foreground ,petunia-fl-builtin :background ,petunia-bg-1))))

   ;; line-number
   `(line-number ((,class (:foreground ,petunia-fg-1 :inherit default))))
   `(line-number-current-line ((,class (:foreground ,petunia-mode-line :weight bold :inherit (highlight line-number)))))
   `(line-number-minor-tick ((,class (:foreground ,petunia-white :background ,petunia-tab-2 :inherit line-number))))
   `(line-number-major-tick ((,class (:foreground ,petunia-white :background ,petunia-tab-3 :inherit line-number))))

   ;; mode-line
   `(mode-line ((,class (:foreground ,petunia-white :background ,petunia-mode-line
                                             :box ,(if guava-themes-boxed-mode-line
                                                       '(:line-width -1 :style released-button)
                                                     'unspecified)))))
   `(mode-line-inactive ((,class (:background ,petunia-mode-line-inactive :inherit mode-line))))
   `(mode-line-emphasis ((,class (:weight bold))))
   `(mode-line-highlight ((,class (:foreground unspecified :background unspecified :box (:line-width 2 :color "grey40" :style released-button)))))

   ;; minibuffer
   `(minibuffer-prompt ((,class (:weight bold :foreground ,petunia-mode-line))))

   ;; borders
   `(vertical-border ((,class (:foreground ,petunia-mode-line))))

   ;; header-line
   `(header-line ((,class (:background ,petunia-tab-1 :inherit mode-line))))
   `(which-func ((,class (:weight bold :foreground ,petunia-mode-line-modified))))

   ;; tab-bar
   `(tab-bar ((,class (:foreground ,petunia-white :background ,petunia-tab-2 :weight bold :inherit mode-line))))
   `(tab-bar-tab ((,class (:foreground ,petunia-white :background ,petunia-tab-1 :inherit tab-bar))))
   `(tab-bar-tab-inactive ((,class (:foreground ,petunia-white :background ,petunia-tab-2 :inherit tab-bar-tab))))

   ;; tab-line
   `(tab-line ((,class (:foreground ,petunia-white :background ,petunia-tab-2 :weight bold :inherit mode-line))))
   `(tab-line-tab ((,class (:foreground ,petunia-white :background ,petunia-tab-2 :inherit tab-line))))
   `(tab-line-tab-current ((,class (:foreground ,petunia-white :background ,petunia-tab-1 :inherit tab-line-tab))))
   `(tab-line-tab-inactive ((,class (:foreground ,petunia-white :background ,petunia-tab-2 :inherit tab-line-tab))))
   `(tab-line-tab-inactive-alternate ((,class (:foreground ,petunia-white :background ,petunia-tab-3 :inherit tab-line-tab))))
   `(tab-line-tab-modified ((,class (:foreground ,petunia-mode-line-modified :weight bold))))
   `(tab-line-tab-special ((,class (:slant italic :weight bold))))
   `(tab-line-highlight ((,class (:foreground unspecified :background unspecified :box (:line-width 2 :style released-button)))))

   ;; parentheses
   `(show-paren-match ((,class (:foreground ,petunia-bg-1 :background ,petunia-paren))))
   `(show-paren-mismatch ((,class (:background ,petunia-error :inherit show-paren-match))))

   ;; trailing whitespaces
   `(trailing-whitespace ((,class (:background ,petunia-error))))

   ;; links
   `(link ((,class (:foreground ,petunia-cyan :underline t :weight bold))))
   `(link-visited ((,class (:foreground ,petunia-dark-cyan :underline t :weight bold))))

   ;; outline
   `(outline-1 ((,class (:foreground ,petunia-red :weight medium))))
   `(outline-2 ((,class (:foreground ,petunia-green-forest :weight medium))))
   `(outline-3 ((,class (:foreground ,petunia-yellow :weight medium))))
   `(outline-4 ((,class (:foreground ,petunia-purple :weight medium))))
   `(outline-5 ((,class (:inherit outline-1))))
   `(outline-6 ((,class (:inherit outline-2))))
   `(outline-7 ((,class (:inherit outline-3))))
   `(outline-8 ((,class (:inherit outline-4))))

   ;; homoglyph, escape-glyph, nobreak-space (C-x 8 RET "FORM FEED") (C-x 8 RET "NO-BREAK SPACE")
   `(homoglyph ((,class (:foreground ,petunia-cyan))))
   `(escape-glyph ((,class (:inherit homoglyph))))
   `(nobreak-space ((,class (:box (:line-width (2 . 2)) :inherit homoglyph))))
   `(nobreak-hyphen ((,class (:inherit homoglyph))))

   ;; pulse-highlight-start-face
   ;; M-: (pulse-momentary-highlight-region (point-min) (point-max))
   `(pulse-highlight-start-face ((,class (:background ,petunia-cyan))))

   ;; help-key-binding
   `(help-key-binding ((,class (:foreground ,petunia-cyan :background "grey19" :box (:line-width (-1 . -1) :color "grey35") :inherit fixed-pitch))))

   ;; diff
   `(diff-added ((,class (:foreground ,petunia-white :background ,petunia-diff-added :extend t :inherit diff-changed))))
   `(diff-removed ((,class (:foreground ,petunia-white :background ,petunia-diff-removed :extend t :inherit diff-changed))))
   `(diff-refine-added ((,class (:foreground ,petunia-white :background ,petunia-diff-refine-added :inherit diff-refine-changed))))
   `(diff-refine-removed ((,class (:foreground ,petunia-white :background ,petunia-diff-refine-removed :inherit diff-refine-changed))))
   `(diff-header ((,class (:foreground ,petunia-white :background ,petunia-diff-header :extend t))))
   `(diff-file-header ((,class (:weight bold :foreground ,petunia-white :background ,petunia-diff-file-header :extend t))))
   `(diff-context ((,class (:foreground ,petunia-white :background ,petunia-diff-context :extend t))))

   ;; smerge
   `(smerge-lower ((,class (:extend t :inherit diff-added))))
   `(smerge-upper ((,class (:extend t :inherit diff-removed))))
   `(smerge-markers ((,class (:extend t :inherit diff-context))))
   `(smerge-refined-added ((,class (:extend t :inherit diff-refine-added))))
   `(smerge-refined-removed ((,class (:extend t :inherit diff-refine-removed))))
   `(smerge-base ((,class (:foreground ,petunia-white :background ,petunia-smerge-base :extend t))))

   ;; completions
   `(completions-highlight ((,class (:weight medium :background ,petunia-hl-2 :inherit highlight))))
   `(completions-common-part ((,class (:foreground ,petunia-warning :weight bold))))
   `(completions-first-difference ((,class (:foreground ,petunia-error :weight bold))))

   ;; org-faces
   `(org-todo ((,class (:foreground ,petunia-error :weight bold))))
   `(org-done ((,class (:foreground ,petunia-success :weight bold))))
   `(org-hide ((,class (:foreground ,petunia-bg-1))))
   `(org-table ((,class (:foreground ,petunia-green-forest))))
   `(org-table-header ((,class (:inverse-video t :inherit org-table))))
   `(org-date ((,class (:foreground ,petunia-light-orange))))
   `(org-date-selected ((,class (:foreground unspecified :inverse-video t :inherit org-date))))
   `(org-headline-todo ((,class (:foreground ,petunia-tetradic-b-0))))
   `(org-headline-done ((,class (:foreground ,petunia-tetradic-b-1))))
   `(org-document-title ((,class (:inherit font-lock-keyword-face))))
   `(org-document-info-keyword ((,class (:inherit shadow))))
   `(org-meta-line ((,class (:inherit font-lock-comment-face))))
   `(org-ellipsis ((,class (:foreground unspecified :underline nil))))

   ;; window-divider
   `(window-divider ((,class (:foreground ,petunia-tab-3))))
   `(window-divider-first-pixel ((,class (:inherit window-divider))))
   `(window-divider-last-pixel ((,class (:inherit window-divider))))

   ;; isearch (use "M-x isearch-forward-regexp foo-\([0-9]+\)\([a-z]+\)\([0-9]+\)" to check the group faces)
   `(isearch ((,class (:foreground ,petunia-white :background ,petunia-tetradic-b-2))))
   `(isearch-fail ((,class (:foreground ,petunia-white :background ,petunia-error))))
   `(lazy-highlight ((,class (:foreground ,petunia-white :background ,petunia-tetradic-b-3))))
   `(isearch-group-1 ((,class (:foreground ,petunia-white :background ,petunia-tetradic-b-0))))
   `(isearch-group-2 ((,class (:foreground ,petunia-white :background ,petunia-tetradic-b-1))))

   ;; replace (use "M-x occur" to check the match face)
   `(query-replace ((,class (:inherit isearch))))
   `(match ((,class (:inherit lazy-highlight))))

   ;; re-builder
   `(reb-match-0 ((,class (:background ,petunia-tetradic-b-0 :foreground ,petunia-white))))
   `(reb-match-1 ((,class (:background ,petunia-tetradic-b-1 :foreground ,petunia-white))))
   `(reb-match-2 ((,class (:background ,petunia-tetradic-b-2 :foreground ,petunia-white))))
   `(reb-match-3 ((,class (:background ,petunia-tetradic-b-3 :foreground ,petunia-white))))

   ;; custom
   ;; (progn (setopt custom-raised-buttons nil) (setq mouse-highlight t))
   `(custom-button ((,class (:foreground ,petunia-white :background ,petunia-mode-line :box (:line-width 2 :style released-button)))))
   `(custom-button-pressed ((,class (:foreground ,petunia-white :background ,petunia-mode-line :box (:line-width 2 :style pressed-button)))))
   `(custom-button-mouse ((,class (:foreground ,petunia-white :background ,petunia-tab-3 :box (:line-width 2 :style released-button)))))
   `(custom-button-unraised ((,class (:foreground ,petunia-mode-line :inherit underline))))
   `(custom-button-pressed-unraised ((,class (:foreground ,petunia-bell :inherit custom-button-unraised))))
   `(custom-comment ((,class (:background ,petunia-tab-3))))
   `(custom-variable-tag ((,class (:weight bold :foreground ,petunia-tab-2))))
   `(custom-group-tag ((,class (:height 1.2 :inherit (custom-variable-tag variable-pitch)))))
   `(custom-state ((,class (:foreground ,petunia-fl-keyword))))

   ;; widget
   `(widget-field ((,class (:background ,petunia-tab-3 :box (:line-width (1 . -1) :color "gray46") :extend t))))
   `(widget-single-line-field ((,class (:background ,petunia-tab-3))))

   ;; package
   `(package-status-dependency ((,class (:inherit (font-lock-string-face)))))
   `(package-mark-install-line ((,class (:foreground ,petunia-success :background ,petunia-hl-2 :extend t))))
   `(package-mark-delete-line ((,class (:foreground ,petunia-error :background ,petunia-hl-2 :extend t))))

   ;; icomplete
   `(icomplete-first-match ((,class (:foreground ,petunia-mode-line :inherit bold))))
   `(icomplete-selected-match ((,class (:weight medium :background ,petunia-hl-2 :extend t :inherit highlight))))

   ;; bookmark
   `(bookmark-face ((,class (:foreground ,petunia-mode-line :distant-foreground unspecified))))
   `(bookmark-menu-bookmark ((,class (:weight bold :inherit bookmark-face))))

   ;; flymake
   `(flymake-note ((,class (:underline (:style wave :color ,petunia-success)))))
   `(flymake-warning ((,class (:underline (:style wave :color ,petunia-warning)))))
   `(flymake-error ((,class (:underline (:style wave :color ,petunia-error)))))

   ;; eww
   `(eww-valid-certificate ((,class (:weight bold :foreground ,petunia-success))))
   `(eww-invalid-certificate ((,class (:weight bold :foreground ,petunia-error))))
   ;; Example of eww-form-text: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-text ((,class (:foreground ,petunia-fg-1 :background ,petunia-tab-3 :box (:line-width 1)))))
   ;; Example of eww-form-file: https://html.com/input-type-file/
   `(eww-form-file ((,class (:foreground ,petunia-fg-1 :background ,petunia-tab-2 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-select: http://savannah.gnu.org/projects/emacs/
   ;; Example of eww-form-select: https://git.kernel.org/pub/scm/editors/uemacs/uemacs.git/
   `(eww-form-select ((,class (:foreground ,petunia-fg-1 :background ,petunia-tab-1 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-submit: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-submit ((,class (:foreground ,petunia-fg-1 :background ,petunia-tab-2 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-checkbox: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-checkbox ((,class (:foreground ,petunia-fg-1 :background ,petunia-tab-1 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-textarea: https://en.wikipedia.org/w/index.php?title=Main_Page&action=edit
   `(eww-form-textarea ((,class (:foreground ,petunia-fg-1 :background ,petunia-tab-3 :box (:line-width 1 :color ,petunia-tab-1)))))


   ;; third-party packages

   ;; guava-themes
   `(guava-themes-visible-bell ((,class (:foreground ,petunia-white :background ,petunia-bell))))

   ;; diff-hl
   `(diff-hl-change ((,class (:foreground ,petunia-shadow :background ,petunia-change))))
   `(diff-hl-insert ((,class (:foreground ,petunia-shadow :background ,petunia-success))))
   `(diff-hl-delete ((,class (:foreground ,petunia-shadow :background ,petunia-error))))

   ;; elfeed
   `(elfeed-search-tag-face ((,class (:foreground ,petunia-pink))))
   `(elfeed-search-date-face ((,class (:foreground ,petunia-blue))))
   `(elfeed-search-feed-face ((,class (:foreground ,petunia-orange))))
   `(elfeed-search-title-face ((,class (:foreground ,petunia-cream))))
   `(elfeed-search-unread-title-face ((,class (:weight bold :foreground ,petunia-green-forest))))
   `(elfeed-search-filter-face ((,class (:weight bold :foreground ,petunia-tetradic-a-1))))
   `(elfeed-search-last-update-face ((,class (:weight bold :foreground ,petunia-tetradic-a-1))))
   `(elfeed-search-unread-count-face ((,class (:weight bold :foreground ,petunia-tetradic-a-1))))

   `(elfeed-show-header-face ((,class (:inherit elfeed-search-date-face))))
   `(elfeed-show-author-face ((,class (:inherit elfeed-search-unread-title-face))))
   `(elfeed-show-title-face ((,class (:inherit elfeed-search-unread-title-face))))
   `(elfeed-show-date-face ((,class (:inherit elfeed-search-feed-face))))
   `(elfeed-show-feed-face ((,class (:inherit elfeed-search-feed-face))))
   `(elfeed-show-tags-face ((,class (:inherit elfeed-search-tag-face))))

   `(elfeed-log-info-level-face ((,class (:foreground ,petunia-success))))
   `(elfeed-log-debug-level-face ((,class (:foreground ,petunia-change))))
   `(elfeed-log-warn-level-face ((,class (:foreground ,petunia-warning))))
   `(elfeed-log-error-level-face ((,class (:foreground ,petunia-error))))

   ;; doom-modeline
   ;; doom-modeline-buffer-file-name-style
   `(doom-modeline-project-name ((,class (:foreground ,petunia-tetradic-a-3 :inherit (doom-modeline bold italic)))))
   `(doom-modeline-project-dir ((,class (:foreground ,petunia-tetradic-a-3 :inherit (doom-modeline bold)))))
   `(doom-modeline-project-root-dir ((,class (:foreground ,petunia-tetradic-a-2 :inherit (doom-modeline bold)))))
   `(doom-modeline-project-parent-dir ((,class (:foreground ,petunia-tetradic-a-2 :inherit (doom-modeline bold)))))
   `(doom-modeline-buffer-minor-mode ((,class (:foreground ,petunia-tetradic-a-1 :inherit (doom-modeline)))))
   `(doom-modeline-buffer-modified ((,class (:foreground ,petunia-tetradic-a-0 :inherit (doom-modeline warning bold)))))
   `(doom-modeline-overwrite ((,class (:foreground ,petunia-tetradic-a-2 :inherit (doom-modeline-urgent)))))

   ;; vertico
   `(vertico-current ((,class (:weight medium :background ,petunia-hl-2 :extend t :inherit highlight))))

   ;; corfu
   `(corfu-default ((,class (:foreground ,petunia-fg-1 :background ,petunia-bg-1))))
   `(corfu-current ((,class (:weight medium :background ,petunia-hl-2 :extend t :inherit highlight))))
   `(corfu-bar ((,class (:background ,petunia-shadow))))
   `(corfu-border ((,class (:background ,petunia-shadow))))

   ;; orderless
   `(orderless-match-face-0 ((,class (:foreground ,petunia-tetradic-b-0 :weight bold))))
   `(orderless-match-face-1 ((,class (:foreground ,petunia-tetradic-b-1 :weight bold))))
   `(orderless-match-face-2 ((,class (:foreground ,petunia-tetradic-b-2 :weight bold))))
   `(orderless-match-face-3 ((,class (:foreground ,petunia-tetradic-b-3 :weight bold))))

   ;; prescient (vertico-prescient-enable-filtering, corfu-prescient-enable-filtering)
   `(prescient-primary-highlight ((,class (:foreground ,petunia-complementary-a-0 :weight bold))))
   `(prescient-secondary-highlight ((,class (:foreground ,petunia-complementary-a-1 :underline t :weight bold))))

   ;; envrc
   `(envrc-mode-line-error-face ((,class (:inherit error))))
   `(envrc-mode-line-denied-face ((,class (:inherit warning))))
   `(envrc-mode-line-on-face ((,class (:inherit success))))
   `(envrc-mode-line-none-face ((,class (:inherit warning))))
   `(envrc-mode-line-running-face ((,class (:inherit warning))))

   ;; devdocs
   `(devdocs-code-block ((,class (:weight bold :background ,petunia-hl-1 :extend t))))

   ;; pdf-tools
   `(pdf-view-region ((,class (:foreground ,petunia-white :background ,petunia-tetradic-b-3 :inherit region))))

   ;; idle-highlight
   `(idle-highlight ((,class (:foreground ,petunia-white :background ,petunia-hl-2 :inherit region))))

   ;; keycast
   `(keycast-command ((,class (:weight bold))))
   `(keycast-key ((,class (:foreground ,petunia-white :background ,petunia-tab-3 :box (:line-width -3 :style released-button) :inherit fixed-pitch))))

   ;; nerd-icons
   ;; nerd-icons-completion
   `(nerd-icons-completion-dir-face ((,class (:foreground unspecified :inherit font-lock-function-name-face))))))

(provide-theme 'guava-themes-petunia)

;; Local Variables:
;; no-byte-compile: t
;; End:

;;; guava-themes-petunia-theme.el ends here
