;;; guava-themes-test-color-functions.el --- Test guava-themes color functions -*- lexical-binding: t; -*-

;; Copyright (C) 2025-2026

;; Author: Geralld Borbón <geralldborbon@gmail.com>
;; Created: Dec 20, 2026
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
;; Test `guava-themes' color functions.
;;
;;; Code:

(require 'ert)
(require 'cl-lib)

(load-file "../guava-themes.el")

(ert-deftest guava-themes-test-color-functions-color-interpolation ()
  (let (
        (color-1 (guava-themes--color-interpolation "#1c1c26" "#5582d7" 0.25))
        (color-2 (guava-themes--color-interpolation "#f9fefd" "#295323" 0.25))
        (color-3 (guava-themes--color-interpolation "#a578cd" "#ebdc7d" 0.25))
        )
    (should (equal color-1 "#2a3552"))
    (should (equal color-2 "#c5d3c6"))
    (should (equal color-3 "#b691b9"))
    ))

(ert-deftest guava-themes-test-color-functions-add-offsets-to-hex ()
  (let ((color-1 (guava-themes--add-offsets-to-hex "#1c1c26" 17 92 3))
        (color-2 (guava-themes--add-offsets-to-hex "#f9fefd" 50 -67 -41))
        (color-3 (guava-themes--add-offsets-to-hex "#a578cd" -255 255 -5)))
    (should (equal color-1 "#2d7829"))
    (should (equal color-2 "#ffbbd4"))
    (should (equal color-3 "#00ffc8"))))

(ert-deftest guava-themes-test-color-functions-convert-hex-to-rgb-list ()
  (let ((color-1 (guava-themes--convert-hex-to-rgb-list "#1c1c26"))
        (color-2 (guava-themes--convert-hex-to-rgb-list "#f9fefd"))
        (color-3 (guava-themes--convert-hex-to-rgb-list "#a578cd")))
    (should (equal color-1 '(28 28 38)))
    (should (equal color-2 '(249 254 253)))
    (should (equal color-3 '(165 120 205)))))

(ert-deftest guava-themes-test-color-functions-swap-rgb-components ()
  (let ((color-1 (guava-themes--swap-rgb-components "#1c1c26" 0 2))
        (color-2 (guava-themes--swap-rgb-components "#f9fefd" 1 2))
        (color-3 (guava-themes--swap-rgb-components "#a578cd" 0 1)))
    (should (equal color-1 "#261c1c"))
    (should (equal color-2 "#f9fdfe"))
    (should (equal color-3 "#78a5cd"))))

(provide 'guava-themes-test-color-functions)

;; End:

;;; guava-themes-test-color-functions.el ends here
