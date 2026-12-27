(import chicken.format
        chicken.irregex
        chicken.pretty-print
        chicken.string
        chicken.process-context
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
  (define new-return-type (transform-return-type (transform-type return-type)))
  (define new-param-types (map (o transform-argument-type transform-type) param-types))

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
  (define transformed-types (map transform-type field-types))
  (define transformed-types-as-args (map transform-argument-type transformed-types))
  (define transformed-types-as-returns (map transform-return-type transformed-types))
  (define transformed-names (map transform-field-name field-names))

  (define (struct-accessor-name transformed-name)
    (symbol-append scheme-name '- transformed-name))
  (define (vectorized-struct)
    (define-values (vector-type vector-length) (vectorize transformed-types-as-args))
    (define struct-constructor
      `(define (,struct-constructor-name ,@transformed-names)
         (,vector-type ,@transformed-names)))

    (define (struct-accessor transformed-name)
      (define index (list-index (cut eq? transformed-name <>) transformed-names))
      `(define ,(struct-accessor-name transformed-name)
         (getter-with-setter
           (lambda (vec)
             (,(vector-type-ref vector-type) vec ,index))
           (lambda (vec ,transformed-name)
             (,(vector-type-set vector-type) vec ,index ,transformed-name)))))
    (define struct-accessors
      (map struct-accessor transformed-names))

    `(begin
       ,(vector-type-definition c-name vector-type vector-length)
       ,struct-constructor
       ,@struct-accessors))

  (define (struct-setter field-name transformed-type arg-name)
    (if (c-array-type? transformed-type)
      (sprintf "memcpy(_tmp->~A, ~A, sizeof(_tmp->~A));" field-name arg-name field-name)
      (sprintf "_tmp->~A = ~A;" field-name arg-name)))

  (define (general-struct)
    (define struct-constructor
      (let ((struct-constructor-arguments (map list transformed-types-as-args (map string->symbol field-names))))
        `(define ,struct-constructor-name
           (foreign-lambda* ,scheme-name ,struct-constructor-arguments
             ,(sprintf "~A _tmpp = { 0 };\n~A * _tmp = &_tmpp;\n~A\nC_return(_tmpp);"
                       c-name
                       c-name
                       (apply
                         string-append
                         (map struct-setter field-names transformed-types field-names)))))))
    (define (struct-accessor field-name transformed-type transformed-type-as-arg transformed-type-as-return transformed-name)
      `(define ,(struct-accessor-name transformed-name)
         (getter-with-setter
           (foreign-lambda* ,transformed-type-as-return ((,scheme-name _tmp))
             ,(sprintf "~%C_return(_tmp.~A);"
                field-name))
           (lambda (s v)
             ((foreign-lambda* void (((c-pointer ,scheme-name) _tmp) (,transformed-type-as-arg _value))
                               ,(struct-setter field-name transformed-type "_value"))
              (make-locative s) v)))))

    (define struct-accessors
      (map struct-accessor field-names transformed-types transformed-types-as-args transformed-types-as-returns transformed-names))

    `(begin
       ,(struct-type-definition c-name)
       ,struct-constructor
       ,@struct-accessors))



  (if (vectorizable? transformed-types-as-args)
    (vectorized-struct)
    (general-struct)))

(define (transform-alias a)
  (define c-name (second (assq 'name a)))
  (define c-type (second (assq 'type a)))

  `(define-foreign-type ,(transform-struct-name c-name)
     ,(transform-type c-type)))

(define (transform-enum e)
  (define value-list (cdr (assq 'values e)))
  (define (transform-value v)
    (define c-name (second (assq 'name v)))
    (define value (second (assq 'value v)))
    `(define ,(string->symbol c-name) ,value))
  `(begin
     ,@(map transform-value value-list)))


;;; Specification


(define (parse-specification filename)
  (with-input-from-file filename read))

(define (specification-listing specification name)
  (cdr (assq name specification)))


;;; Example


(define specification (parse-specification (first (command-line-arguments))))
(define functions (specification-listing specification 'functions))
(define structs (specification-listing specification 'structs))
(define aliases (specification-listing specification 'aliases))
(define enums (specification-listing specification 'enums))

(define blacklist
  '("TextFormat"
    "TraceLog"
    "SetTraceLogCallback"
    "SetLoadFileDataCallback"
    "SetSaveFileDataCallback"
    "SetLoadFileTextCallback"
    "SetSaveFileTextCallback"
    "SetAudioStreamCallback"
    "AttachAudioStreamProcessor"
    "DetachAudioStreamProcessor"
    "AttachAudioMixedProcessor"
    "DetachAudioMixedProcessor"
    "AudioStream"
    "Bool"))

(define blacklisted?
  (o (cut member <> blacklist) second (cut assq 'name <>)))

(for-each (o pp transform-enum) (remove blacklisted? enums))
(for-each (o pp transform-alias) (remove blacklisted? aliases))
(for-each (o pp transform-struct) (remove blacklisted? structs))
(for-each (o pp transform-function) (remove blacklisted? functions))
