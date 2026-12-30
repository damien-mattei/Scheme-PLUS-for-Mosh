;; Translated from Scheme+ for Sagittarius (modulo.sls) for Mosh.



(library (Scheme+ modulo)

  (export
	%
	orig-%)

  (import
	(only (rnrs)
	      define ... _)
	(only (rnrs r5rs) modulo)
	(Scheme+ mosh-compat))


  


  (define % modulo)
  (define orig-% modulo)
  




 ;  end library

) ; end library
