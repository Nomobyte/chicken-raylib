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

#|
(define (transform-struct struct)
  (define c-name (second (assq 'name struct)))
  (define scheme-name (string->symbol (transform-struct-name c-name)))
  (define fields (cdr (assq 'fields struct)))
  (define transformed-fields (map transform-param fields))
  (define (field-c-name field) (second (assq 'name field)))
  (define (field-type transformed-field) (first transformed-field))
  (define (field-body transformed-field) (second transformed-field))
  (define (make-field-accessor field transformed-field)
    `(define ,(symbol-append scheme-name '- (string->symbol (transform-field-name (field-c-name field))))
       (getter-with-setter
         ;; TODO: add implementation here
         ;; TODO: use code from transform-function to handle all the special return logic and param type stuff
         )))
  `(begin
     ;; define constructor
     (define ,(symbol-append 'make- scheme-name)
       (foreign-lambda*
         void
         ,(map field-type transformed-fields)
         ,(string-append
            (sprintf "~A * tmp = (~A *) C_malloc(sizeof(~A));\n" c-name c-name c-name)
            (apply
              string-append
              (map
                (cut sprintf "tmp->~A = ~A;\n" <> <>)
                (map field-c-name fields)
                (map field-body transformed-fields)))
            "return(tmp);")))
     ;; define field accessors
     ,@(map make-field-accessor fields transformed-fields))
  )
|#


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

