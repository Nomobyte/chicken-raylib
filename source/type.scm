(import (prefix comparse comparse:)
        chicken.format
        srfi-1
        )

(include "rename.scm")


;;; Structs


(define (vector-type-constructor vector-type vector-length)
  (list (symbol-append 'make- vector-type) vector-length))

(define (vector-type-ref vector-type)
  (symbol-append vector-type '-ref))

(define (vector-type-set vector-type)
  (symbol-append vector-type '-set!))

(define (vector-type-definition struct-name vector-type vector-length)
  (define constructor (vector-type-constructor vector-type vector-length))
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

  `(define-foreign-type ,(transform-struct-name struct-name)
     ,struct-type
     ,vector-argument-convert
     ,vector-return-convert))

(define (struct-type-definition struct-name)
  (define struct-type `(struct (,struct-name)))
  (define struct-pointer-type `(c-pointer (struct (,struct-name))))

  `(define-foreign-type ,(transform-struct-name struct-name)
     ,struct-type))

(define (struct-type? transformed-type)
  (and (list? transformed-type)
       (eq? (car transformed-type) 'struct)))

(define (c-array-type? transformed-type)
  (and (list? transformed-type)
       (eq? (car transformed-type) 'c-array)))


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
      ;; e.g. outputs (struct (Vector2)), using typedef notation
      (o (cut list 'struct <>) list)
      (comparse:char-seq-match "[A-Z][a-zA-Z0-9]*")))
  (define base-type (comparse:any-of primitive-type struct-type))
  (define compound-type
    (comparse:lift
      (lambda (x)
        (define out (second x))
        ;; Wrap N c-pointer tags
        (when (third x)
          (for-each (lambda (_) (set! out (list 'c-pointer out))) (third x)))
        ;; Maybe wrap a c-array tag for an array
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

(define vector-types
  '((char . s8vector)
    (short . s16vector)
    (integer . s16vector)
    (integer32 . s32vector)
    (integer64 . s64vector)
    (long . s32vector)
    (unsigned-char . u8vector)
    (unsigned-short . u16vector)
    (unsigned-integer . u16vector)
    (unsigned-integer32 . u32vector)
    (unsigned-integer64 . u64vector)
    (unsigned-long . u32vector)
    (float . f32vector)
    (double . f64vector)))

(define (vectorizable? transformed-types)
  (and (assq (first transformed-types) vector-types)
       (every (cute equal? (first transformed-types) <>)
              (cdr transformed-types))))

(define (vectorize transformed-types)
  (define vector-type (cdr (assq (car transformed-types) vector-types)))
  (values vector-type (length transformed-types)))


;;; Other


;; Second pass for argument types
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

;; Second pass for return types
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

;; decay arrays to pointer (c-array isnt a real chicken.foreign type specifier)
(define (c-array->c-pointer t)
  (if (and (list? t) (eq? (first t) 'c-array))
    (list 'c-pointer (second t))
    t))

(define (transform-type* type position)
  (define transformed (c-array->c-pointer (transform-type type)))

  (cond ((struct-type? transformed) (transform-struct-name type))
        (else
          ((case position
             ((return) transform-return-type)
             ((argument) transform-argument-type)
             (else (error 'transform-type* "Invalid type position" position)))
           transformed))))
