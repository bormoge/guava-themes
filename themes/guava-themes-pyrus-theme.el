;;; guava-themes-pyrus-theme.el --- A theme inspired by pear colors -*- lexical-binding: t; -*-

;; Copyright (C) 2025-2026

;; Author: Geralld Borbón <geralldborbon@gmail.com>
;; Created: Apr 16, 2026
;; Version: 0.19.0
;; Keywords: themes, faces, color
;; URL: http://github.com/bormoge/guava-themes
;; Package-Requires: ((emacs "24.4"))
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
       (gt-black                     "#000000")
       (gt-white                     "#FFFFFF")

       (gt-light-green               "#97ad24")
       (gt-green-grass               "#4f8b13")
       (gt-deep-green                "#295323")

       (gt-deep-orange               "#eb4b37")
       (gt-orange-subdued            "#c06747")
       (gt-red-pink                  "#ab3755")
       (gt-red                       "#dc2828")
       (gt-orange-pink               "#f38866")

       (gt-light-blue                "#4ba5e6")
       (gt-blue                      "#2a4ad9")
       (gt-deep-blue                 "#483d8b")
       (gt-cyan                      "#00a5a5")
       (gt-dark-cyan                 "#005f5f")
       (gt-blue-green                "#13774f")

       (gt-light-purple              "#8787e1")
       (gt-purple                    "#874be1")
       (gt-deep-magenta              "#642864")

       ;; Harmonic colors
       (gt-complementary-a-0         "#4680DE")
       (gt-complementary-a-1         "#DE4680")

       (gt-tetradic-a-0              "#F3A5A2")
       (gt-tetradic-a-1              "#C8F3A2")
       (gt-tetradic-a-2              "#CDA2F3")
       (gt-tetradic-a-3              "#A2F0F3")

       (gt-tetradic-b-0              "#8F82BE")
       (gt-tetradic-b-1              "#B1BE82")
       (gt-tetradic-b-2              "#BE8293")
       (gt-tetradic-b-3              "#82BEAD")

       ;; Symbolic colors
       (gt-mode-line-1               gt-deep-green)
       (gt-mode-line-2               (guava-themes--add-offsets-to-hex gt-mode-line-1 80 80 80))
       (gt-mode-line-inactive-1      gt-green-grass)
       (gt-mode-line-modified-1      gt-tetradic-a-0)

       (gt-fg-1                      "#6e0000")
       (gt-fg-2                      "#b43c3c")
       (gt-bg-1                      "#f9fefd")
       (gt-hl-1                      (guava-themes--add-offsets-to-hex gt-bg-1 -15 -15 -15))
       (gt-hl-2                      (guava-themes--color-interpolation gt-bg-1 gt-mode-line-1 0.25))
       (gt-shadow                    "#898989")
       (gt-tooltip                   "#ffffe0")
       (gt-region-1                  "#c8c887")
       (gt-region-2                  (guava-themes--swap-rgb-components gt-region-1 0 2))
       (gt-paren                     gt-mode-line-1)
       (gt-bell                      "#532341")

       (gt-tab-1                     gt-mode-line-1)
       (gt-tab-2                     gt-mode-line-inactive-1)
       (gt-tab-3                     "#6da931")

       (gt-bf-error                  "#d7002f")
       (gt-bf-warning                "#D7A800")
       (gt-bf-success                "#2faf00")
       (gt-bf-change                 "#002FFF")
       (gt-ml-error                  "#ff8c8c")
       (gt-ml-warning                "#e1e16e")
       (gt-ml-success                "#82f582")
       (gt-ml-change                 "#8CC6FF")

       (gt-diff-added                "#c8f0c8")
       (gt-diff-removed              "#f0c8c8")
       (gt-diff-refine-added         "#78f078")
       (gt-diff-refine-removed       "#f07878")
       (gt-diff-header               "#b4b4b4")
       (gt-diff-file-header          "#8c8c8c")
       (gt-diff-context              "#dcdcdc")
       (gt-smerge-base               "#C8C8F0")

       (gt-fl-comment                gt-light-green)
       (gt-fl-string                 gt-orange-pink)
       (gt-fl-keyword                gt-blue-green)
       (gt-fl-builtin                gt-deep-green)
       (gt-fl-type                   gt-green-grass)
       (gt-fl-function-name          gt-red-pink)
       (gt-fl-variable-name          gt-deep-orange)
       (gt-fl-constant               gt-deep-blue)
       (gt-fl-warning                gt-bf-warning)
       (gt-fl-punctuation            gt-fg-2)
       (gt-fl-negation-char          gt-orange-subdued)

       ;; Interpolated colors
       (gt-interpolated-a-0          gt-mode-line-1)
       (gt-interpolated-a-1          (guava-themes--color-interpolation gt-white gt-interpolated-a-0 1.00))
       (gt-interpolated-a-2          (guava-themes--color-interpolation gt-white gt-interpolated-a-0 0.95))
       (gt-interpolated-a-3          (guava-themes--color-interpolation gt-white gt-interpolated-a-0 0.90))
       (gt-interpolated-a-4          (guava-themes--color-interpolation gt-white gt-interpolated-a-0 0.85))
       (gt-interpolated-a-5          (guava-themes--color-interpolation gt-white gt-interpolated-a-0 0.80))
       (gt-interpolated-a-6          (guava-themes--color-interpolation gt-white gt-interpolated-a-0 0.75))
       (gt-interpolated-a-7          (guava-themes--color-interpolation gt-white gt-interpolated-a-0 0.70))
       (gt-interpolated-a-8          (guava-themes--color-interpolation gt-white gt-interpolated-a-0 0.65))
       (gt-interpolated-a-9          (guava-themes--color-interpolation gt-white gt-interpolated-a-0 0.60)))

  (custom-theme-set-faces
   'guava-themes-pyrus



   ;; built-in faces

   ;; default
   `(default ((,class (:foreground ,gt-fg-1 :background ,gt-bg-1))))

   ;; error, warning, success
   `(error ((,class (:foreground ,gt-bf-error :weight bold))))
   `(warning ((,class (:foreground ,gt-bf-warning :weight bold))))
   `(success ((,class (:foreground ,gt-bf-success :weight bold))))

   ;; highlight
   `(highlight ((,class (:background ,gt-hl-1))))

   ;; shadow
   `(shadow ((,class (:foreground ,gt-shadow))))

   ;; tooltip
   `(tooltip ((,class (:weight bold :foreground ,gt-black :background ,gt-tooltip :inherit variable-pitch))))

   ;; region
   `(region ((,class (:background ,gt-region-1 :extend t))))
   `(secondary-selection ((,class (:background ,gt-region-2 :extend t))))

   ;; font-lock
   `(font-lock-comment-face ((,class (:foreground ,gt-fl-comment :weight medium))))
   `(font-lock-string-face ((,class (:foreground ,gt-fl-string :weight medium))))
   `(font-lock-keyword-face ((,class (:foreground ,gt-fl-keyword :weight medium))))
   `(font-lock-builtin-face ((,class (:foreground ,gt-fl-builtin :weight medium))))
   `(font-lock-type-face ((,class (:foreground ,gt-fl-type :weight medium))))
   `(font-lock-function-name-face ((,class (:foreground ,gt-fl-function-name :weight medium))))
   `(font-lock-variable-name-face ((,class (:foreground ,gt-fl-variable-name :weight medium))))
   `(font-lock-constant-face ((,class (:foreground ,gt-fl-constant :weight medium))))
   `(font-lock-warning-face ((,class (:inherit warning))))
   `(font-lock-punctuation-face ((,class (:foreground ,gt-fl-punctuation :weight medium))))
   `(font-lock-negation-char-face ((,class (:foreground ,gt-fl-negation-char :weight medium))))

   ;; cursor
   `(cursor ((,class (:foreground ,gt-white :background ,gt-mode-line-1))))

   ;; fringe
   `(fringe ((,class (:foreground ,gt-fl-builtin :background ,gt-bg-1))))

   ;; line-number
   `(line-number ((,class (:foreground ,gt-fg-1 :inherit default))))
   `(line-number-current-line ((,class (:foreground ,gt-mode-line-1 :weight bold :inherit (highlight line-number)))))
   `(line-number-minor-tick ((,class (:foreground ,gt-white :background ,gt-tab-3 :inherit line-number))))
   `(line-number-major-tick ((,class (:foreground ,gt-white :background ,gt-tab-2 :inherit line-number))))

   ;; mode-line
   `(mode-line ((,class (:foreground ,gt-white :background ,gt-mode-line-1
                                           :box ,(if guava-themes-boxed-mode-line
                                                     '(:line-width -1 :style released-button)
                                                   'unspecified)))))
   `(mode-line-inactive ((,class (:background ,gt-mode-line-inactive-1 :inherit mode-line))))
   `(mode-line-emphasis ((,class (:weight bold :foreground ,gt-mode-line-2))))
   `(mode-line-buffer-id ((,class (:weight bold))))
   `(mode-line-highlight ((,class (:foreground unspecified :background unspecified :box (:line-width 2 :color "grey40" :style released-button)))))

   ;; minibuffer
   `(minibuffer-prompt ((,class (:weight bold :foreground ,gt-mode-line-1))))
   `(minibuffer-nonselected ((,class (:weight bold :foreground ,gt-ml-warning :background ,gt-mode-line-1))))

   ;; borders
   `(vertical-border ((,class (:foreground ,gt-mode-line-1))))

   ;; header-line
   `(header-line ((,class (:background ,gt-tab-1 :inherit mode-line))))
   `(header-line-inactive ((,class (:foreground ,gt-white :background ,gt-tab-2 :inherit (mode-line-inactive header-line)))))
   `(which-func ((,class (:weight bold :foreground ,gt-mode-line-modified-1))))

   ;; tab-bar
   `(tab-bar ((,class (:foreground ,gt-white :background ,gt-tab-2 :weight bold :inherit mode-line))))
   `(tab-bar-tab ((,class (:foreground ,gt-white :background ,gt-tab-1 :inherit tab-bar))))
   `(tab-bar-tab-inactive ((,class (:foreground ,gt-white :background ,gt-tab-2 :inherit tab-bar-tab))))

   ;; tab-line
   `(tab-line ((,class (:foreground ,gt-white :background ,gt-tab-2 :weight bold :inherit mode-line))))
   `(tab-line-tab ((,class (:foreground ,gt-white :background ,gt-tab-2 :inherit tab-line))))
   `(tab-line-tab-current ((,class (:foreground ,gt-white :background ,gt-tab-1 :inherit tab-line-tab))))
   `(tab-line-tab-inactive ((,class (:foreground ,gt-white :background ,gt-tab-2 :inherit tab-line-tab))))
   `(tab-line-tab-inactive-alternate ((,class (:foreground ,gt-white :background ,gt-tab-3 :inherit tab-line-tab))))
   `(tab-line-tab-modified ((,class (:foreground ,gt-mode-line-modified-1 :weight bold))))
   `(tab-line-tab-special ((,class (:slant italic :weight bold))))
   `(tab-line-highlight ((,class (:foreground unspecified :background unspecified :box (:line-width 2 :style released-button)))))

   ;; parentheses
   `(show-paren-match ((,class (:foreground ,gt-bg-1 :background ,gt-paren))))
   `(show-paren-mismatch ((,class (:background ,gt-bf-error :inherit show-paren-match))))

   ;; trailing whitespaces
   `(trailing-whitespace ((,class (:background ,gt-bf-error))))

   ;; links
   `(link ((,class (:foreground ,gt-cyan :underline t :weight bold))))
   `(link-visited ((,class (:foreground ,gt-dark-cyan :underline t :weight bold))))

   ;; outline
   `(outline-1 ((,class (:foreground ,gt-green-grass :weight medium))))
   `(outline-2 ((,class (:foreground ,gt-light-blue :weight medium))))
   `(outline-3 ((,class (:foreground ,gt-deep-orange :weight medium))))
   `(outline-4 ((,class (:foreground ,gt-purple :weight medium))))
   `(outline-5 ((,class (:inherit outline-1))))
   `(outline-6 ((,class (:inherit outline-2))))
   `(outline-7 ((,class (:inherit outline-3))))
   `(outline-8 ((,class (:inherit outline-4))))

   ;; homoglyph, escape-glyph, nobreak-space (C-x 8 RET "FORM FEED") (C-x 8 RET "NO-BREAK SPACE")
   `(homoglyph ((,class (:foreground ,gt-cyan))))
   `(escape-glyph ((,class (:inherit homoglyph))))
   `(nobreak-space ((,class (:box (:line-width (2 . 2)) :inherit homoglyph))))
   `(nobreak-hyphen ((,class (:inherit homoglyph))))

   ;; pulse-highlight-start-face
   ;; M-: (pulse-momentary-highlight-region (point-min) (point-max))
   `(pulse-highlight-start-face ((,class (:background ,gt-cyan))))

   ;; help-key-binding
   `(help-key-binding ((,class (:foreground ,gt-dark-cyan :background "grey96" :box (:line-width (-1 . -1) :color "grey80") :inherit fixed-pitch))))

   ;; vc
   `(vc-state-base ((,class (:weight bold))))
   `(vc-locked-state ((,class (:strike-through t :inherit vc-state-base))))
   `(vc-up-to-date-state ((,class (:foreground ,gt-ml-success :inherit vc-state-base))))
   `(vc-missing-state ((,class (:foreground ,gt-ml-warning :inherit vc-state-base))))
   `(vc-edited-state ((,class (:foreground ,gt-ml-change :inherit vc-state-base))))
   `(vc-removed-state ((,class (:foreground ,gt-ml-error :inherit vc-state-base))))
   `(vc-conflict-state ((,class (:foreground ,gt-ml-error :slant italic :inherit vc-state-base))))
   `(vc-ignored-state ((,class (:foreground ,gt-ml-warning :slant italic :inherit vc-state-base))))
   `(vc-needs-update-state ((,class (:foreground ,gt-ml-change :slant italic :inherit vc-state-base))))
   `(vc-locally-added-state ((,class (:foreground ,gt-ml-success :slant italic :inherit vc-state-base))))

   ;; diff
   `(diff-added ((,class (:foreground ,gt-black :background ,gt-diff-added :extend t :inherit diff-changed))))
   `(diff-removed ((,class (:foreground ,gt-black :background ,gt-diff-removed :extend t :inherit diff-changed))))
   `(diff-refine-added ((,class (:foreground ,gt-black :background ,gt-diff-refine-added :inherit diff-refine-changed))))
   `(diff-refine-removed ((,class (:foreground ,gt-black :background ,gt-diff-refine-removed :inherit diff-refine-changed))))
   `(diff-header ((,class (:foreground ,gt-black :background ,gt-diff-header :extend t))))
   `(diff-file-header ((,class (:weight bold :foreground ,gt-black :background ,gt-diff-file-header :extend t))))
   `(diff-context ((,class (:foreground ,gt-black :background ,gt-diff-context :extend t))))
   `(diff-indicator-added ((,class (:foreground ,gt-white :inherit diff-added))))
   `(diff-indicator-removed ((,class (:foreground ,gt-white :inherit diff-removed))))

   ;; smerge
   `(smerge-lower ((,class (:extend t :inherit diff-added))))
   `(smerge-upper ((,class (:extend t :inherit diff-removed))))
   `(smerge-markers ((,class (:extend t :inherit diff-context))))
   `(smerge-refined-added ((,class (:extend t :inherit diff-refine-added))))
   `(smerge-refined-removed ((,class (:extend t :inherit diff-refine-removed))))
   `(smerge-base ((,class (:foreground ,gt-black :background ,gt-smerge-base :extend t))))

   ;; completions
   `(completions-highlight ((,class (:weight medium :background ,gt-hl-2 :inherit highlight))))
   `(completions-common-part ((,class (:foreground ,gt-bf-change :weight bold))))
   `(completions-first-difference ((,class (:foreground ,gt-bf-error :weight bold))))

   ;; completion-preview
   `(completion-preview-exact ((,class (:underline ,gt-bf-success :inherit completion-preview-common))))

   ;; org-faces
   `(org-todo ((,class (:foreground ,gt-bf-error :weight bold))))
   `(org-done ((,class (:foreground ,gt-bf-success :weight bold))))
   `(org-hide ((,class (:foreground ,gt-bg-1))))
   `(org-table ((,class (:foreground ,gt-green-grass))))
   `(org-table-header ((,class (:inverse-video t :inherit org-table))))
   `(org-date ((,class (:foreground ,gt-orange-subdued))))
   `(org-date-selected ((,class (:foreground unspecified :inverse-video t :inherit org-date))))
   `(org-headline-todo ((,class (:foreground ,gt-bf-error))))
   `(org-headline-done ((,class (:foreground ,gt-bf-success))))
   `(org-document-title ((,class (:inherit font-lock-keyword-face))))
   `(org-document-info-keyword ((,class (:inherit shadow))))
   `(org-meta-line ((,class (:inherit font-lock-comment-face))))
   `(org-ellipsis ((,class (:foreground unspecified :underline nil))))

   ;; window-divider
   `(window-divider ((,class (:foreground ,gt-tab-3))))
   `(window-divider-first-pixel ((,class (:inherit window-divider))))
   `(window-divider-last-pixel ((,class (:inherit window-divider))))

   ;; isearch (use "M-x isearch-forward-regexp foo-\([0-9]+\)\([a-z]+\)\([0-9]+\)" to check the group faces)
   `(isearch ((,class (:foreground ,gt-white :background ,gt-tetradic-b-2))))
   `(isearch-fail ((,class (:foreground ,gt-white :background ,gt-bf-error))))
   `(lazy-highlight ((,class (:foreground ,gt-white :background ,gt-tetradic-b-3))))
   `(isearch-group-1 ((,class (:foreground ,gt-white :background ,gt-tetradic-b-0))))
   `(isearch-group-2 ((,class (:foreground ,gt-white :background ,gt-tetradic-b-1))))

   ;; replace (use "M-x occur" to check the match face)
   `(query-replace ((,class (:inherit isearch))))
   `(match ((,class (:inherit lazy-highlight))))

   ;; re-builder
   `(reb-match-0 ((,class (:background ,gt-tetradic-b-0 :foreground ,gt-white))))
   `(reb-match-1 ((,class (:background ,gt-tetradic-b-1 :foreground ,gt-white))))
   `(reb-match-2 ((,class (:background ,gt-tetradic-b-2 :foreground ,gt-white))))
   `(reb-match-3 ((,class (:background ,gt-tetradic-b-3 :foreground ,gt-white))))

   ;; custom
   ;; (progn (setopt custom-raised-buttons nil) (setq mouse-highlight t))
   `(custom-button ((,class (:foreground ,gt-white :background ,gt-mode-line-1 :box (:line-width 2 :style released-button)))))
   `(custom-button-pressed ((,class (:foreground ,gt-white :background ,gt-mode-line-1 :box (:line-width 2 :style pressed-button)))))
   `(custom-button-mouse ((,class (:foreground ,gt-white :background ,gt-tab-3 :box (:line-width 2 :style released-button)))))
   `(custom-button-unraised ((,class (:foreground ,gt-mode-line-1 :inherit underline))))
   `(custom-button-pressed-unraised ((,class (:foreground ,gt-bell :inherit custom-button-unraised))))
   `(custom-comment ((,class (:background ,gt-tab-3))))
   `(custom-variable-tag ((,class (:weight bold :foreground ,gt-tab-2))))
   `(custom-group-tag ((,class (:height 1.2 :inherit (custom-variable-tag variable-pitch)))))
   `(custom-state ((,class (:foreground ,gt-fl-keyword))))

   ;; widget
   `(widget-field ((,class (:foreground ,gt-white :background ,gt-tab-3 :box (:line-width (1 . -1) :color "gray46") :extend t))))
   `(widget-single-line-field ((,class (:foreground ,gt-white :background ,gt-tab-3))))

   ;; package
   `(package-status-dependency ((,class (:inherit (font-lock-string-face)))))
   `(package-mark-install-line ((,class (:foreground ,gt-bf-success :background ,gt-hl-2 :extend t))))
   `(package-mark-delete-line ((,class (:foreground ,gt-bf-error :background ,gt-hl-2 :extend t))))
   `(package-mode-line-installed ((,class (:foreground ,gt-ml-success))))
   `(package-mode-line-new ((,class (:foreground ,gt-ml-warning))))
   `(package-mode-line-total ((,class (:foreground ,gt-ml-change))))
   `(package-mode-line-to-upgrade ((,class (:foreground ,gt-ml-error))))

   ;; icomplete
   `(icomplete-section ((,class (:slant italic :inherit shadow))))
   `(icomplete-first-match ((,class (:foreground ,gt-mode-line-1 :inherit bold))))
   `(icomplete-selected-match ((,class (:weight medium :background ,gt-hl-2 :extend t :inherit highlight))))
   `(icomplete-vertical-selected-prefix-indicator-face ((,class (:weight bold :foreground ,gt-mode-line-1 :inherit font-lock-keyword-face))))
   `(icomplete-vertical-unselected-prefix-indicator-face ((,class (:weight normal :foreground ,gt-shadow :inherit font-lock-keyword-face))))

   ;; ido
   `(ido-virtual ((,class (:inherit font-lock-function-name-face))))
   `(ido-subdir ((,class (:foreground unspecified :inherit font-lock-variable-name-face))))
   `(ido-only-match ((,class (:foreground ,gt-bf-success))))
   `(ido-indicator ((,class (:width condensed :foreground ,gt-bf-warning :background ,gt-bf-error))))
   `(ido-incomplete-regexp ((,class (:inherit font-lock-warning-face))))
   `(ido-first-match ((,class (:weight bold :foreground ,gt-mode-line-1))))

   ;; bookmark
   `(bookmark-face ((,class (:foreground ,gt-mode-line-1 :distant-foreground unspecified))))
   `(bookmark-menu-bookmark ((,class (:weight bold :inherit bookmark-face))))

   ;; compilation
   `(compilation-mode-line-exit ((,class (:weight bold :foreground ,gt-ml-success :inherit compilation-info))))
   `(compilation-mode-line-fail ((,class (:weight bold :foreground ,gt-ml-error :inherit compilation-error))))
   `(compilation-mode-line-run ((,class (:weight bold :foreground ,gt-ml-warning :inherit compilation-warning))))

   ;; flymake
   `(flymake-note ((,class (:underline (:style wave :color ,gt-bf-success)))))
   `(flymake-warning ((,class (:underline (:style wave :color ,gt-bf-warning)))))
   `(flymake-error ((,class (:underline (:style wave :color ,gt-bf-error)))))
   `(flymake-note-echo ((,class (:foreground ,gt-ml-success :inherit compilation-info))))
   `(flymake-warning-echo ((,class (:foreground ,gt-ml-warning :inherit compilation-warning))))
   `(flymake-error-echo ((,class (:foreground ,gt-ml-error :inherit compilation-error))))

   ;; eww
   `(eww-valid-certificate ((,class (:weight bold :foreground ,gt-ml-success))))
   `(eww-invalid-certificate ((,class (:weight bold :foreground ,gt-ml-error))))
   ;; Example of eww-form-text: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-text ((,class (:foreground ,gt-white :background ,gt-tab-3 :box (:line-width 1)))))
   ;; Example of eww-form-file: https://html.com/input-type-file/
   `(eww-form-file ((,class (:foreground ,gt-white :background ,gt-tab-2 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-select: http://savannah.gnu.org/projects/emacs/
   ;; Example of eww-form-select: https://git.kernel.org/pub/scm/editors/uemacs/uemacs.git/
   `(eww-form-select ((,class (:foreground ,gt-white :background ,gt-tab-1 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-submit: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-submit ((,class (:foreground ,gt-white :background ,gt-tab-2 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-checkbox: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-checkbox ((,class (:foreground ,gt-white :background ,gt-tab-1 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-textarea: https://en.wikipedia.org/w/index.php?title=Main_Page&action=edit
   `(eww-form-textarea ((,class (:foreground ,gt-white :background ,gt-tab-3 :box (:line-width 1 :color ,gt-tab-1)))))

   ;; shorthand
   ;; (setq-local read-symbol-shorthands '(("g-t-" . "guava-themes-")))
   `(elisp-shorthand-font-lock-face ((,class (:foreground ,gt-cyan :inherit font-lock-keyword-face))))

   ;; table
   `(table-cell ((,class (:foreground ,gt-white :background ,gt-mode-line-1 :inverse-video nil))))

   ;; ert
   `(ert-test-result-expected ((,class (:foreground ,gt-white :background ,gt-bf-success))))
   `(ert-test-result-unexpected ((,class (:foreground ,gt-white :background ,gt-bf-error))))

   ;; ibuffer
   `(ibuffer-locked-buffer ((,class (:weight bold :foreground ,gt-bf-change))))
   `(ibuffer-filter-group-name ((,class (:foreground ,gt-mode-line-1 :inherit bold))))



   ;; third-party packages

   ;; guava-themes
   `(guava-themes-visible-bell ((,class (:foreground ,gt-white :background ,gt-bell))))

   ;; diff-hl
   `(diff-hl-change ((,class (:foreground ,gt-white :background ,gt-bf-change))))
   `(diff-hl-insert ((,class (:foreground ,gt-white :background ,gt-bf-success))))
   `(diff-hl-delete ((,class (:foreground ,gt-white :background ,gt-bf-error))))

   ;; elfeed
   `(elfeed-search-tag-face ((,class (:foreground ,gt-light-purple))))
   `(elfeed-search-date-face ((,class (:foreground ,gt-deep-blue))))
   `(elfeed-search-feed-face ((,class (:foreground ,gt-cyan))))
   `(elfeed-search-title-face ((,class (:foreground ,gt-blue-green))))
   `(elfeed-search-unread-title-face ((,class (:weight bold :foreground ,gt-green-grass))))
   `(elfeed-search-filter-face ((,class (:weight bold :foreground ,gt-tetradic-a-1))))
   `(elfeed-search-last-update-face ((,class (:weight bold :foreground ,gt-tetradic-a-1))))
   `(elfeed-search-unread-count-face ((,class (:weight bold :foreground ,gt-tetradic-a-1))))

   `(elfeed-show-header-face ((,class (:inherit elfeed-search-date-face))))
   `(elfeed-show-author-face ((,class (:inherit elfeed-search-unread-title-face))))
   `(elfeed-show-title-face ((,class (:inherit elfeed-search-unread-title-face))))
   `(elfeed-show-date-face ((,class (:inherit elfeed-search-feed-face))))
   `(elfeed-show-feed-face ((,class (:inherit elfeed-search-feed-face))))
   `(elfeed-show-tags-face ((,class (:inherit elfeed-search-tag-face))))

   `(elfeed-log-info-level-face ((,class (:foreground ,gt-bf-success))))
   `(elfeed-log-debug-level-face ((,class (:foreground ,gt-bf-change))))
   `(elfeed-log-warn-level-face ((,class (:foreground ,gt-bf-warning))))
   `(elfeed-log-error-level-face ((,class (:foreground ,gt-bf-error))))

   ;; doom-modeline
   ;; doom-modeline-buffer-file-name-style
   `(doom-modeline-info ((,class (:foreground ,gt-ml-success :inherit (doom-modeline success)))))
   `(doom-modeline-warning ((,class (:foreground ,gt-ml-warning :inherit (doom-modeline warning)))))
   `(doom-modeline-urgent ((,class (:foreground ,gt-ml-error :inherit (doom-modeline error)))))
   `(doom-modeline-project-name ((,class (:foreground ,gt-tetradic-a-3 :inherit (doom-modeline bold italic)))))
   `(doom-modeline-project-dir ((,class (:foreground ,gt-tetradic-a-3 :inherit (doom-modeline bold)))))
   `(doom-modeline-project-root-dir ((,class (:foreground ,gt-tetradic-a-2 :inherit (doom-modeline bold)))))
   `(doom-modeline-project-parent-dir ((,class (:foreground ,gt-tetradic-a-2 :inherit (doom-modeline bold)))))
   `(doom-modeline-buffer-minor-mode ((,class (:foreground ,gt-tetradic-a-1 :inherit (doom-modeline)))))
   `(doom-modeline-buffer-modified ((,class (:foreground ,gt-tetradic-a-0 :inherit (doom-modeline warning bold)))))
   `(doom-modeline-overwrite ((,class (:foreground ,gt-tetradic-a-2 :inherit (doom-modeline-urgent)))))

   ;; vertico
   `(vertico-current ((,class (:weight medium :background ,gt-hl-2 :extend t :inherit highlight))))

   ;; corfu
   `(corfu-default ((,class (:foreground ,gt-fg-1 :background ,gt-bg-1))))
   `(corfu-current ((,class (:weight medium :background ,gt-hl-2 :extend t :inherit highlight))))
   `(corfu-bar ((,class (:background ,gt-shadow))))
   `(corfu-border ((,class (:background ,gt-shadow))))

   ;; orderless
   `(orderless-match-face-0 ((,class (:foreground ,gt-tetradic-b-0 :weight bold))))
   `(orderless-match-face-1 ((,class (:foreground ,gt-tetradic-b-1 :weight bold))))
   `(orderless-match-face-2 ((,class (:foreground ,gt-tetradic-b-2 :weight bold))))
   `(orderless-match-face-3 ((,class (:foreground ,gt-tetradic-b-3 :weight bold))))

   ;; prescient (vertico-prescient-enable-filtering, corfu-prescient-enable-filtering)
   `(prescient-primary-highlight ((,class (:foreground ,gt-complementary-a-0 :weight bold))))
   `(prescient-secondary-highlight ((,class (:foreground ,gt-complementary-a-1 :underline t :weight bold))))

   ;; envrc
   `(envrc-mode-line-error-face ((,class (:foreground ,gt-ml-error :inherit error))))
   `(envrc-mode-line-denied-face ((,class (:foreground ,gt-ml-warning :inherit warning))))
   `(envrc-mode-line-on-face ((,class (:foreground ,gt-ml-success :inherit success))))
   `(envrc-mode-line-none-face ((,class (:foreground ,gt-ml-warning :inherit warning))))
   `(envrc-mode-line-running-face ((,class (:foreground ,gt-ml-warning :inherit warning))))

   ;; devdocs
   `(devdocs-code-block ((,class (:weight bold :background ,gt-hl-1 :extend t))))

   ;; pdf-tools
   `(pdf-view-region ((,class (:foreground ,gt-white :background ,gt-tetradic-b-3 :inherit region))))

   ;; idle-highlight
   `(idle-highlight ((,class (:foreground ,gt-fg-1 :background ,gt-hl-2 :inherit region))))

   ;; keycast
   `(keycast-command ((,class (:weight bold))))
   `(keycast-key ((,class (:foreground ,gt-white :background ,gt-tab-3 :box (:line-width -3 :style released-button) :inherit fixed-pitch))))

   ;; rainbow-delimiters
   `(rainbow-delimiters-depth-1-face ((,class (:foreground ,gt-interpolated-a-1 :inherit rainbow-delimiters-base-face))))
   `(rainbow-delimiters-depth-2-face ((,class (:foreground ,gt-interpolated-a-2 :inherit rainbow-delimiters-base-face))))
   `(rainbow-delimiters-depth-3-face ((,class (:foreground ,gt-interpolated-a-3 :inherit rainbow-delimiters-base-face))))
   `(rainbow-delimiters-depth-4-face ((,class (:foreground ,gt-interpolated-a-4 :inherit rainbow-delimiters-base-face))))
   `(rainbow-delimiters-depth-5-face ((,class (:foreground ,gt-interpolated-a-5 :inherit rainbow-delimiters-base-face))))
   `(rainbow-delimiters-depth-6-face ((,class (:foreground ,gt-interpolated-a-6 :inherit rainbow-delimiters-base-face))))
   `(rainbow-delimiters-depth-7-face ((,class (:foreground ,gt-interpolated-a-7 :inherit rainbow-delimiters-base-face))))
   `(rainbow-delimiters-depth-8-face ((,class (:foreground ,gt-interpolated-a-8 :inherit rainbow-delimiters-base-face))))
   `(rainbow-delimiters-depth-9-face ((,class (:foreground ,gt-interpolated-a-9 :inherit rainbow-delimiters-base-face))))
   `(rainbow-delimiters-base-error-face ((,class (:foreground ,gt-bf-error :inherit rainbow-delimiters-base-face))))

   ;; nerd-icons
   ;; nerd-icons-completion
   `(nerd-icons-completion-dir-face ((,class (:foreground unspecified :inherit font-lock-function-name-face))))))



   ;; community-contributed faces

(provide-theme 'guava-themes-pyrus)

;; Local Variables:
;; no-byte-compile: t
;; End:

;;; guava-themes-pyrus-theme.el ends here
