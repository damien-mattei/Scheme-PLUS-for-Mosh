;; Translated from Scheme+ for Sagittarius (int.sls) for Mosh.

(library (Scheme+ int)

  (export
	int)

  (import
	(only (rnrs)
	      define truncate ... _)
	(only (rnrs r5rs) inexact->exact)
	(Scheme+ mosh-compat))


  


;; (int -3.7)
;; -3
(define (int x)
  (inexact->exact (truncate x)))

) ; end library
