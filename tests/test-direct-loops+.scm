;; test-direct-loops+.scm : the let that the translation of the loops writes is removed for Mosh when it is useless
;; (direct-loop-arguments of SRFI-105/parser-common) , and kept when the order of the computations matters : the results must be the
;; ones of the loop as it is written , each assignment after the previous one.

;; Damien Mattei

;; Copyright 2026 Damien MATTEI

;; This program is free software: you can redistribute it and/or modify
;; it under the terms of the GNU General Public License as published by
;; the Free Software Foundation, either version 3 of the License, or
;; (at your option) any later version.

;; This program is distributed in the hope that it will be useful,
;; but WITHOUT ANY WARRANTY; without even the implied warranty of
;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;; GNU General Public License for more details.

;; You should have received a copy of the GNU General Public License
;; along with this program.  If not, see <https://www.gnu.org/licenses/>.

(import (rnrs) (Scheme+) (tests rackunit))

ANNOTATION-ON

;; removed : the new value of k is an if , the other argument is arithmetic
(define (flight k)
  (type fixnum? k)
  {len <+ 0}
  (type fixnum? len)
  (while {k ≠ 1}
    {k <- (if {fxremainder(k 2) = 0} fxquotient(k 2) {3 * k + 1})}
    {len <- len + 1})
  len)
(check-equal? (flight 27) 111)

;; removed : a call of procedure , the step h is never assigned
(define (f x) (type flonum? x) {x * x})
(define (area n)
  (type fixnum? n)
  {h <+ 0.5}
  {x <+ 0.0}
  {acc <+ 0.0}
  (type flonum? h x acc)
  (for ((<+ i 0) {i < n} {i <- i + 1})
    {acc <- acc + f(x)}
    {x <- x + h})
  {acc * h})
(check-equal? (area 5) 3.75)

;; kept : the procedure called assigns step , that the next assignment uses
(define step 1)
(define (next-and-step x) {step <- step + 1} {x + 10})
(define (with-effect n)
  (type fixnum? n)
  {a <+ 0}
  {b <+ 0}
  (for ((<+ i 0) {i < n} {i <- i + 1})
    {a <- next-and-step(a)}
    {b <- b + step})
  (list a b))
(check-equal? (with-effect 3) '(30 9)) ; 2 + 3 + 4

;; kept : the same assignment made by a macro of the program
(define gap 1)
(define-syntax wider (syntax-rules () ((_ v) (set! v (+ v 1)))))
(define (next-and-gap x) (wider gap) {x + 10})
(define (with-macro n)
  (type fixnum? n)
  {a <+ 0}
  {b <+ 0}
  (for ((<+ i 0) {i < n} {i <- i + 1})
    {a <- next-and-gap(a)}
    {b <- b + gap})
  (list a b))
(check-equal? (with-macro 3) '(30 9))

;; kept : the new value is used by the next assignment
(define (used-twice n)
  (type fixnum? n)
  {a <+ 1}
  {b <+ 0}
  (for ((<+ i 0) {i < n} {i <- i + 1})
    {a <- (if {i = 1} 5 {a + 1})}
    {b <- b + a})
  (list a b))
(check-equal? (used-twice 4) '(7 20)) ; 2 + 5 + 6 + 7

;; two calls with effects : in the order of the program
(define calls '())
(define (note name x) {calls <- cons(name calls)} x)
(define (two-calls n)
  (type fixnum? n)
  {a <+ 0}
  {b <+ 0}
  (for ((<+ i 0) {i < n} {i <- i + 1})
    {a <- note('a {a + 1})}
    {b <- note('b {b + 2})})
  (list a b))
(check-equal? (two-calls 2) '(2 4))
(check-equal? calls '(b a b a))

;; a call that changes a vector read by the next assignment
(define cells (vector 1 1 1))
(define (change x) {cells[0] <- cells[0] + 1} {x + 1})
(define (with-vector n)
  (type fixnum? n)
  {a <+ 0}
  {b <+ 0}
  (for ((<+ i 0) {i < n} {i <- i + 1})
    {a <- change(a)}
    {b <- b + vector-ref(cells 0)})
  (list a b))
(check-equal? (with-vector 3) '(3 9)) ; 2 + 3 + 4

(tests-report "test-direct-loops")
