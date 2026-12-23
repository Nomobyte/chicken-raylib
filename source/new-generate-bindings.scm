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


(define (transform-function-name c-name) (string->kebab-case c-name 'title-case))
(define (transform-struct-name c-name) (string->kebab-case c-name 'title-case))
(define (transform-field-name c-name) (string->kebab-case c-name 'camel-case))


;;; Generators


(define (transform-function f)
  (define (param-type param)
    (second (assq 'type param)))

  (define c-name (second (assq 'name f)))
  (define return-type (second (assq 'return-type f)))
  (define params (cdr (or (assq 'params f) '(params))))
  (define param-types (map param-type params))

  (define scheme-name (string->symbol (transform-function-name c-name)))
  (define new-return-type (transform-type* return-type 'return))
  (define new-param-types (map (cut transform-type* <> 'argument) param-types))

  `(define ,scheme-name
     (foreign-lambda ,new-return-type ,c-name ,@new-param-types)))


;;; Specification


(define (parse-specification filename)
  (with-input-from-file filename read))

(define (specification-structs specification)
  (cdr (assq 'structs specification)))

(define (specification-functions specification)
  (cdr (assq 'functions specification)))


;;; Example


(define specification (parse-specification "../specs/raylib_api.sexpr"))

(pp (map transform-function (specification-functions specification)))
(pp special-type-definitions)
(pp (struct-type-definition "Camera"))

