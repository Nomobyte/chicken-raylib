(import (prefix comparse comparse:)
        (chicken.format)
        )


;;; Structs


;; (struct-name vector-type vector-length)
(define special-types
  '(("Vector2" f32vector 2)
    ("Vector3" f32vector 3)
    ("Vector4" f32vector 4)
    ("Quaternion" f32vector 4)
    ("Matrix" f32vector 16)
    ("Color" u8vector 4)
    ("Rectangle" f32vector 4)))

(define (vector-type-definition struct-name vector-type vector-length)
  (define constructor (list (symbol-append 'make- vector-type) vector-length))
  (define struct-type `(struct (,struct-name)))

  (define vector-return-convert
    `(lambda (s)
       (let ((out ,constructor))
         ((foreign-lambda* void ((,vector-type out) (,struct-type s))
            ,(sprintf "*((~A*) out) = s;" struct-name))
          out s)
         out)))

  (define vector-argument-convert
    `(foreign-lambda* ,struct-type ((,vector-type v))
       ,(sprintf "C_return(*((~A*) v));" struct-name)))

  `(define-foreign-type ,(string->symbol struct-name)
     ,struct-type
     ,vector-argument-convert
     ,vector-return-convert))

(define (struct-type-definition struct-name)
  (define struct-type `(struct (,struct-name)))
  (define struct-pointer-type `(c-pointer (struct (,struct-name))))

  (define argument-convert
    `(foreign-lambda* ,struct-type ((,struct-pointer-type s))
       ,(sprintf "C_return(*s);")))

  (define return-convert
    `(foreign-lambda ,struct-pointer-type ((,struct-type s))
       ,(sprintf "struct ~A *tmp = C_malloc(sizeof(~A));~%*tmp = s;~%C_return(tmp);"
                 struct-name
                 struct-name)))

  `(define-foreign-type ,(string->symbol struct-name)
     ,struct-pointer-type
     ,argument-convert
     ,return-convert))

(define special-type-definitions
  (map (cut apply vector-type-definition <>) special-types))

(define (struct-type? transformed-type)
  (and (list? transformed-type)
       (eq? (car transformed-type) 'struct)))

(define (special-type? type)
  (assoc type special-types string=?))


;;; Ordinary types


(define (transform-type type)
  (define types
    '(("char" char)
      ("short" short)
      ("int" integer)
      ("int32_t" integer32)
      ("int64_t" integer64)
      ("long" long)
      ("unsigned char" unsigned-char)
      ("unsigned short" unsigned-short)
      ("unsigned int" unsigned-integer)
      ("unsigned int32_t" unsigned-integer32)
      ("unsigned int64_t" unsigned-integer64)
      ("unsigned long" unsigned-long)
      ("bool" bool)
      ("float" float)
      ("double complex" complex)
      ("double" double)
      ("void" void)))

  (define (token-parser tokens) (comparse:any-of (map comparse:char-seq tokens)))
  (define primitive-type
    (comparse:lift
      (o second (cut assoc <> types))
      (token-parser (map first types))))
  (define struct-type
    (comparse:lift
      (cut list 'struct <>)
      (comparse:char-seq-match "[A-Z][a-zA-Z0-9]*")))
  (define base-type (comparse:any-of primitive-type struct-type))
  (define compound-type
    (comparse:lift
      (lambda (x)
        (define out (second x))

        ;; Wrap N c-pointer tags.
        (when (third x)
          (for-each (lambda (_) (set! out (list 'c-pointer out))) (third x)))

        ;; Maybe wrap a c-array tag
        (when (fourth x) (set! out (list 'c-array out)))

        ;; Maybe wrap a const tag (I don't think we need it)
        ;(when (first x) (set! out (list 'const out)))

        out)
      (comparse:sequence
        (comparse:maybe (comparse:char-seq "const "))
        base-type
        (comparse:maybe
          (comparse:preceded-by
            (comparse:char-seq " ")
            (comparse:one-or-more (comparse:char-seq "*"))))
        (comparse:maybe
          (comparse:char-seq-match "\\[[0-9]*\\]"))
        comparse:end-of-input)))
  (or (comparse:parse compound-type type) (string-append "UNHANDLED TYPE: " type)))


;;; Other

;; Second pass for argument types.
(define (transform-argument-type type)
  (define found
    (assoc type
           '(((c-pointer char) c-string)
             ((c-pointer integer) s32vector)
             ((c-pointer unsigned-integer) u32vector)
             ((c-pointer float) f32vector))))
  (if found
    (second found)
    type))

;; Second pass for return types.
(define (transform-return-type type)
  (define found
    (assoc type
           '(
             ;; this is the only one so far
             ((c-pointer char) c-string)
             )))
  (if found
    (second found)
    type))

(define (transform-type* type position)
  (define transformed (transform-type type))

  (cond ((special-type? type) (string->symbol type))
        ((struct-type? transformed) (string->symbol type))
        (else
          ((case position
             ((return) transform-return-type)
             ((argument) transform-argument-type)
             (else (error 'transform-type* "Invalid type position" position)))
           transformed))))
