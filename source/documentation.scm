(import chicken.file
        chicken.format
        chicken.irregex
        chicken.number-vector
        chicken.string
        srfi-1
        )


;;; File functions


(define (read-file filename)
  (call-with-input-file filename
    (lambda (port)
      (let loop ((obj (read port))
                 (acc '()))
        (if (eof-object? obj)
          acc
          (loop (read port) (cons obj acc)))))))


;;; Examples finding


(define example-regex
  (sre->irregex '(: bos (+ any) ".scm" eos)))

(define example-list
  (find-files "../examples" test: example-regex))

;; TODO: deduplication of symbols.
(define example-parsed-list
  (map (lambda (filename)
         (define lst (read-file filename))
         (list filename (flatten lst) lst))
       example-list))

;; The function is recursive.
(define (find-symbol symbol expression)
  (cond ((atom? expression) '())
        ((memq symbol expression) (list expression))
        (else (apply append (map (cut find-symbol symbol <>) expression)))))

;; TODO: example names
(define (find-examples symbol)
  (filter identity
    (map (lambda (example)
           (define name (first example))
           (define symbols (second example))
           (define expression (third example))
           (if (memq symbol symbols)
             (list name (find-symbol symbol expression))
             #f))
         example-parsed-list)))


;;; Markdown-related procedures


;; TODO: escaping non-markdown characters if possible.

(define (markdown-table headers rows)
  (define (make-row lst)
    (sprintf "| ~A |~%" (string-intersperse (map ->string lst) " | ")))
  (define pseudo-row (make-list (length headers) "---"))

  (apply string-append (map make-row `(,headers ,pseudo-row ,@rows))))

(define (markdown-header level string)
  (if (>= level 0)
    (string-append (make-string level #\#) " " string)
    (error 'markdown-header "Header level can't be negative" level)))

(define (markdown-section level name content)
  (string-append (markdown-header level name) "\n" content))

(define (markdown-hyperlink name link)
  (sprintf "[~A](~A)" name link))

(define (markdown-inline-codeblock string) (sprintf "`~A`" string))

(define (markdown-codeblock string #!optional (language "scheme"))
  (sprintf "```~A~%~A~%```" language string))


;;; Documentation generation

;; TODO: add more generators.

;; TODO: make the function format agnostic and more general.
;; TODO: add support for more formats.
(define (generate-documentation-function scheme-name c-name return-type argument-list description #!optional (header-level 2))
  (define argument-names (map second argument-list))
  (define argument-types (map first argument-list))
  (define found-examples (find-examples scheme-name))
  (define subheader-level (+ 1 header-level))
  (define sections
    (filter identity
      (list
        (markdown-section subheader-level "Original name"
          (markdown-inline-codeblock (->string c-name)))
        (markdown-section subheader-level "Syntax"
          (markdown-codeblock (->string (cons scheme-name argument-names))))
        (if (null? argument-list)
          #f
          (markdown-section subheader-level "Function parameters"
            (markdown-table '("Name" "Type")
              (map (compose (cut map markdown-inline-codeblock <>) list)
                   argument-names argument-types))))
        (if (eq? return-type 'void)
          #f
          (markdown-section subheader-level "Return type" (->string return-type)))
        (markdown-section subheader-level "Description" description)
        (if (null? found-examples)
          #f
          (markdown-section subheader-level "Examples"
            (markdown-table '("Usage" "Example")
              (apply append
                     (map (lambda (x)
                            (define filename (first x))
                            (define expressions (second x))
                            (define link (markdown-hyperlink filename filename))
                            (map (cut list <> link)
                                 (map (compose markdown-inline-codeblock (cut sprintf "~S" <>)) ;; sprintf prevents strings unquoting
                                      expressions)))
                          found-examples))))))))

  (markdown-section header-level (->string scheme-name)
    (string-intersperse sections "\n")))


(print (generate-documentation-function 'init-window 'InitWindow 'void '((int width) (int height) (c-string title)) "Initialize window and OpenGL context"))
