(import raylib)

(define x (make-texture 1 2 3 4 5))

(print (texture-id x))
(print (texture-width x))
(print (texture-height x))
(print (texture-mipmaps x))
(print (texture-format x))

(set! (texture-id x) 10)
(print (texture-id x))
