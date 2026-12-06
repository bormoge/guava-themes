;;; guava-themes-malus-theme.el --- A theme inspired by apple colors -*- lexical-binding: t; -*-

;; Copyright (C) 2025-2026

;; Author: Geralld Borbón <geralldborbon@gmail.com>
;; Created: May 15, 2026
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
;; A theme inspired by apple colors.
;;
;;; Code:

(require 'guava-themes)

(deftheme guava-themes-malus
  "A theme inspired by apple colors."
  :background-mode 'dark
  :family 'guava-themes
  :kind 'color-scheme)

(let* (
       (class '((class color) (min-colors 257)))

       ;; Effective colors
       (malus-black                     "#000000")
       (malus-white                     "#FFFFFF")

       (malus-brown                     "#826e5a")

       (malus-yellow-subdued            "#d2c864")

       (malus-green-granny              "#96dc50")
       (malus-green-forest              "#27ab50")

       (malus-red-sweetango             "#cd5a5f")
       (malus-alt-red-sweetango         "#7d5a5f")
       (malus-deep-red                  "#aa4628")
       (malus-alt-deep-red              "#aa2846")

       (malus-light-blue                "#5096be")
       (malus-blue                      "#4548e3")
       (malus-blue-subdued              "#9cc4de")
       (malus-oceanic-blue              "#49835f")
       (malus-cyan                      "#00cdcd")
       (malus-dark-cyan                 "#007d7d")

       (malus-purple                    "#8468ed")

       ;; Harmonic colors
       (malus-complementary-a-0         "#46C8A5")
       (malus-complementary-a-1         "#C84669")

       (malus-tetradic-a-0              "#AADCC8")
       (malus-tetradic-a-1              "#DCAABE")
       (malus-tetradic-a-2              "#AFAADC")
       (malus-tetradic-a-3              "#D7DCAA")

       (malus-tetradic-b-0              "#BA5ACD")
       (malus-tetradic-b-1              "#6DCD5A")
       (malus-tetradic-b-2              "#CD805A")
       (malus-tetradic-b-3              "#5AA7CD")

       ;; Symbolic colors
       (malus-mode-line                 malus-red-sweetango)
       (malus-mode-line-inactive        malus-oceanic-blue)
       (malus-mode-line-modified        malus-tetradic-a-0)

       (malus-fg-1                      "#fafbb7")
       (malus-fg-2                      "#bebf7b")
       (malus-bg-1                      "#1e0910")
       (malus-hl-1                      (guava-themes--add-offsets-to-hex malus-bg-1 20 20 20))
       (malus-hl-2                      (guava-themes--color-interpolation malus-bg-1 malus-mode-line 0.25))
       (malus-shadow                    "#b3b3b3")
       (malus-tooltip                   "#ffffe0")
       (malus-region-1                  "#788250")
       (malus-region-2                  "#8c9632")
       (malus-paren                     malus-mode-line)
       (malus-bell                      "#5A99CD")

       (malus-tab-1                     malus-mode-line)
       (malus-tab-2                     malus-mode-line-inactive)
       (malus-tab-3                     "#5d9773")

       (malus-error                     "#d70000")
       (malus-warning                   "#f6d911")
       (malus-success                   "#23d723")
       (malus-change                    "#4548e3")

       (malus-diff-added                "#5aa05a")
       (malus-diff-removed              "#a05a5a")
       (malus-diff-refine-added         "#007800")
       (malus-diff-refine-removed       "#780000")
       (malus-diff-header               "#5a5a5a")
       (malus-diff-file-header          "#3c3c3c")
       (malus-diff-context              "#828282")
       (malus-smerge-base               "#5A5AA0")

       (malus-fl-comment                malus-green-granny)
       (malus-fl-string                 malus-light-blue)
       (malus-fl-keyword                malus-green-forest)
       (malus-fl-builtin                malus-red-sweetango)
       (malus-fl-type                   malus-alt-deep-red)
       (malus-fl-function-name          malus-deep-red)
       (malus-fl-variable-name          malus-yellow-subdued)
       (malus-fl-constant               malus-purple)
       (malus-fl-warning                malus-warning)
       (malus-fl-punctuation            malus-fg-2)
       (malus-fl-negation-char          malus-oceanic-blue))

  (custom-theme-set-faces
   'guava-themes-malus

   ;; built-in faces

   ;; default
   `(default ((,class (:foreground ,malus-fg-1 :background ,malus-bg-1))))

   ;; error, warning, success
   `(error ((,class (:foreground ,malus-error :weight bold))))
   `(warning ((,class (:foreground ,malus-warning :weight bold))))
   `(success ((,class (:foreground ,malus-success :weight bold))))

   ;; highlight
   `(highlight ((,class (:background ,malus-hl-1))))

   ;; shadow
   `(shadow ((,class (:foreground ,malus-shadow))))

   ;; tooltip
   `(tooltip ((,class (:weight bold :foreground ,malus-black :background ,malus-tooltip :inherit variable-pitch))))

   ;; region
   `(region ((,class (:background ,malus-region-1 :extend t))))
   `(secondary-selection ((,class (:background ,malus-region-2 :extend t))))

   ;; font-lock
   `(font-lock-comment-face ((,class (:foreground ,malus-fl-comment :weight medium))))
   `(font-lock-string-face ((,class (:foreground ,malus-fl-string :weight medium))))
   `(font-lock-keyword-face ((,class (:foreground ,malus-fl-keyword :weight medium))))
   `(font-lock-builtin-face ((,class (:foreground ,malus-fl-builtin :weight medium))))
   `(font-lock-type-face ((,class (:foreground ,malus-fl-type :weight medium))))
   `(font-lock-function-name-face ((,class (:foreground ,malus-fl-function-name :weight medium))))
   `(font-lock-variable-name-face ((,class (:foreground ,malus-fl-variable-name :weight medium))))
   `(font-lock-constant-face ((,class (:foreground ,malus-fl-constant :weight medium))))
   `(font-lock-warning-face ((,class (:inherit warning))))
   `(font-lock-punctuation-face ((,class (:foreground ,malus-fl-punctuation :weight medium))))
   `(font-lock-negation-char-face ((,class (:foreground ,malus-fl-negation-char :weight medium))))

   ;; cursor
   `(cursor ((,class (:foreground ,malus-white :background ,malus-mode-line))))

   ;; fringe
   `(fringe ((,class (:foreground ,malus-fl-builtin :background ,malus-bg-1))))

   ;; line-number
   `(line-number ((,class (:foreground ,malus-fg-1 :inherit default))))
   `(line-number-current-line ((,class (:foreground ,malus-mode-line :weight bold :inherit (highlight line-number)))))
   `(line-number-minor-tick ((,class (:foreground ,malus-white :background ,malus-tab-2 :inherit line-number))))
   `(line-number-major-tick ((,class (:foreground ,malus-white :background ,malus-tab-3 :inherit line-number))))

   ;; mode-line
   `(mode-line ((,class (:foreground ,malus-white :background ,malus-mode-line
                                           :box ,(if guava-themes-boxed-mode-line
                                                     '(:line-width -1 :style released-button)
                                                   'unspecified)))))
   `(mode-line-inactive ((,class (:background ,malus-mode-line-inactive :inherit mode-line))))
   `(mode-line-emphasis ((,class (:weight bold))))
   `(mode-line-highlight ((,class (:foreground unspecified :background unspecified :box (:line-width 2 :color "grey40" :style released-button)))))

   ;; minibuffer
   `(minibuffer-prompt ((,class (:weight bold :foreground ,malus-mode-line))))

   ;; borders
   `(vertical-border ((,class (:foreground ,malus-mode-line))))

   ;; header-line
   `(header-line ((,class (:background ,malus-tab-1 :inherit mode-line))))
   `(which-func ((,class (:weight bold :foreground ,malus-mode-line-modified))))

   ;; tab-bar
   `(tab-bar ((,class (:foreground ,malus-white :background ,malus-tab-2 :weight bold :inherit mode-line))))
   `(tab-bar-tab ((,class (:foreground ,malus-white :background ,malus-tab-1 :inherit tab-bar))))
   `(tab-bar-tab-inactive ((,class (:foreground ,malus-white :background ,malus-tab-2 :inherit tab-bar-tab))))

   ;; tab-line
   `(tab-line ((,class (:foreground ,malus-white :background ,malus-tab-2 :weight bold :inherit mode-line))))
   `(tab-line-tab ((,class (:foreground ,malus-white :background ,malus-tab-2 :inherit tab-line))))
   `(tab-line-tab-current ((,class (:foreground ,malus-white :background ,malus-tab-1 :inherit tab-line-tab))))
   `(tab-line-tab-inactive ((,class (:foreground ,malus-white :background ,malus-tab-2 :inherit tab-line-tab))))
   `(tab-line-tab-inactive-alternate ((,class (:foreground ,malus-white :background ,malus-tab-3 :inherit tab-line-tab))))
   `(tab-line-tab-modified ((,class (:foreground ,malus-mode-line-modified :weight bold))))
   `(tab-line-tab-special ((,class (:slant italic :weight bold))))
   `(tab-line-highlight ((,class (:foreground unspecified :background unspecified :box (:line-width 2 :style released-button)))))

   ;; parentheses
   `(show-paren-match ((,class (:foreground ,malus-bg-1 :background ,malus-paren))))
   `(show-paren-mismatch ((,class (:background ,malus-error :inherit show-paren-match))))

   ;; trailing whitespaces
   `(trailing-whitespace ((,class (:background ,malus-error))))

   ;; links
   `(link ((,class (:foreground ,malus-cyan :underline t :weight bold))))
   `(link-visited ((,class (:foreground ,malus-dark-cyan :underline t :weight bold))))

   ;; outline
   `(outline-1 ((,class (:foreground ,malus-deep-red :weight medium))))
   `(outline-2 ((,class (:foreground ,malus-light-blue :weight medium))))
   `(outline-3 ((,class (:foreground ,malus-yellow-subdued :weight medium))))
   `(outline-4 ((,class (:foreground ,malus-green-forest :weight medium))))
   `(outline-5 ((,class (:inherit outline-1))))
   `(outline-6 ((,class (:inherit outline-2))))
   `(outline-7 ((,class (:inherit outline-3))))
   `(outline-8 ((,class (:inherit outline-4))))

   ;; homoglyph, escape-glyph, nobreak-space (C-x 8 RET "FORM FEED") (C-x 8 RET "NO-BREAK SPACE")
   `(homoglyph ((,class (:foreground ,malus-cyan))))
   `(escape-glyph ((,class (:inherit homoglyph))))
   `(nobreak-space ((,class (:box (:line-width (2 . 2)) :inherit homoglyph))))
   `(nobreak-hyphen ((,class (:inherit homoglyph))))

   ;; pulse-highlight-start-face
   ;; M-: (pulse-momentary-highlight-region (point-min) (point-max))
   `(pulse-highlight-start-face ((,class (:background ,malus-cyan))))

   ;; help-key-binding
   `(help-key-binding ((,class (:foreground ,malus-cyan :background "grey19" :box (:line-width (-1 . -1) :color "grey35") :inherit fixed-pitch))))

   ;; diff
   `(diff-added ((,class (:foreground ,malus-white :background ,malus-diff-added :extend t :inherit diff-changed))))
   `(diff-removed ((,class (:foreground ,malus-white :background ,malus-diff-removed :extend t :inherit diff-changed))))
   `(diff-refine-added ((,class (:foreground ,malus-white :background ,malus-diff-refine-added :inherit diff-refine-changed))))
   `(diff-refine-removed ((,class (:foreground ,malus-white :background ,malus-diff-refine-removed :inherit diff-refine-changed))))
   `(diff-header ((,class (:foreground ,malus-white :background ,malus-diff-header :extend t))))
   `(diff-file-header ((,class (:weight bold :foreground ,malus-white :background ,malus-diff-file-header :extend t))))
   `(diff-context ((,class (:foreground ,malus-white :background ,malus-diff-context :extend t))))

   ;; smerge
   `(smerge-lower ((,class (:extend t :inherit diff-added))))
   `(smerge-upper ((,class (:extend t :inherit diff-removed))))
   `(smerge-markers ((,class (:extend t :inherit diff-context))))
   `(smerge-refined-added ((,class (:extend t :inherit diff-refine-added))))
   `(smerge-refined-removed ((,class (:extend t :inherit diff-refine-removed))))
   `(smerge-base ((,class (:foreground ,malus-white :background ,malus-smerge-base :extend t))))

   ;; completions
   `(completions-highlight ((,class (:weight medium :background ,malus-hl-2 :inherit highlight))))
   `(completions-common-part ((,class (:foreground ,malus-warning :weight bold))))
   `(completions-first-difference ((,class (:foreground ,malus-error :weight bold))))

   ;; org-faces
   `(org-todo ((,class (:foreground ,malus-error :weight bold))))
   `(org-done ((,class (:foreground ,malus-success :weight bold))))
   `(org-hide ((,class (:foreground ,malus-bg-1))))
   `(org-table ((,class (:foreground ,malus-red-sweetango))))
   `(org-table-header ((,class (:inverse-video t :inherit org-table))))
   `(org-date ((,class (:foreground ,malus-oceanic-blue))))
   `(org-date-selected ((,class (:foreground unspecified :inverse-video t :inherit org-date))))
   `(org-headline-todo ((,class (:foreground ,malus-tetradic-b-2))))
   `(org-headline-done ((,class (:foreground ,malus-tetradic-b-1))))
   `(org-document-title ((,class (:inherit font-lock-keyword-face))))
   `(org-document-info-keyword ((,class (:inherit shadow))))
   `(org-meta-line ((,class (:inherit font-lock-comment-face))))
   `(org-ellipsis ((,class (:foreground unspecified :underline nil))))

   ;; window-divider
   `(window-divider ((,class (:foreground ,malus-tab-3))))
   `(window-divider-first-pixel ((,class (:inherit window-divider))))
   `(window-divider-last-pixel ((,class (:inherit window-divider))))

   ;; isearch (use "M-x isearch-forward-regexp foo-\([0-9]+\)\([a-z]+\)\([0-9]+\)" to check the group faces)
   `(isearch ((,class (:foreground ,malus-white :background ,malus-tetradic-b-2))))
   `(isearch-fail ((,class (:foreground ,malus-white :background ,malus-error))))
   `(lazy-highlight ((,class (:foreground ,malus-white :background ,malus-tetradic-b-3))))
   `(isearch-group-1 ((,class (:foreground ,malus-white :background ,malus-tetradic-b-0))))
   `(isearch-group-2 ((,class (:foreground ,malus-white :background ,malus-tetradic-b-1))))

   ;; replace (use "M-x occur" to check the match face)
   `(query-replace ((,class (:inherit isearch))))
   `(match ((,class (:inherit lazy-highlight))))

   ;; re-builder
   `(reb-match-0 ((,class (:background ,malus-tetradic-b-0 :foreground ,malus-white))))
   `(reb-match-1 ((,class (:background ,malus-tetradic-b-1 :foreground ,malus-white))))
   `(reb-match-2 ((,class (:background ,malus-tetradic-b-2 :foreground ,malus-white))))
   `(reb-match-3 ((,class (:background ,malus-tetradic-b-3 :foreground ,malus-white))))

   ;; custom
   ;; (progn (setopt custom-raised-buttons nil) (setq mouse-highlight t))
   `(custom-button ((,class (:foreground ,malus-white :background ,malus-mode-line :box (:line-width 2 :style released-button)))))
   `(custom-button-pressed ((,class (:foreground ,malus-white :background ,malus-mode-line :box (:line-width 2 :style pressed-button)))))
   `(custom-button-mouse ((,class (:foreground ,malus-white :background ,malus-tab-3 :box (:line-width 2 :style released-button)))))
   `(custom-button-unraised ((,class (:foreground ,malus-mode-line :inherit underline))))
   `(custom-button-pressed-unraised ((,class (:foreground ,malus-bell :inherit custom-button-unraised))))
   `(custom-comment ((,class (:background ,malus-tab-3))))
   `(custom-variable-tag ((,class (:weight bold :foreground ,malus-tab-2))))
   `(custom-group-tag ((,class (:height 1.2 :inherit (custom-variable-tag variable-pitch)))))
   `(custom-state ((,class (:foreground ,malus-fl-keyword))))

   ;; widget
   `(widget-field ((,class (:background ,malus-tab-3 :box (:line-width (1 . -1) :color "gray46") :extend t))))
   `(widget-single-line-field ((,class (:background ,malus-tab-3))))

   ;; package
   `(package-status-dependency ((,class (:inherit (font-lock-string-face)))))
   `(package-mark-install-line ((,class (:foreground ,malus-success :background ,malus-hl-2 :extend t))))
   `(package-mark-delete-line ((,class (:foreground ,malus-error :background ,malus-hl-2 :extend t))))

   ;; icomplete
   `(icomplete-first-match ((,class (:foreground ,malus-mode-line :inherit bold))))
   `(icomplete-selected-match ((,class (:weight medium :background ,malus-hl-2 :extend t :inherit highlight))))

   ;; bookmark
   `(bookmark-face ((,class (:foreground ,malus-mode-line :distant-foreground unspecified))))
   `(bookmark-menu-bookmark ((,class (:weight bold :inherit bookmark-face))))

   ;; flymake
   `(flymake-note ((,class (:underline (:style wave :color ,malus-success)))))
   `(flymake-warning ((,class (:underline (:style wave :color ,malus-warning)))))
   `(flymake-error ((,class (:underline (:style wave :color ,malus-error)))))

   ;; eww
   `(eww-valid-certificate ((,class (:weight bold :foreground ,malus-success))))
   `(eww-invalid-certificate ((,class (:weight bold :foreground ,malus-error))))
   ;; Example of eww-form-text: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-text ((,class (:foreground ,malus-fg-1 :background ,malus-tab-3 :box (:line-width 1)))))
   ;; Example of eww-form-file: https://html.com/input-type-file/
   `(eww-form-file ((,class (:foreground ,malus-fg-1 :background ,malus-tab-2 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-select: http://savannah.gnu.org/projects/emacs/
   ;; Example of eww-form-select: https://git.kernel.org/pub/scm/editors/uemacs/uemacs.git/
   `(eww-form-select ((,class (:foreground ,malus-fg-1 :background ,malus-tab-1 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-submit: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-submit ((,class (:foreground ,malus-fg-1 :background ,malus-tab-2 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-checkbox: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-checkbox ((,class (:foreground ,malus-fg-1 :background ,malus-tab-1 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-textarea: https://en.wikipedia.org/w/index.php?title=Main_Page&action=edit
   `(eww-form-textarea ((,class (:foreground ,malus-fg-1 :background ,malus-tab-3 :box (:line-width 1 :color ,malus-tab-1)))))


   ;; third-party packages

   ;; guava-themes
   `(guava-themes-visible-bell ((,class (:foreground ,malus-white :background ,malus-bell))))

   ;; diff-hl
   `(diff-hl-change ((,class (:foreground ,malus-shadow :background ,malus-change))))
   `(diff-hl-insert ((,class (:foreground ,malus-shadow :background ,malus-success))))
   `(diff-hl-delete ((,class (:foreground ,malus-shadow :background ,malus-error))))

   ;; elfeed
   `(elfeed-search-tag-face ((,class (:foreground ,malus-blue-subdued))))
   `(elfeed-search-date-face ((,class (:foreground ,malus-deep-red))))
   `(elfeed-search-feed-face ((,class (:foreground ,malus-green-forest))))
   `(elfeed-search-title-face ((,class (:foreground ,malus-alt-red-sweetango))))
   `(elfeed-search-unread-title-face ((,class (:weight bold :foreground ,malus-red-sweetango))))
   `(elfeed-search-filter-face ((,class (:weight bold :foreground ,malus-tetradic-a-1))))
   `(elfeed-search-last-update-face ((,class (:weight bold :foreground ,malus-tetradic-a-1))))
   `(elfeed-search-unread-count-face ((,class (:weight bold :foreground ,malus-tetradic-a-1))))

   `(elfeed-show-header-face ((,class (:inherit elfeed-search-date-face))))
   `(elfeed-show-author-face ((,class (:inherit elfeed-search-unread-title-face))))
   `(elfeed-show-title-face ((,class (:inherit elfeed-search-unread-title-face))))
   `(elfeed-show-date-face ((,class (:inherit elfeed-search-feed-face))))
   `(elfeed-show-feed-face ((,class (:inherit elfeed-search-feed-face))))
   `(elfeed-show-tags-face ((,class (:inherit elfeed-search-tag-face))))

   `(elfeed-log-info-level-face ((,class (:foreground ,malus-success))))
   `(elfeed-log-debug-level-face ((,class (:foreground ,malus-change))))
   `(elfeed-log-warn-level-face ((,class (:foreground ,malus-warning))))
   `(elfeed-log-error-level-face ((,class (:foreground ,malus-error))))

   ;; doom-modeline
   ;; doom-modeline-buffer-file-name-style
   `(doom-modeline-project-name ((,class (:foreground ,malus-tetradic-a-3 :inherit (doom-modeline bold italic)))))
   `(doom-modeline-project-dir ((,class (:foreground ,malus-tetradic-a-3 :inherit (doom-modeline bold)))))
   `(doom-modeline-project-root-dir ((,class (:foreground ,malus-tetradic-a-2 :inherit (doom-modeline bold)))))
   `(doom-modeline-project-parent-dir ((,class (:foreground ,malus-tetradic-a-2 :inherit (doom-modeline bold)))))
   `(doom-modeline-buffer-minor-mode ((,class (:foreground ,malus-tetradic-a-1 :inherit (doom-modeline)))))
   `(doom-modeline-buffer-modified ((,class (:foreground ,malus-tetradic-a-0 :inherit (doom-modeline warning bold)))))
   `(doom-modeline-overwrite ((,class (:foreground ,malus-tetradic-a-2 :inherit (doom-modeline-urgent)))))

   ;; vertico
   `(vertico-current ((,class (:weight medium :background ,malus-hl-2 :extend t :inherit highlight))))

   ;; corfu
   `(corfu-default ((,class (:foreground ,malus-fg-1 :background ,malus-bg-1))))
   `(corfu-current ((,class (:weight medium :background ,malus-hl-2 :extend t :inherit highlight))))
   `(corfu-bar ((,class (:background ,malus-shadow))))
   `(corfu-border ((,class (:background ,malus-shadow))))

   ;; orderless
   `(orderless-match-face-0 ((,class (:foreground ,malus-tetradic-b-0 :weight bold))))
   `(orderless-match-face-1 ((,class (:foreground ,malus-tetradic-b-1 :weight bold))))
   `(orderless-match-face-2 ((,class (:foreground ,malus-tetradic-b-2 :weight bold))))
   `(orderless-match-face-3 ((,class (:foreground ,malus-tetradic-b-3 :weight bold))))

   ;; prescient (vertico-prescient-enable-filtering, corfu-prescient-enable-filtering)
   `(prescient-primary-highlight ((,class (:foreground ,malus-complementary-a-0 :weight bold))))
   `(prescient-secondary-highlight ((,class (:foreground ,malus-complementary-a-1 :underline t :weight bold))))

   ;; envrc
   `(envrc-mode-line-error-face ((,class (:inherit error))))
   `(envrc-mode-line-denied-face ((,class (:inherit warning))))
   `(envrc-mode-line-on-face ((,class (:inherit success))))
   `(envrc-mode-line-none-face ((,class (:inherit warning))))
   `(envrc-mode-line-running-face ((,class (:inherit warning))))

   ;; devdocs
   `(devdocs-code-block ((,class (:weight bold :background ,malus-hl-1 :extend t))))

   ;; pdf-tools
   `(pdf-view-region ((,class (:foreground ,malus-white :background ,malus-tetradic-b-3 :inherit region))))

   ;; idle-highlight
   `(idle-highlight ((,class (:foreground ,malus-white :background ,malus-hl-2 :inherit region))))

   ;; keycast
   `(keycast-command ((,class (:weight bold))))
   `(keycast-key ((,class (:foreground ,malus-white :background ,malus-tab-3 :box (:line-width -3 :style released-button) :inherit fixed-pitch))))

   ;; nerd-icons
   ;; nerd-icons-completion
   `(nerd-icons-completion-dir-face ((,class (:foreground unspecified :inherit font-lock-function-name-face))))))

(provide-theme 'guava-themes-malus)

;; Local Variables:
;; no-byte-compile: t
;; End:

;;; guava-themes-malus-theme.el ends here
