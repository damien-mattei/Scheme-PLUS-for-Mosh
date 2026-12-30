;; Translated from Scheme+ for Sagittarius (sagittarius-names.sls) for Mosh.
;; mosh-names.sls
;; Mosh version (Mosh 0.2.9-rc1)
;; The libraries of Scheme+ for Mosh are translated from Scheme+ for Chez Scheme. This library gives them the names of
;; Chez Scheme they use and that Mosh does not have (the other names of Chez come from (rnrs) and the
;; libraries of R7RS) :
;;
;; - the comparisons of Chez on flonums and fixnums , fl< ... fx>= : the names of R6RS , fl<? ... fx>=? ;
;; - the eq hashtables of Chez : the hashtables of R6RS (Mosh has no weak table : make-weak-eq-hashtable is an eq table) ;
;; - fxquotient , fxremainder , fxmodulo and fxabs of Chez , on fixnums ;
;; - add1 , sub1 , andmap , ormap , iota , last-pair , list-head , list* and rec of Chez ;
;; - format , fprintf and display-condition of Chez (format knows ~a , ~s , ~% and ~~) ;
;; - getenv and command-line-arguments of Chez , gensym? .
;;
;; This file is part of Scheme+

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

(library (Scheme+ mosh-names)

  (export fl< fl<= fl= fl> fl>= fx< fx<= fx= fx> fx>=
	  eq-hashtable-ref eq-hashtable-set! make-weak-eq-hashtable
	  (rename (quotient fxquotient) (remainder fxremainder) (modulo fxmodulo) (abs fxabs))
	  add1 sub1 andmap ormap iota last-pair list-head list* rec
	  format fprintf display-condition
	  getenv command-line-arguments gensym? whole-string->number
	  quote-syntax void pretty-print)

  (import (rnrs)
	  (only (rnrs r5rs) quotient remainder modulo)
	  (only (scheme process-context) get-environment-variable)
	  (rename (only (mosh pp) pp) (pp pretty-print))) ; (pp x [port]) of Mosh


;; ---------- the names of R6RS for the comparisons of Chez : the same procedures , in the operator position or as values

(define-syntax define-alias
  (syntax-rules ()
    ((_ (name r6rs-name) ...)
     (begin (define-syntax name (identifier-syntax r6rs-name)) ...))))

;; quote-syntax of Chez (and Racket) : the syntax object of the form , as syntax (#') outside a template
(define-syntax quote-syntax
  (syntax-rules ()
    ((_ form) (syntax form))))

(define-alias (fl< fl<?) (fl<= fl<=?) (fl= fl=?) (fl> fl>?) (fl>= fl>=?)
              (fx< fx<?) (fx<= fx<=?) (fx= fx=?) (fx> fx>?) (fx>= fx>=?)
              (eq-hashtable-ref hashtable-ref) (eq-hashtable-set! hashtable-set!) (make-weak-eq-hashtable make-eq-hashtable))


;; ---------- fixnums : fxquotient , fxremainder , fxmodulo , fxabs (Chez , Racket) are the generic operations of Mosh ,
;; exported under these names : a check of the types would cost more than the operation


;; ---------- lists

(define (void) (if #f #f)) ; the unspecified object of Mosh , always the same

(define (add1 x) (+ x 1))
(define (sub1 x) (- x 1))

;; andmap and ormap of Chez : the lists have the same length
(define (andmap p l . ls) (apply for-all p l ls))
(define (ormap p l . ls) (apply exists p l ls))

;; (iota n [start [step]])
(define iota
  (case-lambda
    ((n) (iota n 0 1))
    ((n start) (iota n start 1))
    ((n start step)
     (let loop ((k (- n 1)) (acc '()))
       (if (< k 0) acc (loop (- k 1) (cons (+ start (* k step)) acc)))))))

(define (last-pair l) (if (pair? (cdr l)) (last-pair (cdr l)) l))

;; the k first elements of l
(define (list-head l k) (if (= k 0) '() (cons (car l) (list-head (cdr l) (- k 1)))))

(define list* cons*)

;; (rec name expr) : expr where name is bound to its value
(define-syntax rec
  (syntax-rules ()
    ((_ name expr) (letrec ((name expr)) name))))


;; ---------- output

;; (format #f fmt arg ...) and (format fmt arg ...) give a string , (format #t fmt arg ...) writes on the current output ,
;; (format port fmt arg ...) on port ; ~a displays , ~s writes , ~% is a newline , ~~ a tilde
(define (format-to port fmt args)
  (let ((n (string-length fmt)))
    (let loop ((i 0) (args args))
      (when (< i n)
	(let ((c (string-ref fmt i)))
	  (if (and (char=? c #\~) (< (+ i 1) n))
	      (let ((d (char-downcase (string-ref fmt (+ i 1)))))
		(case d
		  ((#\a) (display (car args) port) (loop (+ i 2) (cdr args)))
		  ((#\s) (write (car args) port) (loop (+ i 2) (cdr args)))
		  ((#\%) (newline port) (loop (+ i 2) args))
		  ((#\~) (write-char #\~ port) (loop (+ i 2) args))
		  (else (assertion-violation 'format "unknown directive" (string #\~ d) fmt))))
	      (begin (write-char c port) (loop (+ i 1) args))))))))

(define (format first . rest)
  (cond ((string? first) (call-with-string-output-port (lambda (p) (format-to p first rest))))
	((not first) (call-with-string-output-port (lambda (p) (format-to p (car rest) (cdr rest)))))
	((eq? first #t) (format-to (current-output-port) (car rest) (cdr rest)))
	(else (format-to first (car rest) (cdr rest)))))

(define (fprintf port fmt . args) (format-to port fmt args))

;; (display-condition c [port]) : as Chez , « Exception in who: message with irritants i ... »
(define display-condition
  (case-lambda
    ((c) (display-condition c (current-output-port)))
    ((c port)
     (cond ((condition? c)
	    (display (if (violation? c) "Exception" "Error") port)
	    (when (and (who-condition? c) (condition-who c))
	      (display " in " port) (display (condition-who c) port))
	    (display ": " port)
	    (display (if (message-condition? c) (condition-message c) "unknown") port)
	    (when (and (irritants-condition? c) (pair? (condition-irritants c)))
	      (display " with irritants" port)
	      (for-each (lambda (i) (display " " port) (write i port)) (condition-irritants c))))
	   (else (display "Non-condition object raised: " port) (write c port))))))


;; ---------- the system

(define (getenv name) (get-environment-variable name))
(define (command-line-arguments) (cdr (command-line)))

;; a symbol made by gensym : not interned
(define (gensym? s) (and (symbol? s) (not (eq? s (string->symbol (symbol->string s))))))


;; ---------- the numbers read by the readers of Scheme+

;; is the whole text s written as a number ? string->number of Mosh 0.2.9-rc1 reads only its beginning : (string->number "2d") is 2 ,
;; and the name 2d would be read as the number 2
(define (number-text? s radix)
  (let ((n (string-length s)))
    (define (at i) (if (< i n) (char-downcase (string-ref s i)) #\nul))
    (define (sign? i) (and (memv (at i) '(#\+ #\-)) #t))
    (define (digits i) ; the index after the digits that begin at i
      (if (memv (at i) (list-head '(#\0 #\1 #\2 #\3 #\4 #\5 #\6 #\7 #\8 #\9 #\a #\b #\c #\d #\e #\f) radix)) (digits (+ i 1)) i))
    (define (exponent i)
      (if (char=? (at i) #\e)
	  (let* ((j (if (sign? (+ i 1)) (+ i 2) (+ i 1))) (k (digits j))) (and (> k j) k))
	  i))
    ;; the index after a real number that begins at i , or #f
    (define (unsigned i)
      (let ((j (digits i)))
	(cond ((and (> j i) (char=? (at j) #\/)) (let ((k (digits (+ j 1)))) (and (> k (+ j 1)) k)))
	      ((and (= radix 10) (char=? (at j) #\.)) (let ((k (digits (+ j 1)))) (and (> (- k i) 1) (exponent k))))
	      ((= j i) #f)
	      ((= radix 10) (exponent j))
	      (else j))))
    (define (real i)
      (cond ((not (sign? i)) (unsigned i))
	    ((and (<= (+ i 6) n) (member (string-downcase (substring s (+ i 1) (+ i 6))) '("inf.0" "nan.0"))) (+ i 6))
	    (else (unsigned (+ i 1)))))
    (define (imaginary? i) ; +2i , -i , at the end of the text
      (and (sign? i) (let ((j (or (real i) (+ i 1)))) (and (char=? (at j) #\i) (= (+ j 1) n)))))
    (let ((j (real 0)))
      (or (and j (= j n))
	  (imaginary? 0)
	  (and j (imaginary? j))
	  (and j (char=? (at j) #\@) (eqv? (real (+ j 1)) n))))))

(define (whole-string->number s . r) ; string->number , #f when the whole text is not a number
  (let loop ((i 0) (radix (if (null? r) 10 (car r)))) ; the prefixes #x #b ... before
    (if (and (< (+ i 1) (string-length s)) (char=? (string-ref s i) #\#))
	(case (char-downcase (string-ref s (+ i 1)))
	  ((#\x) (loop (+ i 2) 16)) ((#\d) (loop (+ i 2) 10)) ((#\o) (loop (+ i 2) 8)) ((#\b) (loop (+ i 2) 2))
	  ((#\e #\i) (loop (+ i 2) radix))
	  (else #f))
	(and (number-text? (substring s i (string-length s)) radix) (apply string->number s r)))))

) ; end library
