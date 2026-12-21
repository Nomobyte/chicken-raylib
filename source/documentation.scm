(import chicken.file
        chicken.format
        chicken.irregex
        chicken.number-vector
        chicken.string
        srfi-1
        )


;;; File functions.


(define (read-file filename)
  (call-with-input-file filename
    (lambda (port)
      (let loop ((obj (read port))
                 (acc '()))
        (if (eof-object? obj)
          acc
          (loop (read port) (cons obj acc)))))))

;; TODO: deduplication of symbols.
(define (file->symbol-list filename)
  (flatten (read-file filename)))


;;; Examples finding.


(define example-regex
  (sre->irregex '(: bos (+ any) ".scm" eos)))

(define example-list
  (find-files "../examples" test: example-regex)) 

(define example-symbol-alist
  (map (lambda (filename) (cons filename (file->symbol-list filename))) example-list))

;; TODO: example names.
(define (find-examples symbol)
  (map (lambda (example) (list (car example) (car example)))
    (filter (compose (cut memq symbol <>) cdr) example-symbol-alist)))


;;; Markdown-related procedures.


;; TODO: escaping markdown symbols if possible.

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


;;; Documentation generation.


;; TODO: make the function format agnostic.
;; TODO: add support for more formats.
(define (generate-documentation-function scheme-name c-name return-type argument-list description #!optional (header-level 2))
  (define argument-names (map second argument-list))
  (define argument-types (map first argument-list))
  (define found-examples (find-examples scheme-name))
  (define subheader-level (+ 1 header-level))
  (define sections
    (filter identity
      (list (markdown-section subheader-level "Original name" (->string c-name))
        (markdown-section subheader-level "Syntax"
          (->string (cons scheme-name argument-names)))
        (if (null? argument-list)
          #f
          (markdown-section subheader-level "Function parameters"
            (markdown-table '("Name" "Type") (map list argument-names argument-types))))
        (if (eq? return-type 'void)
          #f
          (markdown-section subheader-level "Return type" (->string return-type)))
        (markdown-section subheader-level "Description" description)
        (if (null? found-examples)
          #f
          (markdown-section subheader-level "Examples"
            (markdown-table '("Name")
              (map (compose list (cut apply markdown-hyperlink <>)) found-examples)))))))

  (markdown-section header-level (->string scheme-name)
    (string-intersperse sections "\n")))


(print (generate-documentation-function 'init-window 'InitWindow 'void '((int width) (int height) (c-string title)) "Initialize window and OpenGL context"))
