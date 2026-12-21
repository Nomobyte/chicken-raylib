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
