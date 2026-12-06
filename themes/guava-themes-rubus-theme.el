;;; guava-themes-rubus-theme.el --- A theme inspired by raspberry colors -*- lexical-binding: t; -*-

;; Copyright (C) 2025-2026

;; Author: Geralld Borbón <geralldborbon@gmail.com>
;; Created: Mar 27, 2026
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
;; A theme inspired by raspberry, blackberry, and dewberry colors.
;;
;;; Code:

(require 'guava-themes)

(deftheme guava-themes-rubus
  "A theme inspired by raspberry, blackberry, and dewberry colors."
  :background-mode 'dark
  :family 'guava-themes
  :kind 'color-scheme)

(let* (
       (class '((class color) (min-colors 257)))

       ;; Effective colors
       (rubus-black                     "#000000")
       (rubus-white                     "#FFFFFF")

       (rubus-raspberry                 "#aa3232")
       (rubus-alt-raspberry             "#cd7378")
       (rubus-red-pink                  "#c8466e")
       (rubus-orange                    "#ffa07a")

       (rubus-yellow                    "#e9d4a5")

       (rubus-light-green               "#4ecd75")
       (rubus-green                     "#1e8264")
       (rubus-green-forest              "#00824b")
       (rubus-green-blue                "#5b9696")

       (rubus-light-blue                "#5096f1")
       (rubus-blue                      "#1455f1")
       (rubus-blue-subdued              "#1c81a1")
       (rubus-cyan                      "#00c3c3")
       (rubus-dark-cyan                 "#007373")

       (rubus-light-purple              "#beaadc")
       (rubus-purple                    "#8c78dc")
       (rubus-purple-pink               "#aa649b")

       ;; Harmonic colors
       (rubus-complementary-a-0         "#46C8A5")
       (rubus-complementary-a-1         "#C84669")

       (rubus-tetradic-a-0              "#A0DCC8")
       (rubus-tetradic-a-1              "#DCA0B4")
       (rubus-tetradic-a-2              "#AAA0DC")
       (rubus-tetradic-a-3              "#D2DCA0")

       (rubus-tetradic-b-0              "#B046CD")
       (rubus-tetradic-b-1              "#63CD46")
       (rubus-tetradic-b-2              "#CD6C46")
       (rubus-tetradic-b-3              "#46A7CD")

       ;; Symbolic colors
       (rubus-mode-line                 rubus-raspberry)
       (rubus-mode-line-inactive        rubus-alt-raspberry)
       (rubus-mode-line-modified        rubus-tetradic-a-0)

       (rubus-fg-1                      "#FFFFFF")
       (rubus-fg-2                      "#c3c3c3")
       (rubus-bg-1                      "#0e1216")
       (rubus-hl-1                      (guava-themes--add-offsets-to-hex rubus-bg-1 15 15 15))
       (rubus-hl-2                      (guava-themes--color-interpolation rubus-bg-1 rubus-mode-line 0.25))
       (rubus-shadow                    "#b3b3b3")
       (rubus-tooltip                   "#ffffe0")
       (rubus-region-1                  "#663a43")
       (rubus-region-2                  "#6e504b")
       (rubus-paren                     rubus-mode-line)
       (rubus-bell                      "#326EAA")

       (rubus-tab-1                     rubus-mode-line)
       (rubus-tab-2                     rubus-mode-line-inactive)
       (rubus-tab-3                     "#aa5550")

       (rubus-error                     "#ff1e00")
       (rubus-warning                   "#f6d909")
       (rubus-success                   "#1ebe1e")
       (rubus-change                    "#1455f1")

       (rubus-diff-added                "#5aa05a")
       (rubus-diff-removed              "#a05a5a")
       (rubus-diff-refine-added         "#007800")
       (rubus-diff-refine-removed       "#780000")
       (rubus-diff-header               "#5a5a5a")
       (rubus-diff-file-header          "#3c3c3c")
       (rubus-diff-context              "#828282")
       (rubus-smerge-base               "#5A5AA0")

       (rubus-fl-comment                rubus-green-forest)
       (rubus-fl-string                 rubus-orange)
       (rubus-fl-keyword                rubus-red-pink)
       (rubus-fl-builtin                rubus-raspberry)
       (rubus-fl-type                   rubus-blue-subdued)
       (rubus-fl-function-name          rubus-purple-pink)
       (rubus-fl-variable-name          rubus-yellow)
       (rubus-fl-constant               rubus-purple)
       (rubus-fl-warning                rubus-warning)
       (rubus-fl-punctuation            rubus-fg-2)
       (rubus-fl-negation-char          rubus-green-blue))

  (custom-theme-set-faces
   'guava-themes-rubus

   ;; built-in faces

   ;; default
   `(default ((,class (:foreground ,rubus-fg-1 :background ,rubus-bg-1))))

   ;; error, warning, success
   `(error ((,class (:foreground ,rubus-error :weight bold))))
   `(warning ((,class (:foreground ,rubus-warning :weight bold))))
   `(success ((,class (:foreground ,rubus-success :weight bold))))

   ;; highlight
   `(highlight ((,class (:background ,rubus-hl-1))))

   ;; shadow
   `(shadow ((,class (:foreground ,rubus-shadow))))

   ;; tooltip
   `(tooltip ((,class (:weight bold :foreground ,rubus-black :background ,rubus-tooltip :inherit variable-pitch))))

   ;; region
   `(region ((,class (:background ,rubus-region-1 :extend t))))
   `(secondary-selection ((,class (:background ,rubus-region-2 :extend t))))

   ;; font-lock
   `(font-lock-comment-face ((,class (:foreground ,rubus-fl-comment :weight medium))))
   `(font-lock-string-face ((,class (:foreground ,rubus-fl-string :weight medium))))
   `(font-lock-keyword-face ((,class (:foreground ,rubus-fl-keyword :weight medium))))
   `(font-lock-builtin-face ((,class (:foreground ,rubus-fl-builtin :weight medium))))
   `(font-lock-type-face ((,class (:foreground ,rubus-fl-type :weight medium))))
   `(font-lock-function-name-face ((,class (:foreground ,rubus-fl-function-name :weight medium))))
   `(font-lock-variable-name-face ((,class (:foreground ,rubus-fl-variable-name :weight medium))))
   `(font-lock-constant-face ((,class (:foreground ,rubus-fl-constant :weight medium))))
   `(font-lock-warning-face ((,class (:inherit warning))))
   `(font-lock-punctuation-face ((,class (:foreground ,rubus-fl-punctuation :weight medium))))
   `(font-lock-negation-char-face ((,class (:foreground ,rubus-fl-negation-char :weight medium))))

   ;; cursor
   `(cursor ((,class (:foreground ,rubus-white :background ,rubus-mode-line))))

   ;; fringe
   `(fringe ((,class (:foreground ,rubus-fl-builtin :background ,rubus-bg-1))))

   ;; line-number
   `(line-number ((,class (:foreground ,rubus-fg-1 :inherit default))))
   `(line-number-current-line ((,class (:foreground ,rubus-mode-line :weight bold :inherit (highlight line-number)))))
   `(line-number-minor-tick ((,class (:foreground ,rubus-white :background ,rubus-tab-2 :inherit line-number))))
   `(line-number-major-tick ((,class (:foreground ,rubus-white :background ,rubus-tab-3 :inherit line-number))))

   ;; mode-line
   `(mode-line ((,class (:foreground ,rubus-white :background ,rubus-mode-line
                                           :box ,(if guava-themes-boxed-mode-line
                                                     '(:line-width -1 :style released-button)
                                                   'unspecified)))))
   `(mode-line-inactive ((,class (:background ,rubus-mode-line-inactive :inherit mode-line))))
   `(mode-line-emphasis ((,class (:weight bold))))
   `(mode-line-highlight ((,class (:foreground unspecified :background unspecified :box (:line-width 2 :color "grey40" :style released-button)))))

   ;; minibuffer
   `(minibuffer-prompt ((,class (:weight bold :foreground ,rubus-mode-line))))

   ;; borders
   `(vertical-border ((,class (:foreground ,rubus-mode-line))))

   ;; header-line
   `(header-line ((,class (:background ,rubus-tab-1 :inherit mode-line))))
   `(which-func ((,class (:weight bold :foreground ,rubus-mode-line-modified))))

   ;; tab-bar
   `(tab-bar ((,class (:foreground ,rubus-white :background ,rubus-tab-2 :weight bold :inherit mode-line))))
   `(tab-bar-tab ((,class (:foreground ,rubus-white :background ,rubus-tab-1 :inherit tab-bar))))
   `(tab-bar-tab-inactive ((,class (:foreground ,rubus-white :background ,rubus-tab-2 :inherit tab-bar-tab))))

   ;; tab-line
   `(tab-line ((,class (:foreground ,rubus-white :background ,rubus-tab-2 :weight bold :inherit mode-line))))
   `(tab-line-tab ((,class (:foreground ,rubus-white :background ,rubus-tab-2 :inherit tab-line))))
   `(tab-line-tab-current ((,class (:foreground ,rubus-white :background ,rubus-tab-1 :inherit tab-line-tab))))
   `(tab-line-tab-inactive ((,class (:foreground ,rubus-white :background ,rubus-tab-2 :inherit tab-line-tab))))
   `(tab-line-tab-inactive-alternate ((,class (:foreground ,rubus-white :background ,rubus-tab-3 :inherit tab-line-tab))))
   `(tab-line-tab-modified ((,class (:foreground ,rubus-mode-line-modified :weight bold))))
   `(tab-line-tab-special ((,class (:slant italic :weight bold))))
   `(tab-line-highlight ((,class (:foreground unspecified :background unspecified :box (:line-width 2 :style released-button)))))

   ;; parentheses
   `(show-paren-match ((,class (:foreground ,rubus-bg-1 :background ,rubus-paren))))
   `(show-paren-mismatch ((,class (:background ,rubus-error :inherit show-paren-match))))

   ;; trailing whitespaces
   `(trailing-whitespace ((,class (:background ,rubus-error))))

   ;; links
   `(link ((,class (:foreground ,rubus-cyan :underline t :weight bold))))
   `(link-visited ((,class (:foreground ,rubus-dark-cyan :underline t :weight bold))))

   ;; outline
   `(outline-1 ((,class (:foreground ,rubus-raspberry :weight medium))))
   `(outline-2 ((,class (:foreground ,rubus-blue-subdued :weight medium))))
   `(outline-3 ((,class (:foreground ,rubus-green-forest :weight medium))))
   `(outline-4 ((,class (:foreground ,rubus-purple :weight medium))))
   `(outline-5 ((,class (:inherit outline-1))))
   `(outline-6 ((,class (:inherit outline-2))))
   `(outline-7 ((,class (:inherit outline-3))))
   `(outline-8 ((,class (:inherit outline-4))))

   ;; homoglyph, escape-glyph, nobreak-space (C-x 8 RET "FORM FEED") (C-x 8 RET "NO-BREAK SPACE")
   `(homoglyph ((,class (:foreground ,rubus-cyan))))
   `(escape-glyph ((,class (:inherit homoglyph))))
   `(nobreak-space ((,class (:box (:line-width (2 . 2)) :inherit homoglyph))))
   `(nobreak-hyphen ((,class (:inherit homoglyph))))

   ;; pulse-highlight-start-face
   ;; M-: (pulse-momentary-highlight-region (point-min) (point-max))
   `(pulse-highlight-start-face ((,class (:background ,rubus-cyan))))

   ;; help-key-binding
   `(help-key-binding ((,class (:foreground ,rubus-cyan :background "grey19" :box (:line-width (-1 . -1) :color "grey35") :inherit fixed-pitch))))

   ;; diff
   `(diff-added ((,class (:foreground ,rubus-white :background ,rubus-diff-added :extend t :inherit diff-changed))))
   `(diff-removed ((,class (:foreground ,rubus-white :background ,rubus-diff-removed :extend t :inherit diff-changed))))
   `(diff-refine-added ((,class (:foreground ,rubus-white :background ,rubus-diff-refine-added :inherit diff-refine-changed))))
   `(diff-refine-removed ((,class (:foreground ,rubus-white :background ,rubus-diff-refine-removed :inherit diff-refine-changed))))
   `(diff-header ((,class (:foreground ,rubus-white :background ,rubus-diff-header :extend t))))
   `(diff-file-header ((,class (:weight bold :foreground ,rubus-white :background ,rubus-diff-file-header :extend t))))
   `(diff-context ((,class (:foreground ,rubus-white :background ,rubus-diff-context :extend t))))

   ;; smerge
   `(smerge-lower ((,class (:extend t :inherit diff-added))))
   `(smerge-upper ((,class (:extend t :inherit diff-removed))))
   `(smerge-markers ((,class (:extend t :inherit diff-context))))
   `(smerge-refined-added ((,class (:extend t :inherit diff-refine-added))))
   `(smerge-refined-removed ((,class (:extend t :inherit diff-refine-removed))))
   `(smerge-base ((,class (:foreground ,rubus-white :background ,rubus-smerge-base :extend t))))

   ;; completions
   `(completions-highlight ((,class (:weight medium :background ,rubus-hl-2 :inherit highlight))))
   `(completions-common-part ((,class (:foreground ,rubus-warning :weight bold))))
   `(completions-first-difference ((,class (:foreground ,rubus-error :weight bold))))

   ;; org-faces
   `(org-todo ((,class (:foreground ,rubus-error :weight bold))))
   `(org-done ((,class (:foreground ,rubus-success :weight bold))))
   `(org-hide ((,class (:foreground ,rubus-bg-1))))
   `(org-table ((,class (:foreground ,rubus-raspberry))))
   `(org-table-header ((,class (:inverse-video t :inherit org-table))))
   `(org-date ((,class (:foreground ,rubus-green-blue))))
   `(org-date-selected ((,class (:foreground unspecified :inverse-video t :inherit org-date))))
   `(org-headline-todo ((,class (:foreground ,rubus-tetradic-b-2))))
   `(org-headline-done ((,class (:foreground ,rubus-tetradic-b-1))))
   `(org-document-title ((,class (:inherit font-lock-keyword-face))))
   `(org-document-info-keyword ((,class (:inherit shadow))))
   `(org-meta-line ((,class (:inherit font-lock-comment-face))))
   `(org-ellipsis ((,class (:foreground unspecified :underline nil))))

   ;; window-divider
   `(window-divider ((,class (:foreground ,rubus-tab-3))))
   `(window-divider-first-pixel ((,class (:inherit window-divider))))
   `(window-divider-last-pixel ((,class (:inherit window-divider))))

   ;; isearch (use "M-x isearch-forward-regexp foo-\([0-9]+\)\([a-z]+\)\([0-9]+\)" to check the group faces)
   `(isearch ((,class (:foreground ,rubus-white :background ,rubus-tetradic-b-2))))
   `(isearch-fail ((,class (:foreground ,rubus-white :background ,rubus-error))))
   `(lazy-highlight ((,class (:foreground ,rubus-white :background ,rubus-tetradic-b-3))))
   `(isearch-group-1 ((,class (:foreground ,rubus-white :background ,rubus-tetradic-b-0))))
   `(isearch-group-2 ((,class (:foreground ,rubus-white :background ,rubus-tetradic-b-1))))

   ;; replace (use "M-x occur" to check the match face)
   `(query-replace ((,class (:inherit isearch))))
   `(match ((,class (:inherit lazy-highlight))))

   ;; re-builder
   `(reb-match-0 ((,class (:background ,rubus-tetradic-b-0 :foreground ,rubus-white))))
   `(reb-match-1 ((,class (:background ,rubus-tetradic-b-1 :foreground ,rubus-white))))
   `(reb-match-2 ((,class (:background ,rubus-tetradic-b-2 :foreground ,rubus-white))))
   `(reb-match-3 ((,class (:background ,rubus-tetradic-b-3 :foreground ,rubus-white))))

   ;; custom
   ;; (progn (setopt custom-raised-buttons nil) (setq mouse-highlight t))
   `(custom-button ((,class (:foreground ,rubus-white :background ,rubus-mode-line :box (:line-width 2 :style released-button)))))
   `(custom-button-pressed ((,class (:foreground ,rubus-white :background ,rubus-mode-line :box (:line-width 2 :style pressed-button)))))
   `(custom-button-mouse ((,class (:foreground ,rubus-white :background ,rubus-tab-3 :box (:line-width 2 :style released-button)))))
   `(custom-button-unraised ((,class (:foreground ,rubus-mode-line :inherit underline))))
   `(custom-button-pressed-unraised ((,class (:foreground ,rubus-bell :inherit custom-button-unraised))))
   `(custom-comment ((,class (:background ,rubus-tab-3))))
   `(custom-variable-tag ((,class (:weight bold :foreground ,rubus-tab-2))))
   `(custom-group-tag ((,class (:height 1.2 :inherit (custom-variable-tag variable-pitch)))))
   `(custom-state ((,class (:foreground ,rubus-fl-keyword))))

   ;; widget
   `(widget-field ((,class (:background ,rubus-tab-3 :box (:line-width (1 . -1) :color "gray46") :extend t))))
   `(widget-single-line-field ((,class (:background ,rubus-tab-3))))

   ;; package
   `(package-status-dependency ((,class (:inherit (font-lock-string-face)))))
   `(package-mark-install-line ((,class (:foreground ,rubus-success :background ,rubus-hl-2 :extend t))))
   `(package-mark-delete-line ((,class (:foreground ,rubus-error :background ,rubus-hl-2 :extend t))))

   ;; icomplete
   `(icomplete-first-match ((,class (:foreground ,rubus-mode-line :inherit bold))))
   `(icomplete-selected-match ((,class (:weight medium :background ,rubus-hl-2 :extend t :inherit highlight))))

   ;; bookmark
   `(bookmark-face ((,class (:foreground ,rubus-mode-line :distant-foreground unspecified))))
   `(bookmark-menu-bookmark ((,class (:weight bold :inherit bookmark-face))))

   ;; flymake
   `(flymake-note ((,class (:underline (:style wave :color ,rubus-success)))))
   `(flymake-warning ((,class (:underline (:style wave :color ,rubus-warning)))))
   `(flymake-error ((,class (:underline (:style wave :color ,rubus-error)))))

   ;; eww
   `(eww-valid-certificate ((,class (:weight bold :foreground ,rubus-success))))
   `(eww-invalid-certificate ((,class (:weight bold :foreground ,rubus-error))))
   ;; Example of eww-form-text: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-text ((,class (:foreground ,rubus-fg-1 :background ,rubus-tab-3 :box (:line-width 1)))))
   ;; Example of eww-form-file: https://html.com/input-type-file/
   `(eww-form-file ((,class (:foreground ,rubus-fg-1 :background ,rubus-tab-2 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-select: http://savannah.gnu.org/projects/emacs/
   ;; Example of eww-form-select: https://git.kernel.org/pub/scm/editors/uemacs/uemacs.git/
   `(eww-form-select ((,class (:foreground ,rubus-fg-1 :background ,rubus-tab-1 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-submit: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-submit ((,class (:foreground ,rubus-fg-1 :background ,rubus-tab-2 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-checkbox: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-checkbox ((,class (:foreground ,rubus-fg-1 :background ,rubus-tab-1 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-textarea: https://en.wikipedia.org/w/index.php?title=Main_Page&action=edit
   `(eww-form-textarea ((,class (:foreground ,rubus-fg-1 :background ,rubus-tab-3 :box (:line-width 1 :color ,rubus-tab-1)))))


   ;; third-party packages

   ;; guava-themes
   `(guava-themes-visible-bell ((,class (:foreground ,rubus-white :background ,rubus-bell))))

   ;; diff-hl
   `(diff-hl-change ((,class (:foreground ,rubus-shadow :background ,rubus-change))))
   `(diff-hl-insert ((,class (:foreground ,rubus-shadow :background ,rubus-success))))
   `(diff-hl-delete ((,class (:foreground ,rubus-shadow :background ,rubus-error))))

   ;; elfeed
   `(elfeed-search-tag-face ((,class (:foreground ,rubus-green-blue))))
   `(elfeed-search-date-face ((,class (:foreground ,rubus-green))))
   `(elfeed-search-feed-face ((,class (:foreground ,rubus-light-blue))))
   `(elfeed-search-title-face ((,class (:foreground ,rubus-green-forest))))
   `(elfeed-search-unread-title-face ((,class (:weight bold :foreground ,rubus-light-green))))
   `(elfeed-search-filter-face ((,class (:weight bold :foreground ,rubus-tetradic-a-1))))
   `(elfeed-search-last-update-face ((,class (:weight bold :foreground ,rubus-tetradic-a-1))))
   `(elfeed-search-unread-count-face ((,class (:weight bold :foreground ,rubus-tetradic-a-1))))

   `(elfeed-show-header-face ((,class (:inherit elfeed-search-date-face))))
   `(elfeed-show-author-face ((,class (:inherit elfeed-search-unread-title-face))))
   `(elfeed-show-title-face ((,class (:inherit elfeed-search-unread-title-face))))
   `(elfeed-show-date-face ((,class (:inherit elfeed-search-feed-face))))
   `(elfeed-show-feed-face ((,class (:inherit elfeed-search-feed-face))))
   `(elfeed-show-tags-face ((,class (:inherit elfeed-search-tag-face))))

   `(elfeed-log-info-level-face ((,class (:foreground ,rubus-success))))
   `(elfeed-log-debug-level-face ((,class (:foreground ,rubus-change))))
   `(elfeed-log-warn-level-face ((,class (:foreground ,rubus-warning))))
   `(elfeed-log-error-level-face ((,class (:foreground ,rubus-error))))

   ;; doom-modeline
   ;; doom-modeline-buffer-file-name-style
   `(doom-modeline-project-name ((,class (:foreground ,rubus-tetradic-a-3 :inherit (doom-modeline bold italic)))))
   `(doom-modeline-project-dir ((,class (:foreground ,rubus-tetradic-a-3 :inherit (doom-modeline bold)))))
   `(doom-modeline-project-root-dir ((,class (:foreground ,rubus-tetradic-a-2 :inherit (doom-modeline bold)))))
   `(doom-modeline-project-parent-dir ((,class (:foreground ,rubus-tetradic-a-2 :inherit (doom-modeline bold)))))
   `(doom-modeline-buffer-minor-mode ((,class (:foreground ,rubus-tetradic-a-1 :inherit (doom-modeline)))))
   `(doom-modeline-buffer-modified ((,class (:foreground ,rubus-tetradic-a-0 :inherit (doom-modeline warning bold)))))
   `(doom-modeline-overwrite ((,class (:foreground ,rubus-tetradic-a-2 :inherit (doom-modeline-urgent)))))

   ;; vertico
   `(vertico-current ((,class (:weight medium :background ,rubus-hl-2 :extend t :inherit highlight))))

   ;; corfu
   `(corfu-default ((,class (:foreground ,rubus-fg-1 :background ,rubus-bg-1))))
   `(corfu-current ((,class (:weight medium :background ,rubus-hl-2 :extend t :inherit highlight))))
   `(corfu-bar ((,class (:background ,rubus-shadow))))
   `(corfu-border ((,class (:background ,rubus-shadow))))

   ;; orderless
   `(orderless-match-face-0 ((,class (:foreground ,rubus-tetradic-b-0 :weight bold))))
   `(orderless-match-face-1 ((,class (:foreground ,rubus-tetradic-b-1 :weight bold))))
   `(orderless-match-face-2 ((,class (:foreground ,rubus-tetradic-b-2 :weight bold))))
   `(orderless-match-face-3 ((,class (:foreground ,rubus-tetradic-b-3 :weight bold))))

   ;; prescient (vertico-prescient-enable-filtering, corfu-prescient-enable-filtering)
   `(prescient-primary-highlight ((,class (:foreground ,rubus-complementary-a-0 :weight bold))))
   `(prescient-secondary-highlight ((,class (:foreground ,rubus-complementary-a-1 :underline t :weight bold))))

   ;; envrc
   `(envrc-mode-line-error-face ((,class (:inherit error))))
   `(envrc-mode-line-denied-face ((,class (:inherit warning))))
   `(envrc-mode-line-on-face ((,class (:inherit success))))
   `(envrc-mode-line-none-face ((,class (:inherit warning))))
   `(envrc-mode-line-running-face ((,class (:inherit warning))))

   ;; devdocs
   `(devdocs-code-block ((,class (:weight bold :background ,rubus-hl-1 :extend t))))

   ;; pdf-tools
   `(pdf-view-region ((,class (:foreground ,rubus-white :background ,rubus-tetradic-b-3 :inherit region))))

   ;; idle-highlight
   `(idle-highlight ((,class (:foreground ,rubus-white :background ,rubus-hl-2 :inherit region))))

   ;; keycast
   `(keycast-command ((,class (:weight bold))))
   `(keycast-key ((,class (:foreground ,rubus-white :background ,rubus-tab-3 :box (:line-width -3 :style released-button) :inherit fixed-pitch))))

   ;; nerd-icons
   ;; nerd-icons-completion
   `(nerd-icons-completion-dir-face ((,class (:foreground unspecified :inherit font-lock-function-name-face))))))

(provide-theme 'guava-themes-rubus)

;; Local Variables:
;; no-byte-compile: t
;; End:

;;; guava-themes-rubus-theme.el ends here
