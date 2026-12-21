(import chicken.pretty-print)
(import chicken.string)
(import chicken.format)
(import srfi-1)
(import (prefix comparse comparse:))

(import chicken.irregex)
(import scheme.char)

;; The function parses a string to a list of words.
(define (parse-case str string-case)
  (define title-case-regex
    (sre->irregex
      '(: (or (: (+ (or upper-case digit))) ; Acronyms (e.g. FPS and 2D).
              (: upper-case (+ (or lower-case digit)))) ; Normal words (e.g. Draw and Vector2).
          (look-ahead (or eos (: (or upper-case digit) (+ any)))))))
  (define all-caps-regex (sre->irregex `(: (+ (~ "_")))))

  (irregex-extract
    (case string-case
      ((title-case) title-case-regex)
      ((all-caps) all-caps-regex))
    str))

(define (string->kebab-case str string-case)
  (string-downcase (string-intersperse (parse-case str string-case) "-")))


(define special-types
  '(("Vector2" f32vector 2)
    ("Vector3" f32vector 3)
    ("Vector4" f32vector 4)
    ("Quaternion" f32vector 4)
    ("Matrix" f32vector 16)
    ("Color" u8vector 4)
    ("Rectangle" f32vector 4)))

(define (transform-function-name name) (string->kebab-case name 'title-case))

(define (transform-type type)
  ;; types that can be unsigned
  (define types1
    '(("char" char)
      ("short" short)
      ("int" integer)
      ("int32_t" integer32)
      ("int64_t" integer64)
      ("long" long)))
  ;; the other types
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
        ;; wrap N c-pointer tags
        (when (third x)
          (for-each (lambda (_) (set! out (list 'c-pointer out))) (third x)))
        ;; maybe wrap a const tag (i dont think we need it)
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

;; second pass for param types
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

;; returns the form: ((type name) body)
(define (transform-param param)
  (define type (second (first param)))
  (define name (second (second param)))
  (define special-type (assoc type special-types string=?))
  (if special-type
    (list (list (second special-type) (string->symbol name)) (format "*((~A*)~A)" type name))
    (list (list (transform-param-type (transform-type type)) (string->symbol name)) name)))

(define (transform-function f)
  (define name (first (cdr (assoc 'name f))))
  (define return-type (first (cdr (assoc 'return-type f))))
  (define params (cdr (or (assoc 'params f) '(params))))
  (define transformed-params (map transform-param params))
  (define special-return-type (assoc return-type special-types string=?))

  (if special-return-type
    `(define ,(string->symbol (transform-function-name name))
       (lambda ,(map car transformed-params)
         (let ((out (,(symbol-append 'make- (second special-return-type)) ,(third special-return-type))))
           ((foreign-lambda*
               void
               ,(cons (list (second special-return-type) 'out) (map first transformed-params))
               ,(format "*((~A*)out) = ~A(~A);"
                        (first special-return-type)
                        name
                        (string-intersperse (map second transformed-params) ", ")))
            ,(cons 'out (map car transformed-params))))))
    `(define ,(string->symbol (transform-function-name name))
       (foreign-lambda*
         ,(transform-type return-type)
         ,(map first transformed-params)
         ,(format "~A(~A);" name (string-intersperse (map second transformed-params) ", "))))))

(define spec (with-input-from-file "specs/raylib_api.sexpr" read))
(define functions (cdr (assoc 'functions spec)))
(pp (map transform-function functions))

