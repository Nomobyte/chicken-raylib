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


;;; Generators


(define (transform-function f)
  (define (param-type param)
    (second (assq 'type param)))

  (define c-name (second (assq 'name f)))
  (define return-type (second (assq 'return-type f)))
  (define params (cdr (or (assq 'params f) '(params))))
  (define param-types (map param-type params))

  (define scheme-name (transform-function-name c-name))
  (define new-return-type (transform-type* return-type 'return))
  (define new-param-types (map (cut transform-type* <> 'argument) param-types))

  `(define ,scheme-name
     (foreign-lambda ,new-return-type ,c-name ,@new-param-types)))

(define (transform-struct s)
  (define (field-type field)
    (second (assq 'type field)))
  (define (field-name field)
    (second (assq 'name field)))

  (define c-name (second (assq 'name s)))
  (define fields (cdr (assq 'fields s)))
  (define field-types (map field-type fields))
  (define field-names (map field-name fields))

  (define scheme-name (transform-struct-name c-name))
  (define struct-constructor-name (symbol-append 'make- scheme-name))
  (define transformed-types (map (cut transform-type* <> 'argument) field-types))
  (define transformed-names (map transform-field-name field-names))

  (define (struct-accessor-name transformed-name)
    (symbol-append scheme-name '- transformed-name))
  (define (vectorized-struct)
    (define-values (vector-type vector-length) (vectorize transformed-types))
    (define struct-constructor
      `(define (,struct-constructor-name ,@transformed-names)
         (,vector-type ,@transformed-names)))

    (define (struct-accessor transformed-name)
      (define index (list-index (cut eq? transformed-name <>) transformed-names))
      `(define ,(struct-accessor-name transformed-name)
         (getter-with-setter
           (lambda (,scheme-name)
             (,(vector-type-ref vector-type) ,scheme-name ,index))
           (lambda (,scheme-name ,transformed-name)
             (,(vector-type-set vector-type) ,scheme-name ,index ,transformed-name)))))
    (define struct-accessors
      (map struct-accessor transformed-names))

    `(begin
       ,(vector-type-definition c-name vector-type vector-length)
       ,struct-constructor
       ,@struct-accessors))

  (define (general-struct)
    (define struct-constructor
      (let ((struct-constructor-arguments (map list transformed-types field-names)))
        `(define ,struct-constructor-name
           (foreign-lambda* ,scheme-name ,struct-constructor-arguments
             ,(sprintf "~A _tmp = { ~A };~%C_return(_tmp);"
                       c-name
                       (string-intersperse field-names ", "))))))
    (define (struct-accessor field-type field-name transformed-type transformed-name)
      `(define ,(struct-accessor-name transformed-name)
         (getter-with-setter
           (foreign-lambda* ,transformed-type ((,scheme-name _tmp))
             ,(sprintf "~A _value = _tmp->~A;~%C_return(_value);"
                field-type field-name))
           (foreign-lambda* void ((,scheme-name _tmp) (,transformed-type _value))
             ,(sprintf "_tmp->~A = _value;"
                field-name)))))

    (define struct-accessors
      (map struct-accessor field-types field-names transformed-types transformed-names))

    `(begin
       ,(struct-type-definition c-name)
       ,struct-constructor
       ,@struct-accessors))



  (if (vectorizable? transformed-types)
    (vectorized-struct)
    (general-struct)))



;;; Specification


(define (parse-specification filename)
  (with-input-from-file filename read))

(define (specification-structs specification)
  (cdr (assq 'structs specification)))

(define (specification-functions specification)
  (cdr (assq 'functions specification)))


;;; Example


(define specification (parse-specification "../specs/raylib_api.sexpr"))
(define functions (specification-functions specification))
(define structs (specification-structs specification))

(pp (map transform-struct structs))
