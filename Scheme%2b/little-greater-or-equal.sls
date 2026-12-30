;; Translated from Scheme+ for Sagittarius (little-greater-or-equal.sls) for Mosh.



(library (Scheme+ little-greater-or-equal)

  (export
	≤
	≥)

  (import
	(only (rnrs)
	      <= >= define ... _)
	(Scheme+ mosh-compat))


  

  ;; {3 ≤ 4}
  ;; #t

  ;; {3 ≤ 4 ≤ 5}
  ;; #t
  (define ≤ <=)

  (define ≥ >=)

) ; end library
