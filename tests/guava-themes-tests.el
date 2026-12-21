;;; guava-themes-tests.el --- Tests for guava-themes -*- lexical-binding: t; -*-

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
;; Tests for `guava-themes'.
;;
;;; Code:

(require 'ert)

(when noninteractive
  (load-file (expand-file-name "guava-themes-test-visible-bell.el"
                               (file-name-directory load-file-name)))
  (load-file (expand-file-name "guava-themes-test-color-functions.el"
                               (file-name-directory load-file-name)))
  (let ((stats (ert-run-tests-batch "^guava-themes-test-")))
    (kill-emacs (ert-stats-completed-unexpected stats))))

;; End:

;;; guava-themes-tests.el ends here
