;; Translated from Scheme+ for Sagittarius (condx-for-syntax.sls) for Mosh.
;; The procedures used by the macros of (Scheme+ condx) at expansion time (meta in Chez).

(library (Scheme+ condx-for-syntax)

  (export
	named?)

  (import
	(only (rnrs)
	      and define eq? identifier? ... _)
	(only (Scheme+ mosh-datum)
	      syntax->datum)
	(Scheme+ mosh-compat))

(define (named? id name)
  (and (identifier? id) (eq? (syntax->datum id) name)))

) ; end library
