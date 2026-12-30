;; mosh-differences.scm : the known differences of Mosh in the tests of Scheme+ (with Racket , the reference)
;; Each entry is (reason form expected actual) , the texts that (tests rackunit) writes for a failed check. A failed check
;; equal to an entry is counted as a known difference of Mosh , not as a failure ; a check that fails with another
;; value is a failure.
;; This file is part of Scheme+ for Mosh

;; (/ x 0) , x a flonum , 0 the exact zero : Racket raises exn:fail:contract:divide-by-zero , Mosh returns an infinity
;; or a NaN (as (/ 1.5 0.)) , with and without annotation : the check-exn of the test fails
(no-divide-by-zero-error
 "((λ () (p46-divide-on x i)))"
 "an-error"
 "no-error")

;; an exact integer given for a variable declared flonum? : the annotated code uses the generic * of Mosh (fl* is 2 to 3
;; times slower) , that accepts it : no error (as in Guile , Gauche and s7)
(generic-operations
 "((lambda () (twice-on 2)))"
 "an-error"
 "no-error")
(generic-operations
 "((lambda () (p12-f1 2)))"
 "an-error"
 "no-error")
(generic-operations
 "((lambda () (p35-f 1 3 -4)))"
 "an-error"
 "no-error")

;; fx+ of R6RS takes two arguments (fx+ of Racket and of Chez takes any number) : the test applies fx+ to a list of four numbers ,
;; in the user code
(fx+-two-arguments
 "(fx* (apply fx+ (list 1 2 3 4)) 2)"
 "20"
 "(error (\"wrong number of arguments (required 2, got 4)\" (1 2 3 4)))")

;; (min 1.5 -3) : -3 in Mosh 0.2.9-rc1 (a defect : -3.0 in R6RS , R7RS and Racket) ; the test compares the annotated code , that
;; gives -3.0 , with the code without annotation , that calls min
(min-not-inexact
 "(p46-on x i)"
 "(-4.5 -4.5 1.5 -1.5 4.5 4.5 2.0 -3 -3 #f #t #f #t #f -3.5 5.5)"
 "(-4.5 -4.5 1.5 -1.5 4.5 4.5 2.0 -3.0 -3.0 #f #t #f #t #f -3.5 5.5)")
(min-not-inexact
 "(p46-on x i)"
 "(-9.007199254740994e15 -9.007199254740994e15 9.00719925474099e15 -9.00719925474099e15 1.3510798882111488e16 1.3510798882111488e16 6.004799503160661e15 -9007199254740993 -9007199254740993 #f #t #f #t #f -9.007199254740992e15 1.3510798882111488e16)"
 "(-9.007199254740994e15 -9.007199254740994e15 9.00719925474099e15 -9.00719925474099e15 1.3510798882111488e16 1.3510798882111488e16 6.004799503160661e15 -9.007199254740992e15 -9.007199254740992e15 #f #t #f #t #f -9.007199254740992e15 1.3510798882111488e16)")
(min-not-inexact
 "(p46-on x i)"
 "(3.0 3.0 3.0 -3.0 0.0 0.0 0.0 0 0 #f #t #f #t #f 4.0 1.0)"
 "(3.0 3.0 3.0 -3.0 0.0 0.0 0.0 0.0 0.0 #f #t #f #t #f 4.0 1.0)")
(min-not-inexact
 "(p46-on x i)"
 "(4.0 4.0 2.0 -2.0 3.0 3.0 0.3333333333333333 1 1 #f #t #f #t #f 5.0 4.0)"
 "(4.0 4.0 2.0 -2.0 3.0 3.0 0.3333333333333333 1.0 1.0 #f #t #f #t #f 5.0 4.0)")
(min-not-inexact
 "(p46-on x i)"
 "(0.0 0.0 6.0 -6.0 -9.0 -9.0 -1.0 -3 -3 #f #t #f #t #f 1.0 -8.0)"
 "(0.0 0.0 6.0 -6.0 -9.0 -9.0 -1.0 -3.0 -3.0 #f #t #f #t #f 1.0 -8.0)")
(min-not-inexact
 "(p46-on x i)"
 "(-9.007199254740989e15 -9.007199254740989e15 9.007199254740996e15 -9.007199254740996e15 -2.7021597764222976e16 -2.7021597764222976e16 -3.0023997515803305e15 -9007199254740993 -9007199254740993 #f #t #f #t #f -9.007199254740988e15 -2.7021597764222976e16)"
 "(-9.007199254740989e15 -9.007199254740989e15 9.007199254740996e15 -9.007199254740996e15 -2.7021597764222976e16 -2.7021597764222976e16 -3.0023997515803305e15 -9.007199254740992e15 -9.007199254740992e15 #f #t #f #t #f -9.007199254740988e15 -2.7021597764222976e16)")
(min-not-inexact
 "(p46-on x i)"
 "(0.0 0.0 0.0 0.0 0.0 0.0 +nan.0 0.0 0 #f #t #t #f #t 1.0 1.0)"
 "(0.0 0.0 0.0 0.0 0.0 0.0 +nan.0 0.0 0.0 #f #t #t #f #t 1.0 1.0)")
(min-not-inexact
 "(p46-on x i)"
 "(-3.0 -3.0 3.0 -3.0 -0.0 -0.0 -inf.0 -3 -3 #f #t #f #t #f -2.0 1.0)"
 "(-3.0 -3.0 3.0 -3.0 -0.0 -0.0 -inf.0 -3.0 -3.0 #f #t #f #t #f -2.0 1.0)")
(min-not-inexact
 "(p46-on x i)"
 "(-9.007199254740992e15 -9.007199254740992e15 9.007199254740992e15 -9.007199254740992e15 -0.0 -0.0 -inf.0 -9007199254740993 -9007199254740993 #f #t #f #t #f -9.007199254740991e15 1.0)"
 "(-9.007199254740992e15 -9.007199254740992e15 9.007199254740992e15 -9.007199254740992e15 -0.0 -0.0 -inf.0 -9.007199254740992e15 -9.007199254740992e15 #f #t #f #t #f -9.007199254740991e15 1.0)")
(min-not-inexact
 "(p46-on x i)"
 "(0.0 0.0 -0.0 0.0 -0.0 -0.0 +nan.0 -0.0 0 #f #t #t #f #t 1.0 1.0)"
 "(0.0 0.0 -0.0 0.0 -0.0 -0.0 +nan.0 -0.0 0.0 #f #t #t #f #t 1.0 1.0)")
(min-not-inexact
 "(p46-on x i)"
 "(-3.0 -3.0 3.0 -3.0 0.0 0.0 +inf.0 -3 -3 #f #t #f #t #f -2.0 1.0)"
 "(-3.0 -3.0 3.0 -3.0 0.0 0.0 +inf.0 -3.0 -3.0 #f #t #f #t #f -2.0 1.0)")
(min-not-inexact
 "(p46-on x i)"
 "(-9.007199254740992e15 -9.007199254740992e15 9.007199254740992e15 -9.007199254740992e15 0.0 0.0 +inf.0 -9007199254740993 -9007199254740993 #f #t #f #t #f -9.007199254740991e15 1.0)"
 "(-9.007199254740992e15 -9.007199254740992e15 9.007199254740992e15 -9.007199254740992e15 0.0 0.0 +inf.0 -9.007199254740992e15 -9.007199254740992e15 #f #t #f #t #f -9.007199254740991e15 1.0)")
(min-not-inexact
 "(p46-on x i)"
 "(+inf.0 +inf.0 +inf.0 -inf.0 +nan.0 +nan.0 0.0 0 0 #f #t #f #t #f +inf.0 +nan.0)"
 "(+inf.0 +inf.0 +inf.0 -inf.0 +nan.0 +nan.0 0.0 0.0 0.0 #f #t #f #t #f +inf.0 +nan.0)")
(min-not-inexact
 "(p46-on x i)"
 "(+inf.0 +inf.0 +inf.0 -inf.0 +inf.0 +inf.0 0.0 1 1 #f #t #f #t #f +inf.0 +inf.0)"
 "(+inf.0 +inf.0 +inf.0 -inf.0 +inf.0 +inf.0 0.0 1.0 1.0 #f #t #f #t #f +inf.0 +inf.0)")
(min-not-inexact
 "(p46-on x i)"
 "(+inf.0 +inf.0 +inf.0 -inf.0 -inf.0 -inf.0 -0.0 -3 -3 #f #t #f #t #f +inf.0 -inf.0)"
 "(+inf.0 +inf.0 +inf.0 -inf.0 -inf.0 -inf.0 -0.0 -3.0 -3.0 #f #t #f #t #f +inf.0 -inf.0)")
(min-not-inexact
 "(p46-on x i)"
 "(+inf.0 +inf.0 +inf.0 -inf.0 +inf.0 +inf.0 0.0 9007199254740993 9007199254740993 #f #t #f #t #f +inf.0 +inf.0)"
 "(+inf.0 +inf.0 +inf.0 -inf.0 +inf.0 +inf.0 0.0 9.007199254740992e15 9.007199254740992e15 #f #t #f #t #f +inf.0 +inf.0)")
(min-not-inexact
 "(p46-on x i)"
 "(+inf.0 +inf.0 +inf.0 -inf.0 -inf.0 -inf.0 -0.0 -9007199254740993 -9007199254740993 #f #t #f #t #f +inf.0 -inf.0)"
 "(+inf.0 +inf.0 +inf.0 -inf.0 -inf.0 -inf.0 -0.0 -9.007199254740992e15 -9.007199254740992e15 #f #t #f #t #f +inf.0 -inf.0)")
(min-not-inexact
 "(p46-on x i)"
 "(9.007199254740992e15 9.007199254740992e15 9.007199254740992e15 -9.007199254740992e15 0.0 0.0 0.0 0 0 #f #t #f #t #f 9.007199254740992e15 1.0)"
 "(9.007199254740992e15 9.007199254740992e15 9.007199254740992e15 -9.007199254740992e15 0.0 0.0 0.0 0.0 0.0 #f #t #f #t #f 9.007199254740992e15 1.0)")
(min-not-inexact
 "(p46-on x i)"
 "(9.007199254740992e15 9.007199254740992e15 9.007199254740991e15 -9.007199254740991e15 9.007199254740992e15 9.007199254740992e15 1.1102230246251565e-16 1 1 #f #t #f #t #f 9.007199254740992e15 9.007199254740992e15)"
 "(9.007199254740992e15 9.007199254740992e15 9.007199254740991e15 -9.007199254740991e15 9.007199254740992e15 9.007199254740992e15 1.1102230246251565e-16 1.0 1.0 #f #t #f #t #f 9.007199254740992e15 9.007199254740992e15)")
(min-not-inexact
 "(p46-on x i)"
 "(9.007199254740989e15 9.007199254740989e15 9.007199254740996e15 -9.007199254740996e15 -2.7021597764222976e16 -2.7021597764222976e16 -3.3306690738754696e-16 -3 -3 #f #t #f #t #f 9.00719925474099e15 -2.7021597764222976e16)"
 "(9.007199254740989e15 9.007199254740989e15 9.007199254740996e15 -9.007199254740996e15 -2.7021597764222976e16 -2.7021597764222976e16 -3.3306690738754696e-16 -3.0 -3.0 #f #t #f #t #f 9.00719925474099e15 -2.7021597764222976e16)")
(min-not-inexact
 "(p46-on x i)"
 "(0.0 0.0 1.8014398509481984e16 -1.8014398509481984e16 -8.112963841460668e31 -8.112963841460668e31 -1.0 -9007199254740993 -9007199254740993 #f #t #f #t #f 1.0 -8.112963841460668e31)"
 "(0.0 0.0 1.8014398509481984e16 -1.8014398509481984e16 -8.112963841460668e31 -8.112963841460668e31 -1.0 -9.007199254740992e15 -9.007199254740992e15 #f #t #f #t #f 1.0 -8.112963841460668e31)")
