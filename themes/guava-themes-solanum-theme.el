;;; guava-themes-solanum-theme.el --- A theme inspired by eggplant colors -*- lexical-binding: t; -*-

;; Copyright (C) 2025-2026

;; Author: Geralld Borbón <geralldborbon@gmail.com>
;; Created: Feb 22, 2026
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
;; A theme inspired by eggplant, potato, and tomato colors.
;;
;;; Code:

(require 'guava-themes)

(deftheme guava-themes-solanum
  "A theme inspired by eggplant, potato, and tomato colors."
  :background-mode 'dark
  :family 'guava-themes
  :kind 'color-scheme)

(let* (
       (class '((class color) (min-colors 257)))

       ;; Effective colors
       (solanum-black                     "#000000")
       (solanum-white                     "#FFFFFF")

       (solanum-red-tomato                "#b91f29")
       (solanum-orange                    "#e98c85")

       (solanum-yellow-potato             "#e9d4a5")

       (solanum-light-green               "#39b982")
       (solanum-alt-light-green           "#61ff96")
       (solanum-deep-green                "#007d37")

       (solanum-light-blue                "#8ec4de")
       (solanum-blue                      "#0d62b2")
       (solanum-cyan                      "#00c3c3")
       (solanum-dark-cyan                 "#007373")

       (solanum-light-purple              "#b4aad7")
       (solanum-purple                    "#786ed7")
       (solanum-purple-pink               "#915d93")
       (solanum-dark-purple               "#7d5078")
       (solanum-alt-dark-purple           "#3b3550")

       ;; Harmonic colors
       (solanum-complementary-a-0         "#46C8A5")
       (solanum-complementary-a-1         "#C84669")

       (solanum-tetradic-a-0              "#AAA0DC")
       (solanum-tetradic-a-1              "#DCA0B4")
       (solanum-tetradic-a-2              "#A0DCC8")
       (solanum-tetradic-a-3              "#D2DCA0")

       (solanum-tetradic-b-0              "#B046CD")
       (solanum-tetradic-b-1              "#63CD46")
       (solanum-tetradic-b-2              "#CD6C46")
       (solanum-tetradic-b-3              "#46A7CD")

       ;; Symbolic colors
       (solanum-mode-line                 solanum-dark-purple)
       (solanum-mode-line-inactive        solanum-alt-dark-purple)
       (solanum-mode-line-modified        solanum-tetradic-a-0)

       (solanum-fg-1                      "#FFFFFF")
       (solanum-fg-2                      "#c3c3c3")
       (solanum-bg-1                      "#130d1a")
       (solanum-hl-1                      (guava-themes--add-offsets-to-hex solanum-bg-1 15 15 15))
       (solanum-hl-2                      (guava-themes--color-interpolation solanum-bg-1 solanum-mode-line 0.25))
       (solanum-shadow                    "#b3b3b3")
       (solanum-tooltip                   "#ffffe0")
       (solanum-region-1                  "#492b87")
       (solanum-region-2                  "#3a6b43")
       (solanum-paren                     solanum-mode-line)
       (solanum-bell                      "#4b7337")

       (solanum-tab-1                     solanum-mode-line)
       (solanum-tab-2                     solanum-mode-line-inactive)
       (solanum-tab-3                     "#59536e")

       (solanum-error                     "#FF0000")
       (solanum-warning                   "#f6d909")
       (solanum-success                   "#23b734")
       (solanum-change                    "#0d62b2")

       (solanum-diff-added                "#5aa05a")
       (solanum-diff-removed              "#a05a5a")
       (solanum-diff-refine-added         "#007800")
       (solanum-diff-refine-removed       "#780000")
       (solanum-diff-header               "#5a5a5a")
       (solanum-diff-file-header          "#3c3c3c")
       (solanum-diff-context              "#828282")
       (solanum-smerge-base               "#5A5AA0")

       (solanum-fl-comment                solanum-deep-green)
       (solanum-fl-string                 solanum-yellow-potato)
       (solanum-fl-keyword                solanum-red-tomato)
       (solanum-fl-builtin                solanum-dark-purple)
       (solanum-fl-type                   solanum-orange)
       (solanum-fl-function-name          solanum-purple)
       (solanum-fl-variable-name          solanum-light-green)
       (solanum-fl-constant               solanum-light-blue)
       (solanum-fl-warning                solanum-warning)
       (solanum-fl-punctuation            solanum-fg-2)
       (solanum-fl-negation-char          solanum-blue))

  (custom-theme-set-faces
   'guava-themes-solanum

   ;; built-in faces

   ;; default
   `(default ((,class (:foreground ,solanum-fg-1 :background ,solanum-bg-1))))

   ;; error, warning, success
   `(error ((,class (:foreground ,solanum-error :weight bold))))
   `(warning ((,class (:foreground ,solanum-warning :weight bold))))
   `(success ((,class (:foreground ,solanum-success :weight bold))))

   ;; highlight
   `(highlight ((,class (:background ,solanum-hl-1))))

   ;; shadow
   `(shadow ((,class (:foreground ,solanum-shadow))))

   ;; tooltip
   `(tooltip ((,class (:weight bold :foreground ,solanum-black :background ,solanum-tooltip :inherit variable-pitch))))

   ;; region
   `(region ((,class (:background ,solanum-region-1 :extend t))))
   `(secondary-selection ((,class (:background ,solanum-region-2 :extend t))))

   ;; font-lock
   `(font-lock-comment-face ((,class (:foreground ,solanum-fl-comment :weight medium))))
   `(font-lock-string-face ((,class (:foreground ,solanum-fl-string :weight medium))))
   `(font-lock-keyword-face ((,class (:foreground ,solanum-fl-keyword :weight medium))))
   `(font-lock-builtin-face ((,class (:foreground ,solanum-fl-builtin :weight medium))))
   `(font-lock-type-face ((,class (:foreground ,solanum-fl-type :weight medium))))
   `(font-lock-function-name-face ((,class (:foreground ,solanum-fl-function-name :weight medium))))
   `(font-lock-variable-name-face ((,class (:foreground ,solanum-fl-variable-name :weight medium))))
   `(font-lock-constant-face ((,class (:foreground ,solanum-fl-constant :weight medium))))
   `(font-lock-warning-face ((,class (:inherit warning))))
   `(font-lock-punctuation-face ((,class (:foreground ,solanum-fl-punctuation :weight medium))))
   `(font-lock-negation-char-face ((,class (:foreground ,solanum-fl-negation-char :weight medium))))

   ;; cursor
   `(cursor ((,class (:foreground ,solanum-white :background ,solanum-mode-line))))

   ;; fringe
   `(fringe ((,class (:foreground ,solanum-fl-builtin :background ,solanum-bg-1))))

   ;; line-number
   `(line-number ((,class (:foreground ,solanum-fg-1 :inherit default))))
   `(line-number-current-line ((,class (:foreground ,solanum-mode-line :weight bold :inherit (highlight line-number)))))
   `(line-number-minor-tick ((,class (:foreground ,solanum-white :background ,solanum-tab-2 :inherit line-number))))
   `(line-number-major-tick ((,class (:foreground ,solanum-white :background ,solanum-tab-3 :inherit line-number))))

   ;; mode-line
   `(mode-line ((,class (:foreground ,solanum-white :background ,solanum-mode-line
                                             :box ,(if guava-themes-boxed-mode-line
                                                       '(:line-width -1 :style released-button)
                                                     'unspecified)))))
   `(mode-line-inactive ((,class (:background ,solanum-mode-line-inactive :inherit mode-line))))
   `(mode-line-emphasis ((,class (:weight bold))))
   `(mode-line-highlight ((,class (:foreground unspecified :background unspecified :box (:line-width 2 :color "grey40" :style released-button)))))

   ;; minibuffer
   `(minibuffer-prompt ((,class (:weight bold :foreground ,solanum-mode-line))))

   ;; borders
   `(vertical-border ((,class (:foreground ,solanum-mode-line))))

   ;; header-line
   `(header-line ((,class (:background ,solanum-tab-1 :inherit mode-line))))
   `(which-func ((,class (:weight bold :foreground ,solanum-mode-line-modified))))

   ;; tab-bar
   `(tab-bar ((,class (:foreground ,solanum-white :background ,solanum-tab-2 :weight bold :inherit mode-line))))
   `(tab-bar-tab ((,class (:foreground ,solanum-white :background ,solanum-tab-1 :inherit tab-bar))))
   `(tab-bar-tab-inactive ((,class (:foreground ,solanum-white :background ,solanum-tab-2 :inherit tab-bar-tab))))

   ;; tab-line
   `(tab-line ((,class (:foreground ,solanum-white :background ,solanum-tab-2 :weight bold :inherit mode-line))))
   `(tab-line-tab ((,class (:foreground ,solanum-white :background ,solanum-tab-2 :inherit tab-line))))
   `(tab-line-tab-current ((,class (:foreground ,solanum-white :background ,solanum-tab-1 :inherit tab-line-tab))))
   `(tab-line-tab-inactive ((,class (:foreground ,solanum-white :background ,solanum-tab-2 :inherit tab-line-tab))))
   `(tab-line-tab-inactive-alternate ((,class (:foreground ,solanum-white :background ,solanum-tab-3 :inherit tab-line-tab))))
   `(tab-line-tab-modified ((,class (:foreground ,solanum-mode-line-modified :weight bold))))
   `(tab-line-tab-special ((,class (:slant italic :weight bold))))
   `(tab-line-highlight ((,class (:foreground unspecified :background unspecified :box (:line-width 2 :style released-button)))))

   ;; parentheses
   `(show-paren-match ((,class (:foreground ,solanum-bg-1 :background ,solanum-paren))))
   `(show-paren-mismatch ((,class (:background ,solanum-error :inherit show-paren-match))))

   ;; trailing whitespaces
   `(trailing-whitespace ((,class (:background ,solanum-error))))

   ;; links
   `(link ((,class (:foreground ,solanum-cyan :underline t :weight bold))))
   `(link-visited ((,class (:foreground ,solanum-dark-cyan :underline t :weight bold))))

   ;; outline
   `(outline-1 ((,class (:foreground ,solanum-purple :weight medium))))
   `(outline-2 ((,class (:foreground ,solanum-red-tomato :weight medium))))
   `(outline-3 ((,class (:foreground ,solanum-blue :weight medium))))
   `(outline-4 ((,class (:foreground ,solanum-deep-green :weight medium))))
   `(outline-5 ((,class (:inherit outline-1))))
   `(outline-6 ((,class (:inherit outline-2))))
   `(outline-7 ((,class (:inherit outline-3))))
   `(outline-8 ((,class (:inherit outline-4))))

   ;; homoglyph, escape-glyph, nobreak-space (C-x 8 RET "FORM FEED") (C-x 8 RET "NO-BREAK SPACE")
   `(homoglyph ((,class (:foreground ,solanum-cyan))))
   `(escape-glyph ((,class (:inherit homoglyph))))
   `(nobreak-space ((,class (:box (:line-width (2 . 2)) :inherit homoglyph))))
   `(nobreak-hyphen ((,class (:inherit homoglyph))))

   ;; pulse-highlight-start-face
   ;; M-: (pulse-momentary-highlight-region (point-min) (point-max))
   `(pulse-highlight-start-face ((,class (:background ,solanum-cyan))))

   ;; help-key-binding
   `(help-key-binding ((,class (:foreground ,solanum-cyan :background "grey19" :box (:line-width (-1 . -1) :color "grey35") :inherit fixed-pitch))))

   ;; diff
   `(diff-added ((,class (:foreground ,solanum-white :background ,solanum-diff-added :extend t :inherit diff-changed))))
   `(diff-removed ((,class (:foreground ,solanum-white :background ,solanum-diff-removed :extend t :inherit diff-changed))))
   `(diff-refine-added ((,class (:foreground ,solanum-white :background ,solanum-diff-refine-added :inherit diff-refine-changed))))
   `(diff-refine-removed ((,class (:foreground ,solanum-white :background ,solanum-diff-refine-removed :inherit diff-refine-changed))))
   `(diff-header ((,class (:foreground ,solanum-white :background ,solanum-diff-header :extend t))))
   `(diff-file-header ((,class (:weight bold :foreground ,solanum-white :background ,solanum-diff-file-header :extend t))))
   `(diff-context ((,class (:foreground ,solanum-white :background ,solanum-diff-context :extend t))))

   ;; smerge
   `(smerge-lower ((,class (:extend t :inherit diff-added))))
   `(smerge-upper ((,class (:extend t :inherit diff-removed))))
   `(smerge-markers ((,class (:extend t :inherit diff-context))))
   `(smerge-refined-added ((,class (:extend t :inherit diff-refine-added))))
   `(smerge-refined-removed ((,class (:extend t :inherit diff-refine-removed))))
   `(smerge-base ((,class (:foreground ,solanum-white :background ,solanum-smerge-base :extend t))))

   ;; completions
   `(completions-highlight ((,class (:weight medium :background ,solanum-hl-2 :inherit highlight))))
   `(completions-common-part ((,class (:foreground ,solanum-warning :weight bold))))
   `(completions-first-difference ((,class (:foreground ,solanum-error :weight bold))))

   ;; org-faces
   `(org-todo ((,class (:foreground ,solanum-error :weight bold))))
   `(org-done ((,class (:foreground ,solanum-success :weight bold))))
   `(org-hide ((,class (:foreground ,solanum-bg-1))))
   `(org-table ((,class (:foreground ,solanum-yellow-potato))))
   `(org-table-header ((,class (:inverse-video t :inherit org-table))))
   `(org-date ((,class (:foreground ,solanum-alt-light-green))))
   `(org-date-selected ((,class (:foreground unspecified :inverse-video t :inherit org-date))))
   `(org-headline-todo ((,class (:foreground ,solanum-tetradic-b-2))))
   `(org-headline-done ((,class (:foreground ,solanum-tetradic-b-1))))
   `(org-document-title ((,class (:inherit font-lock-keyword-face))))
   `(org-document-info-keyword ((,class (:inherit shadow))))
   `(org-meta-line ((,class (:inherit font-lock-comment-face))))
   `(org-ellipsis ((,class (:foreground unspecified :underline nil))))

   ;; window-divider
   `(window-divider ((,class (:foreground ,solanum-tab-3))))
   `(window-divider-first-pixel ((,class (:inherit window-divider))))
   `(window-divider-last-pixel ((,class (:inherit window-divider))))

   ;; isearch (use "M-x isearch-forward-regexp foo-\([0-9]+\)\([a-z]+\)\([0-9]+\)" to check the group faces)
   `(isearch ((,class (:foreground ,solanum-white :background ,solanum-tetradic-b-2))))
   `(isearch-fail ((,class (:foreground ,solanum-white :background ,solanum-error))))
   `(lazy-highlight ((,class (:foreground ,solanum-white :background ,solanum-tetradic-b-3))))
   `(isearch-group-1 ((,class (:foreground ,solanum-white :background ,solanum-tetradic-b-0))))
   `(isearch-group-2 ((,class (:foreground ,solanum-white :background ,solanum-tetradic-b-1))))

   ;; replace (use "M-x occur" to check the match face)
   `(query-replace ((,class (:inherit isearch))))
   `(match ((,class (:inherit lazy-highlight))))

   ;; re-builder
   `(reb-match-0 ((,class (:background ,solanum-tetradic-b-0 :foreground ,solanum-white))))
   `(reb-match-1 ((,class (:background ,solanum-tetradic-b-1 :foreground ,solanum-white))))
   `(reb-match-2 ((,class (:background ,solanum-tetradic-b-2 :foreground ,solanum-white))))
   `(reb-match-3 ((,class (:background ,solanum-tetradic-b-3 :foreground ,solanum-white))))

   ;; custom
   ;; (progn (setopt custom-raised-buttons nil) (setq mouse-highlight t))
   `(custom-button ((,class (:foreground ,solanum-white :background ,solanum-mode-line :box (:line-width 2 :style released-button)))))
   `(custom-button-pressed ((,class (:foreground ,solanum-white :background ,solanum-mode-line :box (:line-width 2 :style pressed-button)))))
   `(custom-button-mouse ((,class (:foreground ,solanum-white :background ,solanum-tab-3 :box (:line-width 2 :style released-button)))))
   `(custom-button-unraised ((,class (:foreground ,solanum-mode-line :inherit underline))))
   `(custom-button-pressed-unraised ((,class (:foreground ,solanum-bell :inherit custom-button-unraised))))
   `(custom-comment ((,class (:background ,solanum-tab-3))))
   `(custom-variable-tag ((,class (:weight bold :foreground ,solanum-tab-2))))
   `(custom-group-tag ((,class (:height 1.2 :inherit (custom-variable-tag variable-pitch)))))
   `(custom-state ((,class (:foreground ,solanum-fl-keyword))))

   ;; widget
   `(widget-field ((,class (:background ,solanum-tab-3 :box (:line-width (1 . -1) :color "gray46") :extend t))))
   `(widget-single-line-field ((,class (:background ,solanum-tab-3))))

   ;; package
   `(package-status-dependency ((,class (:inherit (font-lock-string-face)))))
   `(package-mark-install-line ((,class (:foreground ,solanum-success :background ,solanum-hl-2 :extend t))))
   `(package-mark-delete-line ((,class (:foreground ,solanum-error :background ,solanum-hl-2 :extend t))))

   ;; icomplete
   `(icomplete-first-match ((,class (:foreground ,solanum-mode-line :inherit bold))))
   `(icomplete-selected-match ((,class (:weight medium :background ,solanum-hl-2 :extend t :inherit highlight))))

   ;; bookmark
   `(bookmark-face ((,class (:foreground ,solanum-mode-line :distant-foreground unspecified))))
   `(bookmark-menu-bookmark ((,class (:weight bold :inherit bookmark-face))))

   ;; flymake
   `(flymake-note ((,class (:underline (:style wave :color ,solanum-success)))))
   `(flymake-warning ((,class (:underline (:style wave :color ,solanum-warning)))))
   `(flymake-error ((,class (:underline (:style wave :color ,solanum-error)))))

   ;; eww
   `(eww-valid-certificate ((,class (:weight bold :foreground ,solanum-success))))
   `(eww-invalid-certificate ((,class (:weight bold :foreground ,solanum-error))))
   ;; Example of eww-form-text: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-text ((,class (:foreground ,solanum-fg-1 :background ,solanum-tab-3 :box (:line-width 1)))))
   ;; Example of eww-form-file: https://html.com/input-type-file/
   `(eww-form-file ((,class (:foreground ,solanum-fg-1 :background ,solanum-tab-2 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-select: http://savannah.gnu.org/projects/emacs/
   ;; Example of eww-form-select: https://git.kernel.org/pub/scm/editors/uemacs/uemacs.git/
   `(eww-form-select ((,class (:foreground ,solanum-fg-1 :background ,solanum-tab-1 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-submit: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-submit ((,class (:foreground ,solanum-fg-1 :background ,solanum-tab-2 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-checkbox: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-checkbox ((,class (:foreground ,solanum-fg-1 :background ,solanum-tab-1 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-textarea: https://en.wikipedia.org/w/index.php?title=Main_Page&action=edit
   `(eww-form-textarea ((,class (:foreground ,solanum-fg-1 :background ,solanum-tab-3 :box (:line-width 1 :color ,solanum-tab-1)))))


   ;; third-party packages

   ;; guava-themes
   `(guava-themes-visible-bell ((,class (:foreground ,solanum-white :background ,solanum-bell))))

   ;; diff-hl
   `(diff-hl-change ((,class (:foreground ,solanum-shadow :background ,solanum-change))))
   `(diff-hl-insert ((,class (:foreground ,solanum-shadow :background ,solanum-success))))
   `(diff-hl-delete ((,class (:foreground ,solanum-shadow :background ,solanum-error))))

   ;; elfeed
   `(elfeed-search-tag-face ((,class (:foreground ,solanum-light-blue))))
   `(elfeed-search-date-face ((,class (:foreground ,solanum-purple))))
   `(elfeed-search-feed-face ((,class (:foreground ,solanum-light-green))))
   `(elfeed-search-title-face ((,class (:foreground ,solanum-light-purple))))
   `(elfeed-search-unread-title-face ((,class (:weight bold :foreground ,solanum-deep-green))))
   `(elfeed-search-filter-face ((,class (:weight bold :foreground ,solanum-tetradic-a-1))))
   `(elfeed-search-last-update-face ((,class (:weight bold :foreground ,solanum-tetradic-a-1))))
   `(elfeed-search-unread-count-face ((,class (:weight bold :foreground ,solanum-tetradic-a-1))))

   `(elfeed-show-header-face ((,class (:inherit elfeed-search-date-face))))
   `(elfeed-show-author-face ((,class (:inherit elfeed-search-unread-title-face))))
   `(elfeed-show-title-face ((,class (:inherit elfeed-search-unread-title-face))))
   `(elfeed-show-date-face ((,class (:inherit elfeed-search-feed-face))))
   `(elfeed-show-feed-face ((,class (:inherit elfeed-search-feed-face))))
   `(elfeed-show-tags-face ((,class (:inherit elfeed-search-tag-face))))

   `(elfeed-log-info-level-face ((,class (:foreground ,solanum-success))))
   `(elfeed-log-debug-level-face ((,class (:foreground ,solanum-change))))
   `(elfeed-log-warn-level-face ((,class (:foreground ,solanum-warning))))
   `(elfeed-log-error-level-face ((,class (:foreground ,solanum-error))))

   ;; doom-modeline
   ;; doom-modeline-buffer-file-name-style
   `(doom-modeline-project-name ((,class (:foreground ,solanum-tetradic-a-3 :inherit (doom-modeline bold italic)))))
   `(doom-modeline-project-dir ((,class (:foreground ,solanum-tetradic-a-3 :inherit (doom-modeline bold)))))
   `(doom-modeline-project-root-dir ((,class (:foreground ,solanum-tetradic-a-2 :inherit (doom-modeline bold)))))
   `(doom-modeline-project-parent-dir ((,class (:foreground ,solanum-tetradic-a-2 :inherit (doom-modeline bold)))))
   `(doom-modeline-buffer-minor-mode ((,class (:foreground ,solanum-tetradic-a-1 :inherit (doom-modeline)))))
   `(doom-modeline-buffer-modified ((,class (:foreground ,solanum-tetradic-a-0 :inherit (doom-modeline warning bold)))))
   `(doom-modeline-overwrite ((,class (:foreground ,solanum-tetradic-a-2 :inherit (doom-modeline-urgent)))))

   ;; vertico
   `(vertico-current ((,class (:weight medium :background ,solanum-hl-2 :extend t :inherit highlight))))

   ;; corfu
   `(corfu-default ((,class (:foreground ,solanum-fg-1 :background ,solanum-bg-1))))
   `(corfu-current ((,class (:weight medium :background ,solanum-hl-2 :extend t :inherit highlight))))
   `(corfu-bar ((,class (:background ,solanum-shadow))))
   `(corfu-border ((,class (:background ,solanum-shadow))))

   ;; orderless
   `(orderless-match-face-0 ((,class (:foreground ,solanum-tetradic-b-0 :weight bold))))
   `(orderless-match-face-1 ((,class (:foreground ,solanum-tetradic-b-1 :weight bold))))
   `(orderless-match-face-2 ((,class (:foreground ,solanum-tetradic-b-2 :weight bold))))
   `(orderless-match-face-3 ((,class (:foreground ,solanum-tetradic-b-3 :weight bold))))

   ;; prescient (vertico-prescient-enable-filtering, corfu-prescient-enable-filtering)
   `(prescient-primary-highlight ((,class (:foreground ,solanum-complementary-a-0 :weight bold))))
   `(prescient-secondary-highlight ((,class (:foreground ,solanum-complementary-a-1 :underline t :weight bold))))

   ;; envrc
   `(envrc-mode-line-error-face ((,class (:inherit error))))
   `(envrc-mode-line-denied-face ((,class (:inherit warning))))
   `(envrc-mode-line-on-face ((,class (:inherit success))))
   `(envrc-mode-line-none-face ((,class (:inherit warning))))
   `(envrc-mode-line-running-face ((,class (:inherit warning))))

   ;; devdocs
   `(devdocs-code-block ((,class (:weight bold :background ,solanum-hl-1 :extend t))))

   ;; pdf-tools
   `(pdf-view-region ((,class (:foreground ,solanum-white :background ,solanum-tetradic-b-3 :inherit region))))

   ;; idle-highlight
   `(idle-highlight ((,class (:foreground ,solanum-white :background ,solanum-hl-2 :inherit region))))

   ;; keycast
   `(keycast-command ((,class (:weight bold))))
   `(keycast-key ((,class (:foreground ,solanum-white :background ,solanum-tab-3 :box (:line-width -3 :style released-button) :inherit fixed-pitch))))

   ;; nerd-icons
   ;; nerd-icons-completion
   `(nerd-icons-completion-dir-face ((,class (:foreground unspecified :inherit font-lock-function-name-face))))))

(provide-theme 'guava-themes-solanum)

;; Local Variables:
;; no-byte-compile: t
;; End:

;;; guava-themes-solanum-theme.el ends here
