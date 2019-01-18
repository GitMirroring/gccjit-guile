;; Copyright (C) 2019 Marc Nieper-Wißkirchen

;; This file is part of gccjit-Guile, Guile bindings for libgccjit.

;; This program is free software: you can redistribute it and/or modify
;; it under the terms of the GNU General Public License as published by
;; the Free Software Foundation, either version 3 of the License, or
;; (at your option) any later version.

;; This program is distributed in the hope that it will be useful,
;; but WITHOUT ANY WARRANTY; without even the implied warranty of
;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;; GNU General Public License for more details.

;; You should have received a copy of the GNU General Public License
;; along with this program.  If not, see <http://www.gnu.org/licenses/>.

(use-modules (srfi srfi-64)
	     (gccjit))

(test-begin "Guile bindings for libgccjit")

(define context (jit-make-context))
(define void-type (jit-context-type-void context))
(define object (jit-type->object void-type))

(test-assert (jit-object-debug-string object))

(test-end)
