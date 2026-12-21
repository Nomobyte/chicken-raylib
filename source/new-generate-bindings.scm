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


;;; Generators


;; The function returns the form: ((type name) body).
(define (transform-param param)
  (define type (second (assq 'type param)))
  (define name (second (assq 'name param)))
  (define special-type (assoc type special-types string=?))
  (if special-type
    (list (list (second special-type) (string->symbol name)) (sprintf "*((~A*)~A)" type name))
    (list (list (transform-param-type (transform-type type)) (string->symbol name)) name)))

(define (transform-function f)
  (define (make-default-body c-name return-type transformed-params)
    `(foreign-lambda*
       ,(transform-type return-type)
       ,(map first transformed-params)
       ,(sprintf "~A(~A);" c-name (string-intersperse (map second transformed-params) ", "))))
  (define (make-special-body c-name special-return-type transformed-params)
    `(lambda ,(map car transformed-params)
       (let ((out (,(symbol-append 'make- (second special-return-type)) ,(third special-return-type))))
         ((foreign-lambda*
            void
            ,(cons (list (second special-return-type) 'out) (map first transformed-params))
            ,(sprintf "*((~A*)out) = ~A(~A);"
                     (first special-return-type)
                     c-name
                     (string-intersperse (map second transformed-params) ", ")))
          ,(cons 'out (map car transformed-params))))))

  (define c-name (first (cdr (assq 'name f))))
  (define return-type (first (cdr (assq 'return-type f))))
  (define params (cdr (or (assq 'params f) '(params))))
  (define transformed-params (map transform-param params))

  (define special-return-type (assoc return-type special-types string=?))
  (define scheme-name (string->symbol (transform-function-name c-name)))

  (define function-body
    (if special-return-type
      (make-special-body c-name special-return-type transformed-params)
      (make-default-body c-name return-type transformed-params)))

  `(define ,scheme-name ,function-body))


;;; Specification


(define (parse-specification filename)
  (with-input-from-file filename read))

(define (specification-functions specification)
  (cdr (assq 'functions specification)))


;;; Example


(define specification (parse-specification "../specs/raylib_api.sexpr"))

(pp (map transform-function (specification-functions specification)))

