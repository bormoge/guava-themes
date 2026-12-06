;;; guava-themes-ficus-theme.el --- A theme inspired by fig colors -*- lexical-binding: t; -*-

;; Copyright (C) 2025-2026

;; Author: Geralld Borbón <geralldborbon@gmail.com>
;; Created: Oct 29, 2026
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
;; A theme inspired by fig colors.
;;
;;; Code:

(require 'guava-themes)

(deftheme guava-themes-ficus
  "A theme inspired by fig colors."
  :background-mode 'dark
  :family 'guava-themes
  :kind 'color-scheme)

(let* (
       (class '((class color) (min-colors 257)))

       ;; Effective colors
       (ficus-black                     "#000000")
       (ficus-white                     "#FFFFFF")

       (ficus-gray                      "#646464")

       (ficus-light-green               "#6e7d64")
       (ficus-green                     "#3c7328")
       (ficus-alt-green                 "#44695a")

       (ficus-light-red                 "#b05051")
       (ficus-red                       "#82322d")

       (ficus-brown                     "#967f79")

       (ficus-light-blue                "#46cee0")
       (ficus-blue                      "#2d8296")
       (ficus-deep-blue                 "#465a6e")
       (ficus-cyan                      "#00afaf")
       (ficus-dark-cyan                 "#007373")

       (ficus-purple-red                "#914b6e")
       (ficus-purple                    "#9678b9")

       ;; Harmonic colors
       (ficus-complementary-a-0         "#4680DE")
       (ficus-complementary-a-1         "#DE4680")

       (ficus-tetradic-a-0              "#8CF4ED")
       (ficus-tetradic-a-1              "#F48C93")
       (ficus-tetradic-a-2              "#b98cf4")
       (ficus-tetradic-a-3              "#C7F48C")

       (ficus-tetradic-b-0              "#BA5ACD")
       (ficus-tetradic-b-1              "#6DCD5A")
       (ficus-tetradic-b-2              "#CD805A")
       (ficus-tetradic-b-3              "#5AA7CD")

       ;; Symbolic colors
       (ficus-mode-line                 ficus-light-red)
       (ficus-mode-line-inactive        ficus-brown)
       (ficus-mode-line-modified        ficus-tetradic-a-0)

       (ficus-fg-1                      "#d7d7d7")
       (ficus-fg-2                      "#878787")
       (ficus-bg-1                      "#232020")
       (ficus-hl-1                      (guava-themes--add-offsets-to-hex ficus-bg-1 15 15 15))
       (ficus-hl-2                      (guava-themes--color-interpolation ficus-bg-1 ficus-mode-line 0.25))
       (ficus-shadow                    "#7b7b7b")
       (ficus-tooltip                   "#ffffe0")
       (ficus-region-1                  "#464b50")
       (ficus-region-2                  "#46504b")
       (ficus-paren                     ficus-mode-line)
       (ficus-bell                      "#5082B0")

       (ficus-tab-1                     ficus-mode-line)
       (ficus-tab-2                     ficus-mode-line-inactive)
       (ficus-tab-3                     "#b49d97")

       (ficus-error                     "#f50000")
       (ficus-warning                   "#f6c911")
       (ficus-success                   "#1ea01e")
       (ficus-change                    "#144be7")

       (ficus-diff-added                "#5aa05a")
       (ficus-diff-removed              "#a05a5a")
       (ficus-diff-refine-added         "#007800")
       (ficus-diff-refine-removed       "#780000")
       (ficus-diff-header               "#5a5a5a")
       (ficus-diff-file-header          "#3c3c3c")
       (ficus-diff-context              "#828282")
       (ficus-smerge-base               "#5A5AA0")

       (ficus-fl-comment                ficus-light-green)
       (ficus-fl-string                 ficus-purple-red)
       (ficus-fl-keyword                ficus-red)
       (ficus-fl-builtin                ficus-light-red)
       (ficus-fl-type                   ficus-green)
       (ficus-fl-function-name          ficus-deep-blue)
       (ficus-fl-variable-name          ficus-alt-green)
       (ficus-fl-constant               ficus-blue)
       (ficus-fl-warning                ficus-warning)
       (ficus-fl-punctuation            ficus-fg-2)
       (ficus-fl-negation-char          ficus-purple))

  (custom-theme-set-faces
   'guava-themes-ficus

   ;; built-in faces

   ;; default
   `(default ((,class (:foreground ,ficus-fg-1 :background ,ficus-bg-1))))

   ;; error, warning, success
   `(error ((,class (:foreground ,ficus-error :weight bold))))
   `(warning ((,class (:foreground ,ficus-warning :weight bold))))
   `(success ((,class (:foreground ,ficus-success :weight bold))))

   ;; highlight
   `(highlight ((,class (:background ,ficus-hl-1))))

   ;; shadow
   `(shadow ((,class (:foreground ,ficus-shadow))))

   ;; tooltip
   `(tooltip ((,class (:weight bold :foreground ,ficus-black :background ,ficus-tooltip :inherit variable-pitch))))

   ;; region
   `(region ((,class (:background ,ficus-region-1 :extend t))))
   `(secondary-selection ((,class (:background ,ficus-region-2 :extend t))))

   ;; font-lock
   `(font-lock-comment-face ((,class (:foreground ,ficus-fl-comment :weight medium))))
   `(font-lock-string-face ((,class (:foreground ,ficus-fl-string :weight medium))))
   `(font-lock-keyword-face ((,class (:foreground ,ficus-fl-keyword :weight medium))))
   `(font-lock-builtin-face ((,class (:foreground ,ficus-fl-builtin :weight medium))))
   `(font-lock-type-face ((,class (:foreground ,ficus-fl-type :weight medium))))
   `(font-lock-function-name-face ((,class (:foreground ,ficus-fl-function-name :weight medium))))
   `(font-lock-variable-name-face ((,class (:foreground ,ficus-fl-variable-name :weight medium))))
   `(font-lock-constant-face ((,class (:foreground ,ficus-fl-constant :weight medium))))
   `(font-lock-warning-face ((,class (:inherit warning))))
   `(font-lock-punctuation-face ((,class (:foreground ,ficus-fl-punctuation :weight medium))))
   `(font-lock-negation-char-face ((,class (:foreground ,ficus-fl-negation-char :weight medium))))

   ;; cursor
   `(cursor ((,class (:foreground ,ficus-white :background ,ficus-mode-line))))

   ;; fringe
   `(fringe ((,class (:foreground ,ficus-fl-builtin :background ,ficus-bg-1))))

   ;; line-number
   `(line-number ((,class (:foreground ,ficus-fg-1 :inherit default))))
   `(line-number-current-line ((,class (:foreground ,ficus-mode-line :weight bold :inherit (highlight line-number)))))
   `(line-number-minor-tick ((,class (:foreground ,ficus-white :background ,ficus-tab-2 :inherit line-number))))
   `(line-number-major-tick ((,class (:foreground ,ficus-white :background ,ficus-tab-3 :inherit line-number))))

   ;; mode-line
   `(mode-line ((,class (:foreground ,ficus-white :background ,ficus-mode-line
                                           :box ,(if guava-themes-boxed-mode-line
                                                     '(:line-width -1 :style released-button)
                                                   'unspecified)))))
   `(mode-line-inactive ((,class (:background ,ficus-mode-line-inactive :inherit mode-line))))
   `(mode-line-emphasis ((,class (:weight bold))))
   `(mode-line-highlight ((,class (:foreground unspecified :background unspecified :box (:line-width 2 :color "grey40" :style released-button)))))

   ;; minibuffer
   `(minibuffer-prompt ((,class (:weight bold :foreground ,ficus-mode-line))))

   ;; borders
   `(vertical-border ((,class (:foreground ,ficus-mode-line))))

   ;; header-line
   `(header-line ((,class (:background ,ficus-tab-1 :inherit mode-line))))
   `(which-func ((,class (:weight bold :foreground ,ficus-mode-line-modified))))

   ;; tab-bar
   `(tab-bar ((,class (:foreground ,ficus-white :background ,ficus-tab-2 :weight bold :inherit mode-line))))
   `(tab-bar-tab ((,class (:foreground ,ficus-white :background ,ficus-tab-1 :inherit tab-bar))))
   `(tab-bar-tab-inactive ((,class (:foreground ,ficus-white :background ,ficus-tab-2 :inherit tab-bar-tab))))

   ;; tab-line
   `(tab-line ((,class (:foreground ,ficus-white :background ,ficus-tab-2 :weight bold :inherit mode-line))))
   `(tab-line-tab ((,class (:foreground ,ficus-white :background ,ficus-tab-2 :inherit tab-line))))
   `(tab-line-tab-current ((,class (:foreground ,ficus-white :background ,ficus-tab-1 :inherit tab-line-tab))))
   `(tab-line-tab-inactive ((,class (:foreground ,ficus-white :background ,ficus-tab-2 :inherit tab-line-tab))))
   `(tab-line-tab-inactive-alternate ((,class (:foreground ,ficus-white :background ,ficus-tab-3 :inherit tab-line-tab))))
   `(tab-line-tab-modified ((,class (:foreground ,ficus-mode-line-modified :weight bold))))
   `(tab-line-tab-special ((,class (:slant italic :weight bold))))
   `(tab-line-highlight ((,class (:foreground unspecified :background unspecified :box (:line-width 2 :style released-button)))))

   ;; parentheses
   `(show-paren-match ((,class (:foreground ,ficus-bg-1 :background ,ficus-paren))))
   `(show-paren-mismatch ((,class (:background ,ficus-error :inherit show-paren-match))))

   ;; trailing whitespaces
   `(trailing-whitespace ((,class (:background ,ficus-error))))

   ;; links
   `(link ((,class (:foreground ,ficus-cyan :underline t :weight bold))))
   `(link-visited ((,class (:foreground ,ficus-dark-cyan :underline t :weight bold))))

   ;; outline
   `(outline-1 ((,class (:foreground ,ficus-deep-blue :weight medium))))
   `(outline-2 ((,class (:foreground ,ficus-gray :weight medium))))
   `(outline-3 ((,class (:foreground ,ficus-red :weight medium))))
   `(outline-4 ((,class (:foreground ,ficus-light-green :weight medium))))
   `(outline-5 ((,class (:inherit outline-1))))
   `(outline-6 ((,class (:inherit outline-2))))
   `(outline-7 ((,class (:inherit outline-3))))
   `(outline-8 ((,class (:inherit outline-4))))

   ;; homoglyph, escape-glyph, nobreak-space (C-x 8 RET "FORM FEED") (C-x 8 RET "NO-BREAK SPACE")
   `(homoglyph ((,class (:foreground ,ficus-cyan))))
   `(escape-glyph ((,class (:inherit homoglyph))))
   `(nobreak-space ((,class (:box (:line-width (2 . 2)) :inherit homoglyph))))
   `(nobreak-hyphen ((,class (:inherit homoglyph))))

   ;; pulse-highlight-start-face
   ;; M-: (pulse-momentary-highlight-region (point-min) (point-max))
   `(pulse-highlight-start-face ((,class (:background ,ficus-cyan))))

   ;; help-key-binding
   `(help-key-binding ((,class (:foreground ,ficus-cyan :background "grey19" :box (:line-width (-1 . -1) :color "grey35") :inherit fixed-pitch))))

   ;; diff
   `(diff-added ((,class (:foreground ,ficus-white :background ,ficus-diff-added :extend t :inherit diff-changed))))
   `(diff-removed ((,class (:foreground ,ficus-white :background ,ficus-diff-removed :extend t :inherit diff-changed))))
   `(diff-refine-added ((,class (:foreground ,ficus-white :background ,ficus-diff-refine-added :inherit diff-refine-changed))))
   `(diff-refine-removed ((,class (:foreground ,ficus-white :background ,ficus-diff-refine-removed :inherit diff-refine-changed))))
   `(diff-header ((,class (:foreground ,ficus-white :background ,ficus-diff-header :extend t))))
   `(diff-file-header ((,class (:weight bold :foreground ,ficus-white :background ,ficus-diff-file-header :extend t))))
   `(diff-context ((,class (:foreground ,ficus-white :background ,ficus-diff-context :extend t))))

   ;; smerge
   `(smerge-lower ((,class (:extend t :inherit diff-added))))
   `(smerge-upper ((,class (:extend t :inherit diff-removed))))
   `(smerge-markers ((,class (:extend t :inherit diff-context))))
   `(smerge-refined-added ((,class (:extend t :inherit diff-refine-added))))
   `(smerge-refined-removed ((,class (:extend t :inherit diff-refine-removed))))
   `(smerge-base ((,class (:foreground ,ficus-white :background ,ficus-smerge-base :extend t))))

   ;; completions
   `(completions-highlight ((,class (:weight medium :background ,ficus-hl-2 :inherit highlight))))
   `(completions-common-part ((,class (:foreground ,ficus-warning :weight bold))))
   `(completions-first-difference ((,class (:foreground ,ficus-error :weight bold))))

   ;; org-faces
   `(org-todo ((,class (:foreground ,ficus-error :weight bold))))
   `(org-done ((,class (:foreground ,ficus-success :weight bold))))
   `(org-hide ((,class (:foreground ,ficus-bg-1))))
   `(org-table ((,class (:foreground ,ficus-light-red))))
   `(org-table-header ((,class (:inverse-video t :inherit org-table))))
   `(org-date ((,class (:foreground ,ficus-purple-red))))
   `(org-date-selected ((,class (:foreground unspecified :inverse-video t :inherit org-date))))
   `(org-headline-todo ((,class (:foreground ,ficus-tetradic-b-2))))
   `(org-headline-done ((,class (:foreground ,ficus-tetradic-b-1))))
   `(org-document-title ((,class (:inherit font-lock-keyword-face))))
   `(org-document-info-keyword ((,class (:inherit shadow))))
   `(org-meta-line ((,class (:inherit font-lock-comment-face))))
   `(org-ellipsis ((,class (:foreground unspecified :underline nil))))

   ;; window-divider
   `(window-divider ((,class (:foreground ,ficus-tab-3))))
   `(window-divider-first-pixel ((,class (:inherit window-divider))))
   `(window-divider-last-pixel ((,class (:inherit window-divider))))

   ;; isearch (use "M-x isearch-forward-regexp foo-\([0-9]+\)\([a-z]+\)\([0-9]+\)" to check the group faces)
   `(isearch ((,class (:foreground ,ficus-white :background ,ficus-tetradic-b-2))))
   `(isearch-fail ((,class (:foreground ,ficus-white :background ,ficus-error))))
   `(lazy-highlight ((,class (:foreground ,ficus-white :background ,ficus-tetradic-b-3))))
   `(isearch-group-1 ((,class (:foreground ,ficus-white :background ,ficus-tetradic-b-0))))
   `(isearch-group-2 ((,class (:foreground ,ficus-white :background ,ficus-tetradic-b-1))))

   ;; replace (use "M-x occur" to check the match face)
   `(query-replace ((,class (:inherit isearch))))
   `(match ((,class (:inherit lazy-highlight))))

   ;; re-builder
   `(reb-match-0 ((,class (:background ,ficus-tetradic-b-0 :foreground ,ficus-white))))
   `(reb-match-1 ((,class (:background ,ficus-tetradic-b-1 :foreground ,ficus-white))))
   `(reb-match-2 ((,class (:background ,ficus-tetradic-b-2 :foreground ,ficus-white))))
   `(reb-match-3 ((,class (:background ,ficus-tetradic-b-3 :foreground ,ficus-white))))

   ;; custom
   ;; (progn (setopt custom-raised-buttons nil) (setq mouse-highlight t))
   `(custom-button ((,class (:foreground ,ficus-white :background ,ficus-mode-line :box (:line-width 2 :style released-button)))))
   `(custom-button-pressed ((,class (:foreground ,ficus-white :background ,ficus-mode-line :box (:line-width 2 :style pressed-button)))))
   `(custom-button-mouse ((,class (:foreground ,ficus-white :background ,ficus-tab-3 :box (:line-width 2 :style released-button)))))
   `(custom-button-unraised ((,class (:foreground ,ficus-mode-line :inherit underline))))
   `(custom-button-pressed-unraised ((,class (:foreground ,ficus-bell :inherit custom-button-unraised))))
   `(custom-comment ((,class (:background ,ficus-tab-3))))
   `(custom-variable-tag ((,class (:weight bold :foreground ,ficus-tab-2))))
   `(custom-group-tag ((,class (:height 1.2 :inherit (custom-variable-tag variable-pitch)))))
   `(custom-state ((,class (:foreground ,ficus-fl-keyword))))

   ;; widget
   `(widget-field ((,class (:background ,ficus-tab-3 :box (:line-width (1 . -1) :color "gray46") :extend t))))
   `(widget-single-line-field ((,class (:background ,ficus-tab-3))))

   ;; package
   `(package-status-dependency ((,class (:inherit (font-lock-string-face)))))
   `(package-mark-install-line ((,class (:foreground ,ficus-success :background ,ficus-hl-2 :extend t))))
   `(package-mark-delete-line ((,class (:foreground ,ficus-error :background ,ficus-hl-2 :extend t))))

   ;; icomplete
   `(icomplete-first-match ((,class (:foreground ,ficus-mode-line :inherit bold))))
   `(icomplete-selected-match ((,class (:weight medium :background ,ficus-hl-2 :extend t :inherit highlight))))

   ;; bookmark
   `(bookmark-face ((,class (:foreground ,ficus-mode-line :distant-foreground unspecified))))
   `(bookmark-menu-bookmark ((,class (:weight bold :inherit bookmark-face))))

   ;; flymake
   `(flymake-note ((,class (:underline (:style wave :color ,ficus-success)))))
   `(flymake-warning ((,class (:underline (:style wave :color ,ficus-warning)))))
   `(flymake-error ((,class (:underline (:style wave :color ,ficus-error)))))

   ;; eww
   `(eww-valid-certificate ((,class (:weight bold :foreground ,ficus-success))))
   `(eww-invalid-certificate ((,class (:weight bold :foreground ,ficus-error))))
   ;; Example of eww-form-text: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-text ((,class (:foreground ,ficus-black :background ,ficus-tab-3 :box (:line-width 1)))))
   ;; Example of eww-form-file: https://html.com/input-type-file/
   `(eww-form-file ((,class (:foreground ,ficus-fg-1 :background ,ficus-tab-2 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-select: http://savannah.gnu.org/projects/emacs/
   ;; Example of eww-form-select: https://git.kernel.org/pub/scm/editors/uemacs/uemacs.git/
   `(eww-form-select ((,class (:foreground ,ficus-fg-1 :background ,ficus-tab-1 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-submit: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-submit ((,class (:foreground ,ficus-fg-1 :background ,ficus-tab-2 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-checkbox: https://en.wikipedia.org/wiki/Main_Page
   `(eww-form-checkbox ((,class (:foreground ,ficus-fg-1 :background ,ficus-tab-1 :box (:line-width 2 :style released-button)))))
   ;; Example of eww-form-textarea: https://en.wikipedia.org/w/index.php?title=Main_Page&action=edit
   `(eww-form-textarea ((,class (:foreground ,ficus-black :background ,ficus-tab-3 :box (:line-width 1 :color ,ficus-tab-1)))))


   ;; third-party packages

   ;; guava-themes
   `(guava-themes-visible-bell ((,class (:foreground ,ficus-white :background ,ficus-bell))))

   ;; diff-hl
   `(diff-hl-change ((,class (:foreground ,ficus-shadow :background ,ficus-change))))
   `(diff-hl-insert ((,class (:foreground ,ficus-shadow :background ,ficus-success))))
   `(diff-hl-delete ((,class (:foreground ,ficus-shadow :background ,ficus-error))))

   ;; elfeed
   `(elfeed-search-tag-face ((,class (:foreground ,ficus-light-green))))
   `(elfeed-search-date-face ((,class (:foreground ,ficus-deep-blue))))
   `(elfeed-search-feed-face ((,class (:foreground ,ficus-purple-red))))
   `(elfeed-search-title-face ((,class (:foreground ,ficus-gray))))
   `(elfeed-search-unread-title-face ((,class (:weight bold :foreground ,ficus-green))))
   `(elfeed-search-filter-face ((,class (:weight bold :foreground ,ficus-tetradic-a-1))))
   `(elfeed-search-last-update-face ((,class (:weight bold :foreground ,ficus-tetradic-a-1))))
   `(elfeed-search-unread-count-face ((,class (:weight bold :foreground ,ficus-tetradic-a-1))))

   `(elfeed-show-header-face ((,class (:inherit elfeed-search-date-face))))
   `(elfeed-show-author-face ((,class (:inherit elfeed-search-unread-title-face))))
   `(elfeed-show-title-face ((,class (:inherit elfeed-search-unread-title-face))))
   `(elfeed-show-date-face ((,class (:inherit elfeed-search-feed-face))))
   `(elfeed-show-feed-face ((,class (:inherit elfeed-search-feed-face))))
   `(elfeed-show-tags-face ((,class (:inherit elfeed-search-tag-face))))

   `(elfeed-log-info-level-face ((,class (:foreground ,ficus-success))))
   `(elfeed-log-debug-level-face ((,class (:foreground ,ficus-change))))
   `(elfeed-log-warn-level-face ((,class (:foreground ,ficus-warning))))
   `(elfeed-log-error-level-face ((,class (:foreground ,ficus-error))))

   ;; doom-modeline
   ;; doom-modeline-buffer-file-name-style
   `(doom-modeline-project-name ((,class (:foreground ,ficus-tetradic-a-3 :inherit (doom-modeline bold italic)))))
   `(doom-modeline-project-dir ((,class (:foreground ,ficus-tetradic-a-3 :inherit (doom-modeline bold)))))
   `(doom-modeline-project-root-dir ((,class (:foreground ,ficus-tetradic-a-2 :inherit (doom-modeline bold)))))
   `(doom-modeline-project-parent-dir ((,class (:foreground ,ficus-tetradic-a-2 :inherit (doom-modeline bold)))))
   `(doom-modeline-buffer-minor-mode ((,class (:foreground ,ficus-tetradic-a-1 :inherit (doom-modeline)))))
   `(doom-modeline-buffer-modified ((,class (:foreground ,ficus-tetradic-a-0 :inherit (doom-modeline warning bold)))))
   `(doom-modeline-overwrite ((,class (:foreground ,ficus-tetradic-a-2 :inherit (doom-modeline-urgent)))))

   ;; vertico
   `(vertico-current ((,class (:weight medium :background ,ficus-hl-2 :extend t :inherit highlight))))

   ;; corfu
   `(corfu-default ((,class (:foreground ,ficus-fg-1 :background ,ficus-bg-1))))
   `(corfu-current ((,class (:weight medium :background ,ficus-hl-2 :extend t :inherit highlight))))
   `(corfu-bar ((,class (:background ,ficus-shadow))))
   `(corfu-border ((,class (:background ,ficus-shadow))))

   ;; orderless
   `(orderless-match-face-0 ((,class (:foreground ,ficus-tetradic-b-0 :weight bold))))
   `(orderless-match-face-1 ((,class (:foreground ,ficus-tetradic-b-1 :weight bold))))
   `(orderless-match-face-2 ((,class (:foreground ,ficus-tetradic-b-2 :weight bold))))
   `(orderless-match-face-3 ((,class (:foreground ,ficus-tetradic-b-3 :weight bold))))

   ;; prescient (vertico-prescient-enable-filtering, corfu-prescient-enable-filtering)
   `(prescient-primary-highlight ((,class (:foreground ,ficus-complementary-a-0 :weight bold))))
   `(prescient-secondary-highlight ((,class (:foreground ,ficus-complementary-a-1 :underline t :weight bold))))

   ;; envrc
   `(envrc-mode-line-error-face ((,class (:inherit error))))
   `(envrc-mode-line-denied-face ((,class (:inherit warning))))
   `(envrc-mode-line-on-face ((,class (:inherit success))))
   `(envrc-mode-line-none-face ((,class (:inherit warning))))
   `(envrc-mode-line-running-face ((,class (:inherit warning))))

   ;; devdocs
   `(devdocs-code-block ((,class (:weight bold :background ,ficus-hl-1 :extend t))))

   ;; pdf-tools
   `(pdf-view-region ((,class (:foreground ,ficus-white :background ,ficus-tetradic-b-3 :inherit region))))

   ;; idle-highlight
   `(idle-highlight ((,class (:foreground ,ficus-white :background ,ficus-hl-2 :inherit region))))

   ;; keycast
   `(keycast-command ((,class (:weight bold))))
   `(keycast-key ((,class (:foreground ,ficus-white :background ,ficus-tab-3 :box (:line-width -3 :style released-button) :inherit fixed-pitch))))

   ;; nerd-icons
   ;; nerd-icons-completion
   `(nerd-icons-completion-dir-face ((,class (:foreground unspecified :inherit font-lock-function-name-face))))))

(provide-theme 'guava-themes-ficus)

;; Local Variables:
;; no-byte-compile: t
;; End:

;;; guava-themes-ficus-theme.el ends here
