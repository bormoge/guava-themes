;;; guava-themes-dracaena-theme.el --- A theme inspired by the dragon tree colors -*- lexical-binding: t; -*-

;; Copyright (C) 2025-2026

;; Author: Geralld Borbón <geralldborbon@gmail.com>
;; Created: Jan 06, 2026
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
;; A theme inspired by the dragon tree colors.
;;
;;; Code:

(require 'guava-themes)

(deftheme guava-themes-dracaena
  "A theme inspired by the dragon tree colors."
  :background-mode 'dark
  :family 'guava-themes
  :kind 'color-scheme)

(let* (
       (class '((class color) (min-colors 257)))

       ;; Effective colors
       (dracaena-black                     "#000000")
       (dracaena-white                     "#FFFFFF")

       (dracaena-gray                      "#5c625f")

       (dracaena-light-green               "#78be78")
       (dracaena-green                     "#288c23")

       (dracaena-snakeplant-yellow         "#dcd78c")

       (dracaena-light-orange              "#ffb38f")
       (dracaena-orange                    "#e6825f")
       (dracaena-orange-red                "#f06e6e")
       (dracaena-red                       "#b43c50")
       (dracaena-pink                      "#cd6eaf")

       (dracaena-light-brown               "#a89d92")

       (dracaena-light-blue                "#6496f0")
       (dracaena-blue                      "#2d50d5")
       (dracaena-steel-blue                "#4678d2")
       (dracaena-cyan                      "#00d7d7")
       (dracaena-dark-cyan                 "#008787")

       ;; Harmonic colors
       (dracaena-complementary-a-0         "#46E6A6")
       (dracaena-complementary-a-1         "#E64686")

       (dracaena-tetradic-a-0              "#96DCC8")
       (dracaena-tetradic-a-1              "#DC96AA")
       (dracaena-tetradic-a-2              "#A596DC")
       (dracaena-tetradic-a-3              "#CDDC96")

       (dracaena-tetradic-b-0              "#BA5ACD")
       (dracaena-tetradic-b-1              "#6DCD5A")
       (dracaena-tetradic-b-2              "#CD805A")
       (dracaena-tetradic-b-3              "#5AA7CD")

       ;; Symbolic colors
       (dracaena-mode-line                 dracaena-red)
       (dracaena-mode-line-inactive        dracaena-gray)
       (dracaena-mode-line-modified        dracaena-tetradic-a-0)

       (dracaena-fg-1                      "#becee6")
       (dracaena-fg-2                      "#8292aa")
       (dracaena-bg-1                      "#343a37")
       (dracaena-hl-1                      (guava-themes--add-offsets-to-hex dracaena-bg-1 -15 -15 -15))
       (dracaena-hl-2                      (guava-themes--color-interpolation dracaena-bg-1 dracaena-mode-line 0.3))
       (dracaena-shadow                    "#b3b3b3")
       (dracaena-tooltip                   "#ffffe0")
       (dracaena-region-1                  "#883634")
       (dracaena-region-2                  "#005f55")
       (dracaena-paren                     dracaena-mode-line)
       (dracaena-bell                      "#3CB464")

       (dracaena-tab-1                     dracaena-mode-line)
       (dracaena-tab-2                     dracaena-mode-line-inactive)
       (dracaena-tab-3                     "#484e4b")

       (dracaena-error                     "#FF0000")
       (dracaena-warning                   "#f6be14")
       (dracaena-success                   "#29d925")
       (dracaena-change                    "#2d50d5")

       (dracaena-diff-added                "#5aa05a")
       (dracaena-diff-removed              "#a05a5a")
       (dracaena-diff-refine-added         "#007800")
       (dracaena-diff-refine-removed       "#780000")
       (dracaena-diff-header               "#5a5a5a")
       (dracaena-diff-file-header          "#3c3c3c")
       (dracaena-diff-context              "#828282")
       (dracaena-smerge-base               "#5A5AA0")

       (dracaena-fl-comment                dracaena-green)
       (dracaena-fl-string                 dracaena-snakeplant-yellow)
       (dracaena-fl-keyword                dracaena-light-green)
       (dracaena-fl-builtin                dracaena-red)
       (dracaena-fl-type                   dracaena-pink)
       (dracaena-fl-function-name          dracaena-light-orange)
       (dracaena-fl-variable-name          dracaena-orange-red)
       (dracaena-fl-constant               dracaena-light-blue)
       (dracaena-fl-warning                dracaena-warning)
       (dracaena-fl-punctuation            dracaena-fg-2)
       (dracaena-fl-negation-char          dracaena-orange))

  (custom-theme-set-faces
   'guava-themes-dracaena

   ;; built-in faces

   ;; default
   `(default ((,class (:foreground ,dracaena-fg-1 :background ,dracaena-bg-1))))

   ;; error, warning, success
   `(error ((,class (:foreground ,dracaena-error :weight bold))))
   `(warning ((,class (:foreground ,dracaena-warning :weight bold))))
   `(success ((,class (:foreground ,dracaena-success :weight bold))))

   ;; highlight
   `(highlight ((,class (:background ,dracaena-hl-1))))

   ;; shadow
   `(shadow ((,class (:foreground ,dracaena-shadow))))

   ;; tooltip
   `(tooltip ((,class (:weight bold :foreground ,dracaena-black :background ,dracaena-tooltip :inherit variable-pitch))))

   ;; region
   `(region ((,class (:background ,dracaena-region-1 :extend t))))
   `(secondary-selection ((,class (:background ,dracaena-region-2 :extend t))))

   ;; font-lock
   `(font-lock-comment-face ((,class (:foreground ,dracaena-fl-comment :weight medium))))
   `(font-lock-string-face ((,class (:foreground ,dracaena-fl-string :weight medium))))
   `(font-lock-keyword-face ((,class (:foreground ,dracaena-fl-keyword :weight medium))))
   `(font-lock-builtin-face ((,class (:foreground ,dracaena-fl-builtin :weight medium))))
   `(font-lock-type-face ((,class (:foreground ,dracaena-fl-type :weight medium))))
   `(font-lock-function-name-face ((,class (:foreground ,dracaena-fl-function-name :weight medium))))
   `(font-lock-variable-name-face ((,class (:foreground ,dracaena-fl-variable-name :weight medium))))
   `(font-lock-constant-face ((,class (:foreground ,dracaena-fl-constant :weight medium))))
   `(font-lock-warning-face ((,class (:inherit warning))))
   `(font-lock-punctuation-face ((,class (:foreground ,dracaena-fl-punctuation :weight medium))))
   `(font-lock-negation-char-face ((,class (:foreground ,dracaena-fl-negation-char :weight medium))))

   ;; cursor
   `(cursor ((,class (:foreground ,dracaena-white :background ,dracaena-mode-line))))

   ;; fringe
   `(fringe ((,class (:foreground ,dracaena-fl-builtin :background ,dracaena-bg-1))))

   ;; line-number
   `(line-number ((,class (:foreground ,dracaena-fg-1 :inherit default))))
   `(line-number-current-line ((,class (:foreground ,dracaena-mode-line :weight bold :inherit (highlight line-number)))))
   `(line-number-minor-tick ((,class (:foreground ,dracaena-white :background ,dracaena-tab-2 :inherit line-number))))
   `(line-number-major-tick ((,class (:foreground ,dracaena-white :background ,dracaena-tab-3 :inherit line-number))))

   ;; mode-line
   `(mode-line ((,class (:foreground ,dracaena-white :background ,dracaena-mode-line
                                              :box ,(if guava-themes-boxed-mode-line
                                                        '(:line-width -1 :style released-button)
                                                      'unspecified)))))
   `(mode-line-inactive ((,class (:background ,dracaena-mode-line-inactive :inherit mode-line))))
   `(mode-line-emphasis ((,class (:weight bold))))
   `(mode-line-highlight ((,class (:foreground unspecified :background unspecified :box (:line-width 2 :color "grey40" :style released-button)))))

   ;; minibuffer
   `(minibuffer-prompt ((,class (:weight bold :foreground ,dracaena-mode-line))))

   ;; borders
   `(vertical-border ((,class (:foreground ,dracaena-mode-line))))

   ;; header-line
   `(header-line ((,class (:background ,dracaena-tab-1 :inherit mode-line))))
   `(which-func ((,class (:weight bold :foreground ,dracaena-mode-line-modified))))

   ;; tab-bar
   `(tab-bar ((,class (:foreground ,dracaena-white :background ,dracaena-tab-2 :weight bold :inherit mode-line))))
   `(tab-bar-tab ((,class (:foreground ,dracaena-white :background ,dracaena-tab-1 :inherit tab-bar))))
   `(tab-bar-tab-inactive ((,class (:foreground ,dracaena-white :background ,dracaena-tab-2 :inherit tab-bar-tab))))

   ;; tab-line
   `(tab-line ((,class (:foreground ,dracaena-white :background ,dracaena-tab-2 :weight bold :inherit mode-line))))
   `(tab-line-tab ((,class (:foreground ,dracaena-white :background ,dracaena-tab-2 :inherit tab-line))))
   `(tab-line-tab-current ((,class (:foreground ,dracaena-white :background ,dracaena-tab-1 :inherit tab-line-tab))))
   `(tab-line-tab-inactive ((,class (:foreground ,dracaena-white :background ,dracaena-tab-2 :inherit tab-line-tab))))
   `(tab-line-tab-inactive-alternate ((,class (:foreground ,dracaena-white :background ,dracaena-tab-3 :inherit tab-line-tab))))
   `(tab-line-tab-modified ((,class (:foreground ,dracaena-mode-line-modified :weight bold))))
   `(tab-line-tab-special ((,class (:slant italic :weight bold))))
   `(tab-line-highlight ((,class (:foreground unspecified :background unspecified :box (:line-width 2 :style released-button)))))

   ;; parentheses
   `(show-paren-match ((,class (:foreground ,dracaena-bg-1 :background ,dracaena-paren))))
   `(show-paren-mismatch ((,class (:background ,dracaena-error :inherit show-paren-match))))

   ;; trailing whitespaces
   `(trailing-whitespace ((,class (:background ,dracaena-error))))

   ;; links
   `(link ((,class (:foreground ,dracaena-cyan :underline t :weight bold))))
   `(link-visited ((,class (:foreground ,dracaena-dark-cyan :underline t :weight bold))))

   ;; outline
   `(outline-1 ((,class (:foreground ,dracaena-light-orange :weight medium))))
   `(outline-2 ((,class (:foreground ,dracaena-light-green :weight medium))))
   `(outline-3 ((,class (:foreground ,dracaena-pink :weight medium))))
   `(outline-4 ((,class (:foreground ,dracaena-light-blue :weight medium))))
   `(outline-5 ((,class (:inherit outline-1))))
   `(outline-6 ((,class (:inherit outline-2))))
   `(outline-7 ((,class (:inherit outline-3))))
   `(outline-8 ((,class (:inherit outline-4))))

   ;; homoglyph, escape-glyph, nobreak-space (C-x 8 RET "FORM FEED") (C-x 8 RET "NO-BREAK SPACE")
   `(homoglyph ((,class (:foreground ,dracaena-cyan))))
   `(escape-glyph ((,class (:inherit homoglyph))))
   `(nobreak-space ((,class (:box (:line-width (2 . 2)) :inherit homoglyph))))
   `(nobreak-hyphen ((,class (:inherit homoglyph))))

   ;; pulse-highlight-start-face
   ;; M-: (pulse-momentary-highlight-region (point-min) (point-max))
   `(pulse-highlight-start-face ((,class (:background ,dracaena-cyan))))

   ;; help-key-binding
   `(help-key-binding ((,class (:foreground ,dracaena-cyan :background "grey19" :box (:line-width (-1 . -1) :color "grey35") :inherit fixed-pitch))))

   ;; diff
   `(diff-added ((,class (:foreground ,dracaena-white :background ,dracaena-diff-added :extend t :inherit diff-changed))))
   `(diff-removed ((,class (:foreground ,dracaena-white :background ,dracaena-diff-removed :extend t :inherit diff-changed))))
   `(diff-refine-added ((,class (:foreground ,dracaena-white :background ,dracaena-diff-refine-added :inherit diff-refine-changed))))
   `(diff-refine-removed ((,class (:foreground ,dracaena-white :background ,dracaena-diff-refine-removed :inherit diff-refine-changed))))
   `(diff-header ((,class (:foreground ,dracaena-white :background ,dracaena-diff-header :extend t))))
   `(diff-file-header ((,class (:weight bold :foreground ,dracaena-white :background ,dracaena-diff-file-header :extend t))))
   `(diff-context ((,class (:foreground ,dracaena-white :background ,dracaena-diff-context :extend t))))

   ;; smerge
   `(smerge-lower ((,class (:extend t :inherit diff-added))))
   `(smerge-upper ((,class (:extend t :inherit diff-removed))))
   `(smerge-markers ((,class (:extend t :inherit diff-context))))
   `(smerge-refined-added ((,class (:extend t :inherit diff-refine-added))))
   `(smerge-refined-removed ((,class (:extend t :inherit diff-refine-removed))))
   `(smerge-base ((,class (:foreground ,dracaena-white :background ,dracaena-smerge-base :extend t))))

   ;; completions
   `(completions-highlight ((,class (:weight medium :background ,dracaena-hl-2 :inherit highlight))))
   `(completions-common-part ((,class (:foreground ,dracaena-warning :weight bold))))
   `(completions-first-difference ((,class (:foreground ,dracaena-error :weight bold))))

   ;; org-faces
   `(org-todo ((,class (:foreground ,dracaena-error :weight bold))))
   `(org-done ((,class (:foreground ,dracaena-success :weight bold))))
   `(org-hide ((,class (:foreground ,dracaena-bg-1))))
   `(org-table ((,class (:foreground ,dracaena-light-orange))))
   `(org-table-header ((,class (:inverse-video t :inherit org-table))))
   `(org-date ((,class (:foreground ,dracaena-orange))))
   `(org-date-selected ((,class (:foreground unspecified :inverse-video t :inherit org-date))))
   `(org-headline-todo ((,class (:foreground ,dracaena-tetradic-b-2))))
   `(org-headline-done ((,class (:foreground ,dracaena-tetradic-b-1))))
   `(org-document-title ((,class (:inherit font-lock-keyword-face))))
   `(org-document-info-keyword ((,class (:inherit shadow))))
   `(org-meta-line ((,class (:inherit font-lock-comment-face))))
   `(org-ellipsis ((,class (:foreground unspecified :underline nil))))

   ;; window-divider
   `(window-divider ((,class (:foreground ,dracaena-tab-3))))
   `(window-divider-first-pixel ((,class (:inherit window-divider))))
   `(window-divider-last-pixel ((,class (:inherit window-divider))))

   ;; isearch (use "M-x isearch-forward-regexp foo-\([0-9]+\)\([a-z]+\)\([0-9]+\)" to check the group faces)
   `(isearch ((,class (:foreground ,dracaena-white :background ,dracaena-tetradic-b-2))))
   `(isearch-fail ((,class (:foreground ,dracaena-white :background ,dracaena-error))))
   `(lazy-highlight ((,class (:foreground ,dracaena-white :background ,dracaena-tetradic-b-3))))
   `(isearch-group-1 ((,class (:foreground ,dracaena-white :background ,dracaena-tetradic-b-0))))
   `(isearch-group-2 ((,class (:foreground ,dracaena-white :background ,dracaena-tetradic-b-1))))

   ;; replace (use "M-x occur" to check the match face)
   `(query-replace ((,class (:inherit isearch))))
   `(match ((,class (:inherit lazy-highlight))))

   ;; re-builder
   `(reb-match-0 ((,class (:background ,dracaena-tetradic-b-0 :foreground ,dracaena-white))))
   `(reb-match-1 ((,class (:background ,dracaena-tetradic-b-1 :foreground ,dracaena-white))))
   `(reb-match-2 ((,class (:background ,dracaena-tetradic-b-2 :foreground ,dracaena-white))))
   `(reb-match-3 ((,class (:background ,dracaena-tetradic-b-3 :foreground ,dracaena-white))))

   ;; custom
   ;; (progn (setopt custom-raised-buttons nil) (setq mouse-highlight t))
   `(custom-button ((,class (:foreground ,dracaena-white :background ,dracaena-mode-line :box (:line-width 2 :style released-button)))))
   `(custom-button-pressed ((,class (:foreground ,dracaena-white :background ,dracaena-mode-line :box (:line-width 2 :style pressed-button)))))
   `(custom-button-mouse ((,class (:foreground ,dracaena-white :background ,dracaena-tab-3 :box (:line-width 2 :style released-button)))))
   `(custom-button-unraised ((,class (:foreground ,dracaena-mode-line :inherit underline))))
   `(custom-button-pressed-unraised ((,class (:foreground ,dracaena-bell :inherit custom-button-unraised))))
   `(custom-comment ((,class (:background ,dracaena-tab-3))))
   `(custom-variable-tag ((,class (:weight bold :foreground ,dracaena-tab-2))))
   `(custom-group-tag ((,class (:height 1.2 :inherit (custom-variable-tag variable-pitch)))))
   `(custom-state ((,class (:foreground ,dracaena-fl-keyword))))

   ;; widget
   `(widget-field ((,class (:background ,dracaena-tab-3 :box (:line-width (1 . -1) :color "gray46") :extend t))))
   `(widget-single-line-field ((,class (:background ,dracaena-tab-3))))

   ;; package
   `(package-status-dependency ((,class (:inherit (font-lock-string-face)))))
   `(package-mark-install-line ((,class (:foreground ,dracaena-success :background ,dracaena-hl-2 :extend t))))
   `(package-mark-delete-line ((,class (:foreground ,dracaena-error :background ,dracaena-hl-2 :extend t))))

   ;; icomplete
   `(icomplete-first-match ((,class (:foreground ,dracaena-mode-line :inherit bold))))
   `(icomplete-selected-match ((,class (:weight medium :background ,dracaena-hl-2 :extend t :inherit highlight))))

   ;; bookmark
   `(bookmark-face ((,class (:foreground ,dracaena-mode-line :distant-foreground unspecified))))
   `(bookmark-menu-bookmark ((,class (:weight bold :inherit bookmark-face))))

   ;; flymake
   `(flymake-note ((,class (:underline (:style wave :color ,dracaena-success)))))
   `(flymake-warning ((,class (:underline (:style wave :color ,dracaena-warning)))))
   `(flymake-error ((,class (:underline (:style wave :color ,dracaena-error)))))

   ;; eww
   `(eww-valid-certificate ((,class (:weight bold :foreground ,dracaena-success))))
   `(eww-invalid-certificate ((,class (:weight bold :foreground ,dracaena-error))))
   ;; Example of eww-form-text: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-text ((,class (:foreground ,dracaena-fg-1 :background ,dracaena-tab-3 :box (:line-width 1)))))
   ;; Example of eww-form-file: https://html.com/input-type-file/
   `(eww-form-file ((,class (:foreground ,dracaena-fg-1 :background ,dracaena-tab-2 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-select: http://savannah.gnu.org/projects/emacs/
   ;; Example of eww-form-select: https://git.kernel.org/pub/scm/editors/uemacs/uemacs.git/
   `(eww-form-select ((,class (:foreground ,dracaena-fg-1 :background ,dracaena-tab-1 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-submit: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-submit ((,class (:foreground ,dracaena-fg-1 :background ,dracaena-tab-2 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-checkbox: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-checkbox ((,class (:foreground ,dracaena-fg-1 :background ,dracaena-tab-1 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-textarea: https://en.wikipedia.org/w/index.php?title=Main_Page&action=edit
   `(eww-form-textarea ((,class (:foreground ,dracaena-fg-1 :background ,dracaena-tab-3 :box (:line-width 1 :color ,dracaena-tab-1)))))


   ;; third-party packages

   ;; guava-themes
   `(guava-themes-visible-bell ((,class (:foreground ,dracaena-white :background ,dracaena-bell))))

   ;; diff-hl
   `(diff-hl-change ((,class (:foreground ,dracaena-shadow :background ,dracaena-change))))
   `(diff-hl-insert ((,class (:foreground ,dracaena-shadow :background ,dracaena-success))))
   `(diff-hl-delete ((,class (:foreground ,dracaena-shadow :background ,dracaena-error))))

   ;; elfeed
   `(elfeed-search-tag-face ((,class (:foreground ,dracaena-snakeplant-yellow))))
   `(elfeed-search-date-face ((,class (:foreground ,dracaena-light-blue))))
   `(elfeed-search-feed-face ((,class (:foreground ,dracaena-orange-red))))
   `(elfeed-search-title-face ((,class (:foreground ,dracaena-light-brown))))
   `(elfeed-search-unread-title-face ((,class (:weight bold :foreground ,dracaena-light-green))))
   `(elfeed-search-filter-face ((,class (:weight bold :foreground ,dracaena-tetradic-a-1))))
   `(elfeed-search-last-update-face ((,class (:weight bold :foreground ,dracaena-tetradic-a-1))))
   `(elfeed-search-unread-count-face ((,class (:weight bold :foreground ,dracaena-tetradic-a-1))))

   `(elfeed-show-header-face ((,class (:inherit elfeed-search-date-face))))
   `(elfeed-show-author-face ((,class (:inherit elfeed-search-unread-title-face))))
   `(elfeed-show-title-face ((,class (:inherit elfeed-search-unread-title-face))))
   `(elfeed-show-date-face ((,class (:inherit elfeed-search-feed-face))))
   `(elfeed-show-feed-face ((,class (:inherit elfeed-search-feed-face))))
   `(elfeed-show-tags-face ((,class (:inherit elfeed-search-tag-face))))

   `(elfeed-log-info-level-face ((,class (:foreground ,dracaena-success))))
   `(elfeed-log-debug-level-face ((,class (:foreground ,dracaena-change))))
   `(elfeed-log-warn-level-face ((,class (:foreground ,dracaena-warning))))
   `(elfeed-log-error-level-face ((,class (:foreground ,dracaena-error))))

   ;; doom-modeline
   ;; doom-modeline-buffer-file-name-style
   `(doom-modeline-project-name ((,class (:foreground ,dracaena-tetradic-a-3 :inherit (doom-modeline bold italic)))))
   `(doom-modeline-project-dir ((,class (:foreground ,dracaena-tetradic-a-3 :inherit (doom-modeline bold)))))
   `(doom-modeline-project-root-dir ((,class (:foreground ,dracaena-tetradic-a-2 :inherit (doom-modeline bold)))))
   `(doom-modeline-project-parent-dir ((,class (:foreground ,dracaena-tetradic-a-2 :inherit (doom-modeline bold)))))
   `(doom-modeline-buffer-minor-mode ((,class (:foreground ,dracaena-tetradic-a-1 :inherit (doom-modeline)))))
   `(doom-modeline-buffer-modified ((,class (:foreground ,dracaena-tetradic-a-0 :inherit (doom-modeline warning bold)))))
   `(doom-modeline-overwrite ((,class (:foreground ,dracaena-tetradic-a-2 :inherit (doom-modeline-urgent)))))

   ;; vertico
   `(vertico-current ((,class (:weight medium :background ,dracaena-hl-2 :extend t :inherit highlight))))

   ;; corfu
   `(corfu-default ((,class (:foreground ,dracaena-fg-1 :background ,dracaena-bg-1))))
   `(corfu-current ((,class (:weight medium :background ,dracaena-hl-2 :extend t :inherit highlight))))
   `(corfu-bar ((,class (:background ,dracaena-shadow))))
   `(corfu-border ((,class (:background ,dracaena-shadow))))

   ;; orderless
   `(orderless-match-face-0 ((,class (:foreground ,dracaena-tetradic-b-0 :weight bold))))
   `(orderless-match-face-1 ((,class (:foreground ,dracaena-tetradic-b-1 :weight bold))))
   `(orderless-match-face-2 ((,class (:foreground ,dracaena-tetradic-b-2 :weight bold))))
   `(orderless-match-face-3 ((,class (:foreground ,dracaena-tetradic-b-3 :weight bold))))

   ;; prescient (vertico-prescient-enable-filtering, corfu-prescient-enable-filtering)
   `(prescient-primary-highlight ((,class (:foreground ,dracaena-complementary-a-0 :weight bold))))
   `(prescient-secondary-highlight ((,class (:foreground ,dracaena-complementary-a-1 :underline t :weight bold))))

   ;; envrc
   `(envrc-mode-line-error-face ((,class (:inherit error))))
   `(envrc-mode-line-denied-face ((,class (:inherit warning))))
   `(envrc-mode-line-on-face ((,class (:inherit success))))
   `(envrc-mode-line-none-face ((,class (:inherit warning))))
   `(envrc-mode-line-running-face ((,class (:inherit warning))))

   ;; devdocs
   `(devdocs-code-block ((,class (:weight bold :background ,dracaena-hl-1 :extend t))))

   ;; pdf-tools
   `(pdf-view-region ((,class (:foreground ,dracaena-white :background ,dracaena-tetradic-b-3 :inherit region))))

   ;; idle-highlight
   `(idle-highlight ((,class (:foreground ,dracaena-white :background ,dracaena-hl-2 :inherit region))))

   ;; keycast
   `(keycast-command ((,class (:weight bold))))
   `(keycast-key ((,class (:foreground ,dracaena-white :background ,dracaena-tab-3 :box (:line-width -3 :style released-button) :inherit fixed-pitch))))

   ;; nerd-icons
   ;; nerd-icons-completion
   `(nerd-icons-completion-dir-face ((,class (:foreground unspecified :inherit font-lock-function-name-face))))))

(provide-theme 'guava-themes-dracaena)

;; Local Variables:
;; no-byte-compile: t
;; End:

;;; guava-themes-dracaena-theme.el ends here
