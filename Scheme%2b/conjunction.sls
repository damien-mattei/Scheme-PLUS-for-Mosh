;; Translated from Scheme+ for Sagittarius (conjunction.sls) for Mosh.

(library (Scheme+ conjunction)

  (export
	&&)

  (import
	(only (rnrs)
	      apply define else null? ... _)
	(Scheme+ mosh-compat))

	

	(define (&& f . r)
	     
	   (cond ((null? r) f)
		 (f (apply && r))
		 (else #f)))
	



 ;  end library

) ; end library
