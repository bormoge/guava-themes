;;; guava-themes.el --- A pack of plant-inspired themes -*- lexical-binding: t; -*-

;; Copyright (C) 2025-2026

;; Author: Geralld Borbón <geralldborbon@gmail.com>
;; Created: Dec 07, 2025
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
;; A pack of plant-inspired themes for GNU Emacs.
;;
;;; Code:

(require 'face-remap)
(require 'cl-lib)
(require 'subr-x)

(unless (version<= "24.4" emacs-version)
  (error "A version of Emacs equal or superior to 24.4 is required"))

(defgroup guava-themes nil
  "Options for guava-themes.
The theme has to be reloaded after changing anything in this group."
  :prefix "guava-themes-"
  :group 'faces)

(defface guava-themes-visible-bell
  '((t (:foreground "#FFFFFF" :background "#808080")))
  "Face used on `guava-themes-change-visible-bell' as a replacement for `visible-bell'."
  :group 'guava-themes)

(defcustom guava-themes-visible-bell-idle-delay 0.0
  "Number of seconds to wait before displaying `guava-themes-visible-bell'.

If this variable is set to 0.0, display `guava-themes-visible-bell' without any delay."
  :group 'guava-themes
  :type 'float)

(defcustom guava-themes-visible-bell-duration 0.15
  "Number of seconds used to display `guava-themes-visible-bell'.

If this variable is set to 0.0, the function `guava-themes-change-visible-bell'
is still called but does not display `guava-themes-visible-bell'."
  :group 'guava-themes
  :type 'float)

(defcustom guava-themes-boxed-mode-line nil
  "Add a box attribute to the `mode-line' face.

Note that any faces that inherit from `mode-line' are also affected.

Non-exhaustive list of affected faces: `mode-line',`header-line',
`tab-line', `tab-bar'."
  :group 'guava-themes
  :type '(choice (const :tag "Don't add a box attribute to the `mode-line' face" nil)
                 (const :tag "Add a box attribute to the `mode-line' face" t)))

(defcustom guava-themes-visible-bell-faces-list (if (>= emacs-major-version 29) '(mode-line-active) '(mode-line))
  "List of faces modified when `guava-themes-change-visible-bell' is called.

By default, this variable contains either `mode-line-active' if
`emacs-major-version' is equal or above 29, or `mode-line' if it's below 29.

If this variable is set to nil, the function `guava-themes-change-visible-bell'
is still called but does not display `guava-themes-visible-bell'."
  :group 'guava-themes
  :type '(repeat symbol))

(defcustom guava-themes-before-change-visible-bell-hook nil
  "Hook that is run before displaying `guava-themes-visible-bell'."
  :group 'guava-themes
  :type 'hook)

(defcustom guava-themes-after-change-visible-bell-hook nil
  "Hook that is run after displaying `guava-themes-visible-bell'."
  :group 'guava-themes
  :type 'hook)



;; Henrik Lissner / Doom Emacs are the original authors of `doom-themes-visual-bell-fn'
;; As per the MIT license, here is the original copyright and permission notice of `doom-themes-ext-visual-bell.el'

;; Copyright (c) 2016-2024 Henrik Lissner.

;; Permission is hereby granted, free of charge, to any person obtaining
;; a copy of this software and associated documentation files (the
;; "Software"), to deal in the Software without restriction, including
;; without limitation the rights to use, copy, modify, merge, publish,
;; distribute, sublicense, and/or sell copies of the Software, and to
;; permit persons to whom the Software is furnished to do so, subject to
;; the following conditions:

;; The above copyright notice and this permission notice shall be
;; included in all copies or substantial portions of the Software.

(defun guava-themes-change-visible-bell ()
  "Replace the `visible-bell' blink.
Set `ring-bell-function' with this function as its value to use it.

The value of `guava-themes-visible-bell-faces-list' will determine which faces
will blink when this function is called."
  (run-hooks 'guava-themes-before-change-visible-bell-hook)
  (sit-for guava-themes-visible-bell-idle-delay)
  (let* ((buf (current-buffer))
         (faces guava-themes-visible-bell-faces-list)
         (cookies (mapcar (lambda (face)
                            (when (facep face)
                              (face-remap-add-relative face 'guava-themes-visible-bell)))
                          faces)))
    (force-mode-line-update)
    (run-with-timer guava-themes-visible-bell-duration nil
                    (lambda ()
                      (with-current-buffer buf
                        (mapc #'face-remap-remove-relative cookies)
                        (force-mode-line-update)))))
  (run-hooks 'guava-themes-after-change-visible-bell-hook))



(defun guava-themes--color-interpolation (original-color target-color amount)
  "Interpolate between ORIGINAL-COLOR and TARGET-COLOR by AMOUNT.

ORIGINAL-COLOR and TARGET-COLOR are strings representing hexadecimal numbers.
AMOUNT ranges from 0.0 to 1.0."
  (let* ((rgb1 (color-name-to-rgb original-color))
         (rgb2 (color-name-to-rgb target-color))
         (interpolated
          (cl-mapcar
           (lambda (a b)
             (+ a (* amount (- b a))))
           rgb1 rgb2)))
    (apply #'format "#%02x%02x%02x"
           (mapcar
            (lambda (component)
              (round (* component 255)))
            interpolated))))

(defun guava-themes--add-offsets-to-hex (hex red green blue)
  "Add RED, GREEN and BLUE offsets to HEX color.
HEX is a string representing a color as a hexadecimal number.
RED, GREEN and BLUE are integers.

This function returns a new hex color as a string, after adding the offsets."
  (let* ((rgb-list (guava-themes--convert-hex-to-rgb-list hex))
         (hex-limiter (lambda (n)
                        (max 0 (min 255 n)))))
    (apply #'format "#%02x%02x%02x"
           (cl-loop for component in rgb-list
                    for offset in (list red green blue)
                    collect (funcall hex-limiter (+ component offset))))))

(defun guava-themes--convert-hex-to-rgb-list (hex &optional position)
  "Convert HEX color to a list of decimal RGB values.
HEX is a string representing a color as a hexadecimal number.
POSITION is an integer between 0 and 2.

Given the optional argument POSITION, return the `nth' element of the resulting list."
  (let* ((normalized-hex (string-remove-prefix "#" hex))
         (rgb-list (list
                    (string-to-number (substring normalized-hex 0 2) 16)
                    (string-to-number (substring normalized-hex 2 4) 16)
                    (string-to-number (substring normalized-hex 4 6) 16))))
    (if (and position (<= 0 position 2))
        (nth position rgb-list)
      rgb-list)))

(defun guava-themes--swap-rgb-components (hex rgbc1 rgbc2)
  "Swap the RGB components RGBC1 and RGBC2 of a HEX color.

Note that both RGBC1 and RGBC2 are integers between 0 and 2 that represent,
respectively, red, green, or blue."
  (let* ((rgb-list (guava-themes--convert-hex-to-rgb-list hex))
         (c1 (nth rgbc1 rgb-list))
         (c2 (nth rgbc2 rgb-list)))
    (when (and (<= 0 rgbc1 2)
               (<= 0 rgbc2 2))
      (setf (nth rgbc1 rgb-list) c2
            (nth rgbc2 rgb-list) c1))
    (apply #'format "#%02x%02x%02x" rgb-list)))



;;;###autoload
(when load-file-name
  (let* ((base (file-name-directory load-file-name))
         (dir (expand-file-name "themes/" base))
         (base-or-dir (or (and (file-directory-p dir) dir)
                          base)))
    (unless (file-equal-p base-or-dir (expand-file-name "themes/" data-directory))
      (add-to-list 'custom-theme-load-path base-or-dir))))

(provide 'guava-themes)

;; Local Variables:
;; no-byte-compile: t
;; End:

;;; guava-themes.el ends here
