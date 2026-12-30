;; Translated from Scheme+ for Sagittarius (factorial.sls) for Mosh.

(library (Scheme+ factorial)

  (export
	!)

  (import
	(only (rnrs)
	      * - = define if ... _)
	(Scheme+ mosh-compat))

  


(define (! n)
  (if (= n 0)
      1
      (* n (! (- n 1)))))

) ; end library
