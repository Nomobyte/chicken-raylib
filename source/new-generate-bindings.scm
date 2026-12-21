(import chicken.format
        chicken.irregex
        chicken.pretty-print
        chicken.string
        scheme.char
        srfi-1
        )
(include "rename.scm"
         "type.scm"
         )


;;; Wrappers


(define (transform-function-name name) (string->kebab-case name 'title-case))


;;; Generators


;; The function returns the form: ((type name) body).
(define (transform-param param)
  (define type (second (assq 'type param)))
  (define name (second (assq 'name param)))
  (define special-type (assoc type special-types string=?))
  (if special-type
    (list (list (second special-type) (string->symbol name)) (format "*((~A*)~A)" type name))
    (list (list (transform-param-type (transform-type type)) (string->symbol name)) name)))

(define (transform-function f)
  (define name (first (cdr (assoc 'name f))))
  (define return-type (first (cdr (assoc 'return-type f))))
  (define params (cdr (or (assoc 'params f) '(params))))
  (define transformed-params (map transform-param params))
  (define special-return-type (assoc return-type special-types string=?))

  (if special-return-type
    `(define ,(string->symbol (transform-function-name name))
       (lambda ,(map car transformed-params)
         (let ((out (,(symbol-append 'make- (second special-return-type)) ,(third special-return-type))))
           ((foreign-lambda*
               void
               ,(cons (list (second special-return-type) 'out) (map first transformed-params))
               ,(format "*((~A*)out) = ~A(~A);"
                        (first special-return-type)
                        name
                        (string-intersperse (map second transformed-params) ", ")))
            ,(cons 'out (map car transformed-params))))))
    `(define ,(string->symbol (transform-function-name name))
       (foreign-lambda*
         ,(transform-type return-type)
         ,(map first transformed-params)
         ,(format "~A(~A);" name (string-intersperse (map second transformed-params) ", "))))))


;;; Specification


(define (parse-specification filename)
  (with-input-from-file filename read))

(define (specification-functions specification)
  (cdr (assoc 'functions specification)))


;;; Example


(define specification (parse-specification "../specs/raylib_api.sexpr"))

(pp (map transform-function (specification-functions specification)))

