(import chicken.pretty-print)
(import chicken.string)
(import srfi-1)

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

;; transforms some basic types, could use something like comparse for better handling of type modifiers like pointers and const and arrays
(define (transform-type type)
  (define new-type 
    (assoc type
           '(("void" void) 
             ("int" int)
             ("float" float)
             ("bool" bool)
             ("long" long)
             ("unsigned char" unsigned-char)
             ("unsigned int" unsigned-integer)
             ("const char *" c-string)
             ("char *" c-string))
           string=?))
  (if new-type
    (second new-type)
    (string-append "UNHANDLED_TYPE: " type)))

;; returns the form: ((type name) body)
(define (transform-param param) 
  (define type (second (first param)))
  (define name (second (second param)))
  (define special-type (assoc type special-types string=?))
  (if special-type
    (list (list (second special-type) (string->symbol name)) (string-append "*(" "(" type "*)" name ")"))
    (list (list (transform-type type) (string->symbol name)) name)))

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
               ,(string-append "*((" (first special-return-type) "*)out) = " 
                               name "(" (string-intersperse (map second transformed-params) ", ") ");"))
            ,(cons 'out (map car transformed-params))))))
    `(define ,(string->symbol (transform-function-name name))
       (foreign-lambda*
         ,(transform-type return-type)
         ,(map first transformed-params)
         ,(string-append name "(" (string-intersperse (map second transformed-params) ", ") ");")))))

(define spec (with-input-from-file "specs/raylib_api.sexpr" read))
(define functions (cdr (assoc 'functions spec)))
(pp (map transform-function functions))

