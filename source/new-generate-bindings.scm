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

(define (struct-type? transformed-type) (and (list? transformed-type) (eq? (car transformed-type) 'struct)))

;; The function returns the form: ((type name) body).
(define (transform-param param)
  (define type (second (assq 'type param)))
  (define name (second (assq 'name param)))
  (define special-type (assoc type special-types string=?))
  (cond
    (special-type
     ;; cast special types from their srfi-4 type to their raylib struct type
     (list (list (second special-type) (string->symbol name)) (sprintf "*((~A*)~A)" type name)))
    ((struct-type? (transform-type type))
     ;; convert struct parameters to pointers and dereference them in the body
     (list (list (list 'c-pointer (transform-type type)) (string->symbol name)) (sprintf "*~A" name)))
    (else
     ;; unmodified
     (list (list (transform-param-type (transform-type type)) (string->symbol name)) name))))

(define (transform-function f)
  (define (make-default-body c-name transformed-params)
    ;; as simple as it gets
    `(foreign-lambda*
       void
       ,(map first transformed-params)
       ,(sprintf "~A(~A);" c-name (string-intersperse (map second transformed-params) ", "))))
  (define (make-default-body-with-return c-name return-type transformed-params)
    ;; simple but with return
    `(foreign-lambda*
       ,(transform-return-type (transform-type return-type))
       ,(map first transformed-params)
       ,(sprintf "return(~A(~A));" c-name (string-intersperse (map second transformed-params) ", "))))
  (define (make-default-body-with-malloc-return c-name return-type transformed-params)
    ;; malloc memory for returning structs
    `(foreign-lambda*
       (c-pointer ,(transform-type return-type))
       ,(map first transformed-params)
       ,(sprintf "~A * tmp = (~A *) C_malloc(sizeof(~A));\n*tmp = ~A(~A));\nreturn(tmp);"
                 return-type return-type return-type
                 c-name (string-intersperse (map second transformed-params) ", "))))
  (define (make-special-body c-name special-return-type transformed-params)
    ;; allocate a srfi-4 vector and add an output parameter for a srfi-4 return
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

  (define c-name (second (assq 'name f)))
  (define return-type (second (assq 'return-type f)))
  (define params (cdr (or (assq 'params f) '(params))))
  (define transformed-params (map transform-param params))

  (define special-return-type (assoc return-type special-types string=?))
  (define scheme-name (string->symbol (transform-function-name c-name)))

  (define function-body
    (cond
      (special-return-type
       (make-special-body c-name special-return-type transformed-params))
      ((struct-type? (transform-type return-type))
       (make-default-body-with-malloc-return c-name return-type transformed-params))
      ((eq? (transform-type return-type) 'void)
       (make-default-body c-name transformed-params))
      (else
       (make-default-body-with-return c-name return-type transformed-params))))

  `(define ,scheme-name ,function-body))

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
(pp (map transform-struct (specification-structs specification)))

