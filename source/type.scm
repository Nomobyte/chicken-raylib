(import (prefix comparse comparse:)
        )


(define special-types
  '(("Vector2" f32vector 2)
    ("Vector3" f32vector 3)
    ("Vector4" f32vector 4)
    ("Quaternion" f32vector 4)
    ("Matrix" f32vector 16)
    ("Color" u8vector 4)
    ("Rectangle" f32vector 4)))

(define (transform-type type)
  ;; Types that can be unsigned:
  (define types1
    '(("char" char)
      ("short" short)
      ("int" integer)
      ("int32_t" integer32)
      ("int64_t" integer64)
      ("long" long)))
  ;; The other types:
  (define types2
    '(("bool" bool)
      ("float" float)
      ("double complex" complex)
      ("double" double)
      ("void" void)))

  (define (token-parser tokens) (comparse:any-of (map comparse:char-seq tokens)))
  (define primitive-type-unsigned
    (comparse:preceded-by
      (comparse:char-seq "unsigned ")
      (comparse:lift
        (o (cut symbol-append 'unsigned- <>) second (cut assoc <> types1))
        (token-parser (map first types1)))))
  (define primitive-type-signed
    (comparse:lift
      (o second (cut assoc <> types1))
      (token-parser (map first types1))))
  (define primitive-type2
    (comparse:lift
      (o second (cut assoc <> types2))
      (token-parser (map first types2))))
  (define primitive-type (comparse:any-of primitive-type-unsigned primitive-type-signed primitive-type2))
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

        ;; Maybe wrap a const tag (I don't think we need it)
        ;(when (first x) (set! out (list 'const out)))

        out)
      (comparse:sequence
        (comparse:maybe (comparse:char-seq "const "))
        base-type
        (comparse:maybe
          (comparse:preceded-by
            (comparse:is #\space)
            (comparse:one-or-more (comparse:char-seq "*"))))
        comparse:end-of-input)))
  (or (comparse:parse compound-type type) (string-append "UNHANDLED TYPE: " type)))

;; Second pass for param types.
(define (transform-param-type type)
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
