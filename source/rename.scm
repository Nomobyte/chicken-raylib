(import chicken.irregex
        chicken.string
        scheme.char
        )

;; The function parses a string to a list of words
(define (parse-case str string-case)
  (define title-case-regex
    (sre->irregex
      '(: (or (: (+ (or upper-case digit))) ; Acronyms (e.g. FPS and 2D)
              (: upper-case (+ (or lower-case digit)))) ; Normal words (e.g. Draw and Vector2)
          (look-ahead (or eos (: (or upper-case digit) (+ any)))))))
  (define camel-case-regex
    (sre->irregex
      '(: (or lower-case upper-case) (* (or lower-case digit))
          (look-ahead (or eos (: (or upper-case digit) (+ any)))))))
  (define all-caps-regex (sre->irregex `(: (+ (~ "_")))))

  (irregex-extract
    (case string-case
      ((title-case) title-case-regex)
      ((camel-case) camel-case-regex)
      ((all-caps) all-caps-regex))
    str))

(define (string->kebab-case str string-case)
  (string-downcase (string-intersperse (parse-case str string-case) "-")))

(define (transform-function-name c-name)
  (string->symbol (string->kebab-case c-name 'title-case)))

(define (transform-struct-name c-name)
  (string->symbol (string->kebab-case c-name 'title-case)))

(define (transform-field-name c-name)
  (string->symbol (string->kebab-case c-name 'camel-case)))
