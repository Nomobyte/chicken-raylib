(define-foreign-type quaternion (struct ("Vector4")))
(define-foreign-type texture-2d (struct ("Texture")))
(define-foreign-type texture-cubemap (struct ("Texture")))
(define-foreign-type render-texture-2d (struct ("RenderTexture")))
(define-foreign-type camera (struct ("Camera3D")))
(define-foreign-type model-anim-pose (c-pointer (struct ("Transform"))))
(begin
  (define-foreign-type
    vector2
    (struct ("Vector2"))
    (foreign-lambda*
      (struct ("Vector2"))
      ((f32vector v))
      "C_return(*((Vector2*) v));")
    (lambda (s)
      (let ((out (make-f32vector 2)))
        ((foreign-lambda*
           void
           ((f32vector out) ((struct ("Vector2")) s))
           "*((Vector2*) out) = s;")
         out
         s)
        out)))
  (define (make-vector2 x y) (f32vector x y))
  (define vector2-x
    (getter-with-setter
      (lambda (vector2) (f32vector-ref vector2 0))
      (lambda (vector2 x) (f32vector-set! vector2 0 x))))
  (define vector2-y
    (getter-with-setter
      (lambda (vector2) (f32vector-ref vector2 1))
      (lambda (vector2 y) (f32vector-set! vector2 1 y)))))
(begin
  (define-foreign-type
    vector3
    (struct ("Vector3"))
    (foreign-lambda*
      (struct ("Vector3"))
      ((f32vector v))
      "C_return(*((Vector3*) v));")
    (lambda (s)
      (let ((out (make-f32vector 3)))
        ((foreign-lambda*
           void
           ((f32vector out) ((struct ("Vector3")) s))
           "*((Vector3*) out) = s;")
         out
         s)
        out)))
  (define (make-vector3 x y z) (f32vector x y z))
  (define vector3-x
    (getter-with-setter
      (lambda (vector3) (f32vector-ref vector3 0))
      (lambda (vector3 x) (f32vector-set! vector3 0 x))))
  (define vector3-y
    (getter-with-setter
      (lambda (vector3) (f32vector-ref vector3 1))
      (lambda (vector3 y) (f32vector-set! vector3 1 y))))
  (define vector3-z
    (getter-with-setter
      (lambda (vector3) (f32vector-ref vector3 2))
      (lambda (vector3 z) (f32vector-set! vector3 2 z)))))
(begin
  (define-foreign-type
    vector4
    (struct ("Vector4"))
    (foreign-lambda*
      (struct ("Vector4"))
      ((f32vector v))
      "C_return(*((Vector4*) v));")
    (lambda (s)
      (let ((out (make-f32vector 4)))
        ((foreign-lambda*
           void
           ((f32vector out) ((struct ("Vector4")) s))
           "*((Vector4*) out) = s;")
         out
         s)
        out)))
  (define (make-vector4 x y z w) (f32vector x y z w))
  (define vector4-x
    (getter-with-setter
      (lambda (vector4) (f32vector-ref vector4 0))
      (lambda (vector4 x) (f32vector-set! vector4 0 x))))
  (define vector4-y
    (getter-with-setter
      (lambda (vector4) (f32vector-ref vector4 1))
      (lambda (vector4 y) (f32vector-set! vector4 1 y))))
  (define vector4-z
    (getter-with-setter
      (lambda (vector4) (f32vector-ref vector4 2))
      (lambda (vector4 z) (f32vector-set! vector4 2 z))))
  (define vector4-w
    (getter-with-setter
      (lambda (vector4) (f32vector-ref vector4 3))
      (lambda (vector4 w) (f32vector-set! vector4 3 w)))))
(begin
  (define-foreign-type
    matrix
    (struct ("Matrix"))
    (foreign-lambda*
      (struct ("Matrix"))
      ((f32vector v))
      "C_return(*((Matrix*) v));")
    (lambda (s)
      (let ((out (make-f32vector 16)))
        ((foreign-lambda*
           void
           ((f32vector out) ((struct ("Matrix")) s))
           "*((Matrix*) out) = s;")
         out
         s)
        out)))
  (define (make-matrix m0 m4 m8 m12 m1 m5 m9 m13 m2 m6 m10 m14 m3 m7 m11 m15)
    (f32vector m0 m4 m8 m12 m1 m5 m9 m13 m2 m6 m10 m14 m3 m7 m11 m15))
  (define matrix-m0
    (getter-with-setter
      (lambda (matrix) (f32vector-ref matrix 0))
      (lambda (matrix m0) (f32vector-set! matrix 0 m0))))
  (define matrix-m4
    (getter-with-setter
      (lambda (matrix) (f32vector-ref matrix 1))
      (lambda (matrix m4) (f32vector-set! matrix 1 m4))))
  (define matrix-m8
    (getter-with-setter
      (lambda (matrix) (f32vector-ref matrix 2))
      (lambda (matrix m8) (f32vector-set! matrix 2 m8))))
  (define matrix-m12
    (getter-with-setter
      (lambda (matrix) (f32vector-ref matrix 3))
      (lambda (matrix m12) (f32vector-set! matrix 3 m12))))
  (define matrix-m1
    (getter-with-setter
      (lambda (matrix) (f32vector-ref matrix 4))
      (lambda (matrix m1) (f32vector-set! matrix 4 m1))))
  (define matrix-m5
    (getter-with-setter
      (lambda (matrix) (f32vector-ref matrix 5))
      (lambda (matrix m5) (f32vector-set! matrix 5 m5))))
  (define matrix-m9
    (getter-with-setter
      (lambda (matrix) (f32vector-ref matrix 6))
      (lambda (matrix m9) (f32vector-set! matrix 6 m9))))
  (define matrix-m13
    (getter-with-setter
      (lambda (matrix) (f32vector-ref matrix 7))
      (lambda (matrix m13) (f32vector-set! matrix 7 m13))))
  (define matrix-m2
    (getter-with-setter
      (lambda (matrix) (f32vector-ref matrix 8))
      (lambda (matrix m2) (f32vector-set! matrix 8 m2))))
  (define matrix-m6
    (getter-with-setter
      (lambda (matrix) (f32vector-ref matrix 9))
      (lambda (matrix m6) (f32vector-set! matrix 9 m6))))
  (define matrix-m10
    (getter-with-setter
      (lambda (matrix) (f32vector-ref matrix 10))
      (lambda (matrix m10) (f32vector-set! matrix 10 m10))))
  (define matrix-m14
    (getter-with-setter
      (lambda (matrix) (f32vector-ref matrix 11))
      (lambda (matrix m14) (f32vector-set! matrix 11 m14))))
  (define matrix-m3
    (getter-with-setter
      (lambda (matrix) (f32vector-ref matrix 12))
      (lambda (matrix m3) (f32vector-set! matrix 12 m3))))
  (define matrix-m7
    (getter-with-setter
      (lambda (matrix) (f32vector-ref matrix 13))
      (lambda (matrix m7) (f32vector-set! matrix 13 m7))))
  (define matrix-m11
    (getter-with-setter
      (lambda (matrix) (f32vector-ref matrix 14))
      (lambda (matrix m11) (f32vector-set! matrix 14 m11))))
  (define matrix-m15
    (getter-with-setter
      (lambda (matrix) (f32vector-ref matrix 15))
      (lambda (matrix m15) (f32vector-set! matrix 15 m15)))))
(begin
  (define-foreign-type
    color
    (struct ("Color"))
    (foreign-lambda*
      (struct ("Color"))
      ((u8vector v))
      "C_return(*((Color*) v));")
    (lambda (s)
      (let ((out (make-u8vector 4)))
        ((foreign-lambda*
           void
           ((u8vector out) ((struct ("Color")) s))
           "*((Color*) out) = s;")
         out
         s)
        out)))
  (define (make-color r g b a) (u8vector r g b a))
  (define color-r
    (getter-with-setter
      (lambda (color) (u8vector-ref color 0))
      (lambda (color r) (u8vector-set! color 0 r))))
  (define color-g
    (getter-with-setter
      (lambda (color) (u8vector-ref color 1))
      (lambda (color g) (u8vector-set! color 1 g))))
  (define color-b
    (getter-with-setter
      (lambda (color) (u8vector-ref color 2))
      (lambda (color b) (u8vector-set! color 2 b))))
  (define color-a
    (getter-with-setter
      (lambda (color) (u8vector-ref color 3))
      (lambda (color a) (u8vector-set! color 3 a)))))
(begin
  (define-foreign-type
    rectangle
    (struct ("Rectangle"))
    (foreign-lambda*
      (struct ("Rectangle"))
      ((f32vector v))
      "C_return(*((Rectangle*) v));")
    (lambda (s)
      (let ((out (make-f32vector 4)))
        ((foreign-lambda*
           void
           ((f32vector out) ((struct ("Rectangle")) s))
           "*((Rectangle*) out) = s;")
         out
         s)
        out)))
  (define (make-rectangle x y width height) (f32vector x y width height))
  (define rectangle-x
    (getter-with-setter
      (lambda (rectangle) (f32vector-ref rectangle 0))
      (lambda (rectangle x) (f32vector-set! rectangle 0 x))))
  (define rectangle-y
    (getter-with-setter
      (lambda (rectangle) (f32vector-ref rectangle 1))
      (lambda (rectangle y) (f32vector-set! rectangle 1 y))))
  (define rectangle-width
    (getter-with-setter
      (lambda (rectangle) (f32vector-ref rectangle 2))
      (lambda (rectangle width) (f32vector-set! rectangle 2 width))))
  (define rectangle-height
    (getter-with-setter
      (lambda (rectangle) (f32vector-ref rectangle 3))
      (lambda (rectangle height) (f32vector-set! rectangle 3 height)))))
(begin
  (define-foreign-type image (struct ("Image")))
  (define make-image
    (foreign-lambda*
      image
      (((c-pointer void) data)
       (integer width)
       (integer height)
       (integer mipmaps)
       (integer format))
      "Image _tmp = { 0 };memcpy(&_tmp.data, &data, sizeof(_tmp.data));\nmemcpy(&_tmp.width, &width, sizeof(_tmp.width));\nmemcpy(&_tmp.height, &height, sizeof(_tmp.height));\nmemcpy(&_tmp.mipmaps, &mipmaps, sizeof(_tmp.mipmaps));\nmemcpy(&_tmp.format, &format, sizeof(_tmp.format));\n\nC_return(_tmp);"))
  (define image-data
    (getter-with-setter
      (foreign-lambda*
        (c-pointer void)
        ((image _tmp))
        "\nC_return(_tmp.data);")
      (foreign-lambda*
        void
        ((image _tmp) ((c-pointer void) _value))
        "memcpy(&_tmp.data, &_value, sizeof(_tmp.data));")))
  (define image-width
    (getter-with-setter
      (foreign-lambda* integer ((image _tmp)) "\nC_return(_tmp.width);")
      (foreign-lambda*
        void
        ((image _tmp) (integer _value))
        "memcpy(&_tmp.width, &_value, sizeof(_tmp.width));")))
  (define image-height
    (getter-with-setter
      (foreign-lambda* integer ((image _tmp)) "\nC_return(_tmp.height);")
      (foreign-lambda*
        void
        ((image _tmp) (integer _value))
        "memcpy(&_tmp.height, &_value, sizeof(_tmp.height));")))
  (define image-mipmaps
    (getter-with-setter
      (foreign-lambda* integer ((image _tmp)) "\nC_return(_tmp.mipmaps);")
      (foreign-lambda*
        void
        ((image _tmp) (integer _value))
        "memcpy(&_tmp.mipmaps, &_value, sizeof(_tmp.mipmaps));")))
  (define image-format
    (getter-with-setter
      (foreign-lambda* integer ((image _tmp)) "\nC_return(_tmp.format);")
      (foreign-lambda*
        void
        ((image _tmp) (integer _value))
        "memcpy(&_tmp.format, &_value, sizeof(_tmp.format));"))))
(begin
  (define-foreign-type texture (struct ("Texture")))
  (define make-texture
    (foreign-lambda*
      texture
      ((unsigned-integer id)
       (integer width)
       (integer height)
       (integer mipmaps)
       (integer format))
      "Texture _tmp = { 0 };memcpy(&_tmp.id, &id, sizeof(_tmp.id));\nmemcpy(&_tmp.width, &width, sizeof(_tmp.width));\nmemcpy(&_tmp.height, &height, sizeof(_tmp.height));\nmemcpy(&_tmp.mipmaps, &mipmaps, sizeof(_tmp.mipmaps));\nmemcpy(&_tmp.format, &format, sizeof(_tmp.format));\n\nC_return(_tmp);"))
  (define texture-id
    (getter-with-setter
      (foreign-lambda*
        unsigned-integer
        ((texture _tmp))
        "\nC_return(_tmp.id);")
      (foreign-lambda*
        void
        ((texture _tmp) (unsigned-integer _value))
        "memcpy(&_tmp.id, &_value, sizeof(_tmp.id));")))
  (define texture-width
    (getter-with-setter
      (foreign-lambda* integer ((texture _tmp)) "\nC_return(_tmp.width);")
      (foreign-lambda*
        void
        ((texture _tmp) (integer _value))
        "memcpy(&_tmp.width, &_value, sizeof(_tmp.width));")))
  (define texture-height
    (getter-with-setter
      (foreign-lambda* integer ((texture _tmp)) "\nC_return(_tmp.height);")
      (foreign-lambda*
        void
        ((texture _tmp) (integer _value))
        "memcpy(&_tmp.height, &_value, sizeof(_tmp.height));")))
  (define texture-mipmaps
    (getter-with-setter
      (foreign-lambda* integer ((texture _tmp)) "\nC_return(_tmp.mipmaps);")
      (foreign-lambda*
        void
        ((texture _tmp) (integer _value))
        "memcpy(&_tmp.mipmaps, &_value, sizeof(_tmp.mipmaps));")))
  (define texture-format
    (getter-with-setter
      (foreign-lambda* integer ((texture _tmp)) "\nC_return(_tmp.format);")
      (foreign-lambda*
        void
        ((texture _tmp) (integer _value))
        "memcpy(&_tmp.format, &_value, sizeof(_tmp.format));"))))
(begin
  (define-foreign-type render-texture (struct ("RenderTexture")))
  (define make-render-texture
    (foreign-lambda*
      render-texture
      ((unsigned-integer id) (texture texture) (texture depth))
      "RenderTexture _tmp = { 0 };memcpy(&_tmp.id, &id, sizeof(_tmp.id));\nmemcpy(&_tmp.texture, &texture, sizeof(_tmp.texture));\nmemcpy(&_tmp.depth, &depth, sizeof(_tmp.depth));\n\nC_return(_tmp);"))
  (define render-texture-id
    (getter-with-setter
      (foreign-lambda*
        unsigned-integer
        ((render-texture _tmp))
        "\nC_return(_tmp.id);")
      (foreign-lambda*
        void
        ((render-texture _tmp) (unsigned-integer _value))
        "memcpy(&_tmp.id, &_value, sizeof(_tmp.id));")))
  (define render-texture-texture
    (getter-with-setter
      (foreign-lambda*
        texture
        ((render-texture _tmp))
        "\nC_return(_tmp.texture);")
      (foreign-lambda*
        void
        ((render-texture _tmp) (texture _value))
        "memcpy(&_tmp.texture, &_value, sizeof(_tmp.texture));")))
  (define render-texture-depth
    (getter-with-setter
      (foreign-lambda*
        texture
        ((render-texture _tmp))
        "\nC_return(_tmp.depth);")
      (foreign-lambda*
        void
        ((render-texture _tmp) (texture _value))
        "memcpy(&_tmp.depth, &_value, sizeof(_tmp.depth));"))))
(begin
  (define-foreign-type n-patch-info (struct ("NPatchInfo")))
  (define make-n-patch-info
    (foreign-lambda*
      n-patch-info
      ((rectangle source)
       (integer left)
       (integer top)
       (integer right)
       (integer bottom)
       (integer layout))
      "NPatchInfo _tmp = { 0 };memcpy(&_tmp.source, &source, sizeof(_tmp.source));\nmemcpy(&_tmp.left, &left, sizeof(_tmp.left));\nmemcpy(&_tmp.top, &top, sizeof(_tmp.top));\nmemcpy(&_tmp.right, &right, sizeof(_tmp.right));\nmemcpy(&_tmp.bottom, &bottom, sizeof(_tmp.bottom));\nmemcpy(&_tmp.layout, &layout, sizeof(_tmp.layout));\n\nC_return(_tmp);"))
  (define n-patch-info-source
    (getter-with-setter
      (foreign-lambda*
        rectangle
        ((n-patch-info _tmp))
        "\nC_return(_tmp.source);")
      (foreign-lambda*
        void
        ((n-patch-info _tmp) (rectangle _value))
        "memcpy(&_tmp.source, &_value, sizeof(_tmp.source));")))
  (define n-patch-info-left
    (getter-with-setter
      (foreign-lambda* integer ((n-patch-info _tmp)) "\nC_return(_tmp.left);")
      (foreign-lambda*
        void
        ((n-patch-info _tmp) (integer _value))
        "memcpy(&_tmp.left, &_value, sizeof(_tmp.left));")))
  (define n-patch-info-top
    (getter-with-setter
      (foreign-lambda* integer ((n-patch-info _tmp)) "\nC_return(_tmp.top);")
      (foreign-lambda*
        void
        ((n-patch-info _tmp) (integer _value))
        "memcpy(&_tmp.top, &_value, sizeof(_tmp.top));")))
  (define n-patch-info-right
    (getter-with-setter
      (foreign-lambda* integer ((n-patch-info _tmp)) "\nC_return(_tmp.right);")
      (foreign-lambda*
        void
        ((n-patch-info _tmp) (integer _value))
        "memcpy(&_tmp.right, &_value, sizeof(_tmp.right));")))
  (define n-patch-info-bottom
    (getter-with-setter
      (foreign-lambda*
        integer
        ((n-patch-info _tmp))
        "\nC_return(_tmp.bottom);")
      (foreign-lambda*
        void
        ((n-patch-info _tmp) (integer _value))
        "memcpy(&_tmp.bottom, &_value, sizeof(_tmp.bottom));")))
  (define n-patch-info-layout
    (getter-with-setter
      (foreign-lambda*
        integer
        ((n-patch-info _tmp))
        "\nC_return(_tmp.layout);")
      (foreign-lambda*
        void
        ((n-patch-info _tmp) (integer _value))
        "memcpy(&_tmp.layout, &_value, sizeof(_tmp.layout));"))))
(begin
  (define-foreign-type glyph-info (struct ("GlyphInfo")))
  (define make-glyph-info
    (foreign-lambda*
      glyph-info
      ((integer value)
       (integer offsetX)
       (integer offsetY)
       (integer advanceX)
       (image image))
      "GlyphInfo _tmp = { 0 };memcpy(&_tmp.value, &value, sizeof(_tmp.value));\nmemcpy(&_tmp.offsetX, &offsetX, sizeof(_tmp.offsetX));\nmemcpy(&_tmp.offsetY, &offsetY, sizeof(_tmp.offsetY));\nmemcpy(&_tmp.advanceX, &advanceX, sizeof(_tmp.advanceX));\nmemcpy(&_tmp.image, &image, sizeof(_tmp.image));\n\nC_return(_tmp);"))
  (define glyph-info-value
    (getter-with-setter
      (foreign-lambda* integer ((glyph-info _tmp)) "\nC_return(_tmp.value);")
      (foreign-lambda*
        void
        ((glyph-info _tmp) (integer _value))
        "memcpy(&_tmp.value, &_value, sizeof(_tmp.value));")))
  (define glyph-info-x
    (getter-with-setter
      (foreign-lambda* integer ((glyph-info _tmp)) "\nC_return(_tmp.offsetX);")
      (foreign-lambda*
        void
        ((glyph-info _tmp) (integer _value))
        "memcpy(&_tmp.offsetX, &_value, sizeof(_tmp.offsetX));")))
  (define glyph-info-y
    (getter-with-setter
      (foreign-lambda* integer ((glyph-info _tmp)) "\nC_return(_tmp.offsetY);")
      (foreign-lambda*
        void
        ((glyph-info _tmp) (integer _value))
        "memcpy(&_tmp.offsetY, &_value, sizeof(_tmp.offsetY));")))
  (define glyph-info-x
    (getter-with-setter
      (foreign-lambda*
        integer
        ((glyph-info _tmp))
        "\nC_return(_tmp.advanceX);")
      (foreign-lambda*
        void
        ((glyph-info _tmp) (integer _value))
        "memcpy(&_tmp.advanceX, &_value, sizeof(_tmp.advanceX));")))
  (define glyph-info-image
    (getter-with-setter
      (foreign-lambda* image ((glyph-info _tmp)) "\nC_return(_tmp.image);")
      (foreign-lambda*
        void
        ((glyph-info _tmp) (image _value))
        "memcpy(&_tmp.image, &_value, sizeof(_tmp.image));"))))
(begin
  (define-foreign-type font (struct ("Font")))
  (define make-font
    (foreign-lambda*
      font
      ((integer baseSize)
       (integer glyphCount)
       (integer glyphPadding)
       (texture-2d texture)
       ((c-pointer (struct ("Rectangle"))) recs)
       ((c-pointer (struct ("GlyphInfo"))) glyphs))
      "Font _tmp = { 0 };memcpy(&_tmp.baseSize, &baseSize, sizeof(_tmp.baseSize));\nmemcpy(&_tmp.glyphCount, &glyphCount, sizeof(_tmp.glyphCount));\nmemcpy(&_tmp.glyphPadding, &glyphPadding, sizeof(_tmp.glyphPadding));\nmemcpy(&_tmp.texture, &texture, sizeof(_tmp.texture));\nmemcpy(&_tmp.recs, &recs, sizeof(_tmp.recs));\nmemcpy(&_tmp.glyphs, &glyphs, sizeof(_tmp.glyphs));\n\nC_return(_tmp);"))
  (define font-base-size
    (getter-with-setter
      (foreign-lambda* integer ((font _tmp)) "\nC_return(_tmp.baseSize);")
      (foreign-lambda*
        void
        ((font _tmp) (integer _value))
        "memcpy(&_tmp.baseSize, &_value, sizeof(_tmp.baseSize));")))
  (define font-glyph-count
    (getter-with-setter
      (foreign-lambda* integer ((font _tmp)) "\nC_return(_tmp.glyphCount);")
      (foreign-lambda*
        void
        ((font _tmp) (integer _value))
        "memcpy(&_tmp.glyphCount, &_value, sizeof(_tmp.glyphCount));")))
  (define font-glyph-padding
    (getter-with-setter
      (foreign-lambda* integer ((font _tmp)) "\nC_return(_tmp.glyphPadding);")
      (foreign-lambda*
        void
        ((font _tmp) (integer _value))
        "memcpy(&_tmp.glyphPadding, &_value, sizeof(_tmp.glyphPadding));")))
  (define font-texture
    (getter-with-setter
      (foreign-lambda* texture-2d ((font _tmp)) "\nC_return(_tmp.texture);")
      (foreign-lambda*
        void
        ((font _tmp) (texture-2d _value))
        "memcpy(&_tmp.texture, &_value, sizeof(_tmp.texture));")))
  (define font-recs
    (getter-with-setter
      (foreign-lambda*
        (c-pointer (struct ("Rectangle")))
        ((font _tmp))
        "\nC_return(_tmp.recs);")
      (foreign-lambda*
        void
        ((font _tmp) ((c-pointer (struct ("Rectangle"))) _value))
        "memcpy(&_tmp.recs, &_value, sizeof(_tmp.recs));")))
  (define font-glyphs
    (getter-with-setter
      (foreign-lambda*
        (c-pointer (struct ("GlyphInfo")))
        ((font _tmp))
        "\nC_return(_tmp.glyphs);")
      (foreign-lambda*
        void
        ((font _tmp) ((c-pointer (struct ("GlyphInfo"))) _value))
        "memcpy(&_tmp.glyphs, &_value, sizeof(_tmp.glyphs));"))))
(begin
  (define-foreign-type camera-3d (struct ("Camera3D")))
  (define make-camera-3d
    (foreign-lambda*
      camera-3d
      ((vector3 position)
       (vector3 target)
       (vector3 up)
       (float fovy)
       (integer projection))
      "Camera3D _tmp = { 0 };memcpy(&_tmp.position, &position, sizeof(_tmp.position));\nmemcpy(&_tmp.target, &target, sizeof(_tmp.target));\nmemcpy(&_tmp.up, &up, sizeof(_tmp.up));\nmemcpy(&_tmp.fovy, &fovy, sizeof(_tmp.fovy));\nmemcpy(&_tmp.projection, &projection, sizeof(_tmp.projection));\n\nC_return(_tmp);"))
  (define camera-3d-position
    (getter-with-setter
      (foreign-lambda* vector3 ((camera-3d _tmp)) "\nC_return(_tmp.position);")
      (foreign-lambda*
        void
        ((camera-3d _tmp) (vector3 _value))
        "memcpy(&_tmp.position, &_value, sizeof(_tmp.position));")))
  (define camera-3d-target
    (getter-with-setter
      (foreign-lambda* vector3 ((camera-3d _tmp)) "\nC_return(_tmp.target);")
      (foreign-lambda*
        void
        ((camera-3d _tmp) (vector3 _value))
        "memcpy(&_tmp.target, &_value, sizeof(_tmp.target));")))
  (define camera-3d-up
    (getter-with-setter
      (foreign-lambda* vector3 ((camera-3d _tmp)) "\nC_return(_tmp.up);")
      (foreign-lambda*
        void
        ((camera-3d _tmp) (vector3 _value))
        "memcpy(&_tmp.up, &_value, sizeof(_tmp.up));")))
  (define camera-3d-fovy
    (getter-with-setter
      (foreign-lambda* float ((camera-3d _tmp)) "\nC_return(_tmp.fovy);")
      (foreign-lambda*
        void
        ((camera-3d _tmp) (float _value))
        "memcpy(&_tmp.fovy, &_value, sizeof(_tmp.fovy));")))
  (define camera-3d-projection
    (getter-with-setter
      (foreign-lambda*
        integer
        ((camera-3d _tmp))
        "\nC_return(_tmp.projection);")
      (foreign-lambda*
        void
        ((camera-3d _tmp) (integer _value))
        "memcpy(&_tmp.projection, &_value, sizeof(_tmp.projection));"))))
(begin
  (define-foreign-type camera-2d (struct ("Camera2D")))
  (define make-camera-2d
    (foreign-lambda*
      camera-2d
      ((vector2 offset) (vector2 target) (float rotation) (float zoom))
      "Camera2D _tmp = { 0 };memcpy(&_tmp.offset, &offset, sizeof(_tmp.offset));\nmemcpy(&_tmp.target, &target, sizeof(_tmp.target));\nmemcpy(&_tmp.rotation, &rotation, sizeof(_tmp.rotation));\nmemcpy(&_tmp.zoom, &zoom, sizeof(_tmp.zoom));\n\nC_return(_tmp);"))
  (define camera-2d-offset
    (getter-with-setter
      (foreign-lambda* vector2 ((camera-2d _tmp)) "\nC_return(_tmp.offset);")
      (foreign-lambda*
        void
        ((camera-2d _tmp) (vector2 _value))
        "memcpy(&_tmp.offset, &_value, sizeof(_tmp.offset));")))
  (define camera-2d-target
    (getter-with-setter
      (foreign-lambda* vector2 ((camera-2d _tmp)) "\nC_return(_tmp.target);")
      (foreign-lambda*
        void
        ((camera-2d _tmp) (vector2 _value))
        "memcpy(&_tmp.target, &_value, sizeof(_tmp.target));")))
  (define camera-2d-rotation
    (getter-with-setter
      (foreign-lambda* float ((camera-2d _tmp)) "\nC_return(_tmp.rotation);")
      (foreign-lambda*
        void
        ((camera-2d _tmp) (float _value))
        "memcpy(&_tmp.rotation, &_value, sizeof(_tmp.rotation));")))
  (define camera-2d-zoom
    (getter-with-setter
      (foreign-lambda* float ((camera-2d _tmp)) "\nC_return(_tmp.zoom);")
      (foreign-lambda*
        void
        ((camera-2d _tmp) (float _value))
        "memcpy(&_tmp.zoom, &_value, sizeof(_tmp.zoom));"))))
(begin
  (define-foreign-type mesh (struct ("Mesh")))
  (define make-mesh
    (foreign-lambda*
      mesh
      ((integer vertexCount)
       (integer triangleCount)
       (f32vector vertices)
       (f32vector texcoords)
       (f32vector texcoords2)
       (f32vector normals)
       (f32vector tangents)
       ((c-pointer unsigned-char) colors)
       ((c-pointer unsigned-short) indices)
       (integer boneCount)
       ((c-pointer unsigned-char) boneIndices)
       (f32vector boneWeights)
       (f32vector animVertices)
       (f32vector animNormals)
       (unsigned-integer vaoId)
       (u32vector vboId))
      "Mesh _tmp = { 0 };memcpy(&_tmp.vertexCount, &vertexCount, sizeof(_tmp.vertexCount));\nmemcpy(&_tmp.triangleCount, &triangleCount, sizeof(_tmp.triangleCount));\nmemcpy(&_tmp.vertices, &vertices, sizeof(_tmp.vertices));\nmemcpy(&_tmp.texcoords, &texcoords, sizeof(_tmp.texcoords));\nmemcpy(&_tmp.texcoords2, &texcoords2, sizeof(_tmp.texcoords2));\nmemcpy(&_tmp.normals, &normals, sizeof(_tmp.normals));\nmemcpy(&_tmp.tangents, &tangents, sizeof(_tmp.tangents));\nmemcpy(&_tmp.colors, &colors, sizeof(_tmp.colors));\nmemcpy(&_tmp.indices, &indices, sizeof(_tmp.indices));\nmemcpy(&_tmp.boneCount, &boneCount, sizeof(_tmp.boneCount));\nmemcpy(&_tmp.boneIndices, &boneIndices, sizeof(_tmp.boneIndices));\nmemcpy(&_tmp.boneWeights, &boneWeights, sizeof(_tmp.boneWeights));\nmemcpy(&_tmp.animVertices, &animVertices, sizeof(_tmp.animVertices));\nmemcpy(&_tmp.animNormals, &animNormals, sizeof(_tmp.animNormals));\nmemcpy(&_tmp.vaoId, &vaoId, sizeof(_tmp.vaoId));\nmemcpy(&_tmp.vboId, &vboId, sizeof(_tmp.vboId));\n\nC_return(_tmp);"))
  (define mesh-vertex-count
    (getter-with-setter
      (foreign-lambda* integer ((mesh _tmp)) "\nC_return(_tmp.vertexCount);")
      (foreign-lambda*
        void
        ((mesh _tmp) (integer _value))
        "memcpy(&_tmp.vertexCount, &_value, sizeof(_tmp.vertexCount));")))
  (define mesh-triangle-count
    (getter-with-setter
      (foreign-lambda* integer ((mesh _tmp)) "\nC_return(_tmp.triangleCount);")
      (foreign-lambda*
        void
        ((mesh _tmp) (integer _value))
        "memcpy(&_tmp.triangleCount, &_value, sizeof(_tmp.triangleCount));")))
  (define mesh-vertices
    (getter-with-setter
      (foreign-lambda*
        (c-pointer float)
        ((mesh _tmp))
        "\nC_return(_tmp.vertices);")
      (foreign-lambda*
        void
        ((mesh _tmp) (f32vector _value))
        "memcpy(&_tmp.vertices, &_value, sizeof(_tmp.vertices));")))
  (define mesh-texcoords
    (getter-with-setter
      (foreign-lambda*
        (c-pointer float)
        ((mesh _tmp))
        "\nC_return(_tmp.texcoords);")
      (foreign-lambda*
        void
        ((mesh _tmp) (f32vector _value))
        "memcpy(&_tmp.texcoords, &_value, sizeof(_tmp.texcoords));")))
  (define mesh-texcoords2
    (getter-with-setter
      (foreign-lambda*
        (c-pointer float)
        ((mesh _tmp))
        "\nC_return(_tmp.texcoords2);")
      (foreign-lambda*
        void
        ((mesh _tmp) (f32vector _value))
        "memcpy(&_tmp.texcoords2, &_value, sizeof(_tmp.texcoords2));")))
  (define mesh-normals
    (getter-with-setter
      (foreign-lambda*
        (c-pointer float)
        ((mesh _tmp))
        "\nC_return(_tmp.normals);")
      (foreign-lambda*
        void
        ((mesh _tmp) (f32vector _value))
        "memcpy(&_tmp.normals, &_value, sizeof(_tmp.normals));")))
  (define mesh-tangents
    (getter-with-setter
      (foreign-lambda*
        (c-pointer float)
        ((mesh _tmp))
        "\nC_return(_tmp.tangents);")
      (foreign-lambda*
        void
        ((mesh _tmp) (f32vector _value))
        "memcpy(&_tmp.tangents, &_value, sizeof(_tmp.tangents));")))
  (define mesh-colors
    (getter-with-setter
      (foreign-lambda*
        (c-pointer unsigned-char)
        ((mesh _tmp))
        "\nC_return(_tmp.colors);")
      (foreign-lambda*
        void
        ((mesh _tmp) ((c-pointer unsigned-char) _value))
        "memcpy(&_tmp.colors, &_value, sizeof(_tmp.colors));")))
  (define mesh-indices
    (getter-with-setter
      (foreign-lambda*
        (c-pointer unsigned-short)
        ((mesh _tmp))
        "\nC_return(_tmp.indices);")
      (foreign-lambda*
        void
        ((mesh _tmp) ((c-pointer unsigned-short) _value))
        "memcpy(&_tmp.indices, &_value, sizeof(_tmp.indices));")))
  (define mesh-bone-count
    (getter-with-setter
      (foreign-lambda* integer ((mesh _tmp)) "\nC_return(_tmp.boneCount);")
      (foreign-lambda*
        void
        ((mesh _tmp) (integer _value))
        "memcpy(&_tmp.boneCount, &_value, sizeof(_tmp.boneCount));")))
  (define mesh-bone-indices
    (getter-with-setter
      (foreign-lambda*
        (c-pointer unsigned-char)
        ((mesh _tmp))
        "\nC_return(_tmp.boneIndices);")
      (foreign-lambda*
        void
        ((mesh _tmp) ((c-pointer unsigned-char) _value))
        "memcpy(&_tmp.boneIndices, &_value, sizeof(_tmp.boneIndices));")))
  (define mesh-bone-weights
    (getter-with-setter
      (foreign-lambda*
        (c-pointer float)
        ((mesh _tmp))
        "\nC_return(_tmp.boneWeights);")
      (foreign-lambda*
        void
        ((mesh _tmp) (f32vector _value))
        "memcpy(&_tmp.boneWeights, &_value, sizeof(_tmp.boneWeights));")))
  (define mesh-anim-vertices
    (getter-with-setter
      (foreign-lambda*
        (c-pointer float)
        ((mesh _tmp))
        "\nC_return(_tmp.animVertices);")
      (foreign-lambda*
        void
        ((mesh _tmp) (f32vector _value))
        "memcpy(&_tmp.animVertices, &_value, sizeof(_tmp.animVertices));")))
  (define mesh-anim-normals
    (getter-with-setter
      (foreign-lambda*
        (c-pointer float)
        ((mesh _tmp))
        "\nC_return(_tmp.animNormals);")
      (foreign-lambda*
        void
        ((mesh _tmp) (f32vector _value))
        "memcpy(&_tmp.animNormals, &_value, sizeof(_tmp.animNormals));")))
  (define mesh-vao-id
    (getter-with-setter
      (foreign-lambda*
        unsigned-integer
        ((mesh _tmp))
        "\nC_return(_tmp.vaoId);")
      (foreign-lambda*
        void
        ((mesh _tmp) (unsigned-integer _value))
        "memcpy(&_tmp.vaoId, &_value, sizeof(_tmp.vaoId));")))
  (define mesh-vbo-id
    (getter-with-setter
      (foreign-lambda*
        (c-pointer unsigned-integer)
        ((mesh _tmp))
        "\nC_return(_tmp.vboId);")
      (foreign-lambda*
        void
        ((mesh _tmp) (u32vector _value))
        "memcpy(&_tmp.vboId, &_value, sizeof(_tmp.vboId));"))))
(begin
  (define-foreign-type shader (struct ("Shader")))
  (define make-shader
    (foreign-lambda*
      shader
      ((unsigned-integer id) (s32vector locs))
      "Shader _tmp = { 0 };memcpy(&_tmp.id, &id, sizeof(_tmp.id));\nmemcpy(&_tmp.locs, &locs, sizeof(_tmp.locs));\n\nC_return(_tmp);"))
  (define shader-id
    (getter-with-setter
      (foreign-lambda* unsigned-integer ((shader _tmp)) "\nC_return(_tmp.id);")
      (foreign-lambda*
        void
        ((shader _tmp) (unsigned-integer _value))
        "memcpy(&_tmp.id, &_value, sizeof(_tmp.id));")))
  (define shader-locs
    (getter-with-setter
      (foreign-lambda*
        (c-pointer integer)
        ((shader _tmp))
        "\nC_return(_tmp.locs);")
      (foreign-lambda*
        void
        ((shader _tmp) (s32vector _value))
        "memcpy(&_tmp.locs, &_value, sizeof(_tmp.locs));"))))
(begin
  (define-foreign-type material-map (struct ("MaterialMap")))
  (define make-material-map
    (foreign-lambda*
      material-map
      ((texture-2d texture) (color color) (float value))
      "MaterialMap _tmp = { 0 };memcpy(&_tmp.texture, &texture, sizeof(_tmp.texture));\nmemcpy(&_tmp.color, &color, sizeof(_tmp.color));\nmemcpy(&_tmp.value, &value, sizeof(_tmp.value));\n\nC_return(_tmp);"))
  (define material-map-texture
    (getter-with-setter
      (foreign-lambda*
        texture-2d
        ((material-map _tmp))
        "\nC_return(_tmp.texture);")
      (foreign-lambda*
        void
        ((material-map _tmp) (texture-2d _value))
        "memcpy(&_tmp.texture, &_value, sizeof(_tmp.texture));")))
  (define material-map-color
    (getter-with-setter
      (foreign-lambda* color ((material-map _tmp)) "\nC_return(_tmp.color);")
      (foreign-lambda*
        void
        ((material-map _tmp) (color _value))
        "memcpy(&_tmp.color, &_value, sizeof(_tmp.color));")))
  (define material-map-value
    (getter-with-setter
      (foreign-lambda* float ((material-map _tmp)) "\nC_return(_tmp.value);")
      (foreign-lambda*
        void
        ((material-map _tmp) (float _value))
        "memcpy(&_tmp.value, &_value, sizeof(_tmp.value));"))))
(begin
  (define-foreign-type material (struct ("Material")))
  (define make-material
    (foreign-lambda*
      material
      ((shader shader)
       ((c-pointer (struct ("MaterialMap"))) maps)
       (f32vector params))
      "Material _tmp = { 0 };memcpy(&_tmp.shader, &shader, sizeof(_tmp.shader));\nmemcpy(&_tmp.maps, &maps, sizeof(_tmp.maps));\nmemcpy(&_tmp.params, &params, sizeof(_tmp.params));\n\nC_return(_tmp);"))
  (define material-shader
    (getter-with-setter
      (foreign-lambda* shader ((material _tmp)) "\nC_return(_tmp.shader);")
      (foreign-lambda*
        void
        ((material _tmp) (shader _value))
        "memcpy(&_tmp.shader, &_value, sizeof(_tmp.shader));")))
  (define material-maps
    (getter-with-setter
      (foreign-lambda*
        (c-pointer (struct ("MaterialMap")))
        ((material _tmp))
        "\nC_return(_tmp.maps);")
      (foreign-lambda*
        void
        ((material _tmp) ((c-pointer (struct ("MaterialMap"))) _value))
        "memcpy(&_tmp.maps, &_value, sizeof(_tmp.maps));")))
  (define material-params
    (getter-with-setter
      (foreign-lambda*
        (c-pointer float)
        ((material _tmp))
        "\nC_return(_tmp.params);")
      (foreign-lambda*
        void
        ((material _tmp) (f32vector _value))
        "memcpy(&_tmp.params, &_value, sizeof(_tmp.params));"))))
(begin
  (define-foreign-type transform (struct ("Transform")))
  (define make-transform
    (foreign-lambda*
      transform
      ((vector3 translation) (quaternion rotation) (vector3 scale))
      "Transform _tmp = { 0 };memcpy(&_tmp.translation, &translation, sizeof(_tmp.translation));\nmemcpy(&_tmp.rotation, &rotation, sizeof(_tmp.rotation));\nmemcpy(&_tmp.scale, &scale, sizeof(_tmp.scale));\n\nC_return(_tmp);"))
  (define transform-translation
    (getter-with-setter
      (foreign-lambda*
        vector3
        ((transform _tmp))
        "\nC_return(_tmp.translation);")
      (foreign-lambda*
        void
        ((transform _tmp) (vector3 _value))
        "memcpy(&_tmp.translation, &_value, sizeof(_tmp.translation));")))
  (define transform-rotation
    (getter-with-setter
      (foreign-lambda*
        quaternion
        ((transform _tmp))
        "\nC_return(_tmp.rotation);")
      (foreign-lambda*
        void
        ((transform _tmp) (quaternion _value))
        "memcpy(&_tmp.rotation, &_value, sizeof(_tmp.rotation));")))
  (define transform-scale
    (getter-with-setter
      (foreign-lambda* vector3 ((transform _tmp)) "\nC_return(_tmp.scale);")
      (foreign-lambda*
        void
        ((transform _tmp) (vector3 _value))
        "memcpy(&_tmp.scale, &_value, sizeof(_tmp.scale));"))))
(begin
  (define-foreign-type bone-info (struct ("BoneInfo")))
  (define make-bone-info
    (foreign-lambda*
      bone-info
      ((c-string name) (integer parent))
      "BoneInfo _tmp = { 0 };memcpy(&_tmp.name, &name, sizeof(_tmp.name));\nmemcpy(&_tmp.parent, &parent, sizeof(_tmp.parent));\n\nC_return(_tmp);"))
  (define bone-info-name
    (getter-with-setter
      (foreign-lambda* c-string ((bone-info _tmp)) "\nC_return(_tmp.name);")
      (foreign-lambda*
        void
        ((bone-info _tmp) (c-string _value))
        "memcpy(&_tmp.name, &_value, sizeof(_tmp.name));")))
  (define bone-info-parent
    (getter-with-setter
      (foreign-lambda* integer ((bone-info _tmp)) "\nC_return(_tmp.parent);")
      (foreign-lambda*
        void
        ((bone-info _tmp) (integer _value))
        "memcpy(&_tmp.parent, &_value, sizeof(_tmp.parent));"))))
(begin
  (define-foreign-type model-skeleton (struct ("ModelSkeleton")))
  (define make-model-skeleton
    (foreign-lambda*
      model-skeleton
      ((unsigned-integer boneCount)
       ((c-pointer (struct ("BoneInfo"))) bones)
       (model-anim-pose bindPose))
      "ModelSkeleton _tmp = { 0 };memcpy(&_tmp.boneCount, &boneCount, sizeof(_tmp.boneCount));\nmemcpy(&_tmp.bones, &bones, sizeof(_tmp.bones));\nmemcpy(&_tmp.bindPose, &bindPose, sizeof(_tmp.bindPose));\n\nC_return(_tmp);"))
  (define model-skeleton-bone-count
    (getter-with-setter
      (foreign-lambda*
        unsigned-integer
        ((model-skeleton _tmp))
        "\nC_return(_tmp.boneCount);")
      (foreign-lambda*
        void
        ((model-skeleton _tmp) (unsigned-integer _value))
        "memcpy(&_tmp.boneCount, &_value, sizeof(_tmp.boneCount));")))
  (define model-skeleton-bones
    (getter-with-setter
      (foreign-lambda*
        (c-pointer (struct ("BoneInfo")))
        ((model-skeleton _tmp))
        "\nC_return(_tmp.bones);")
      (foreign-lambda*
        void
        ((model-skeleton _tmp) ((c-pointer (struct ("BoneInfo"))) _value))
        "memcpy(&_tmp.bones, &_value, sizeof(_tmp.bones));")))
  (define model-skeleton-bind-pose
    (getter-with-setter
      (foreign-lambda*
        model-anim-pose
        ((model-skeleton _tmp))
        "\nC_return(_tmp.bindPose);")
      (foreign-lambda*
        void
        ((model-skeleton _tmp) (model-anim-pose _value))
        "memcpy(&_tmp.bindPose, &_value, sizeof(_tmp.bindPose));"))))
(begin
  (define-foreign-type model (struct ("Model")))
  (define make-model
    (foreign-lambda*
      model
      ((matrix transform)
       (integer meshCount)
       (integer materialCount)
       ((c-pointer (struct ("Mesh"))) meshes)
       ((c-pointer (struct ("Material"))) materials)
       (s32vector meshMaterial)
       (model-skeleton skeleton)
       (model-anim-pose currentPose)
       ((c-pointer (struct ("Matrix"))) boneMatrices))
      "Model _tmp = { 0 };memcpy(&_tmp.transform, &transform, sizeof(_tmp.transform));\nmemcpy(&_tmp.meshCount, &meshCount, sizeof(_tmp.meshCount));\nmemcpy(&_tmp.materialCount, &materialCount, sizeof(_tmp.materialCount));\nmemcpy(&_tmp.meshes, &meshes, sizeof(_tmp.meshes));\nmemcpy(&_tmp.materials, &materials, sizeof(_tmp.materials));\nmemcpy(&_tmp.meshMaterial, &meshMaterial, sizeof(_tmp.meshMaterial));\nmemcpy(&_tmp.skeleton, &skeleton, sizeof(_tmp.skeleton));\nmemcpy(&_tmp.currentPose, &currentPose, sizeof(_tmp.currentPose));\nmemcpy(&_tmp.boneMatrices, &boneMatrices, sizeof(_tmp.boneMatrices));\n\nC_return(_tmp);"))
  (define model-transform
    (getter-with-setter
      (foreign-lambda* matrix ((model _tmp)) "\nC_return(_tmp.transform);")
      (foreign-lambda*
        void
        ((model _tmp) (matrix _value))
        "memcpy(&_tmp.transform, &_value, sizeof(_tmp.transform));")))
  (define model-mesh-count
    (getter-with-setter
      (foreign-lambda* integer ((model _tmp)) "\nC_return(_tmp.meshCount);")
      (foreign-lambda*
        void
        ((model _tmp) (integer _value))
        "memcpy(&_tmp.meshCount, &_value, sizeof(_tmp.meshCount));")))
  (define model-material-count
    (getter-with-setter
      (foreign-lambda*
        integer
        ((model _tmp))
        "\nC_return(_tmp.materialCount);")
      (foreign-lambda*
        void
        ((model _tmp) (integer _value))
        "memcpy(&_tmp.materialCount, &_value, sizeof(_tmp.materialCount));")))
  (define model-meshes
    (getter-with-setter
      (foreign-lambda*
        (c-pointer (struct ("Mesh")))
        ((model _tmp))
        "\nC_return(_tmp.meshes);")
      (foreign-lambda*
        void
        ((model _tmp) ((c-pointer (struct ("Mesh"))) _value))
        "memcpy(&_tmp.meshes, &_value, sizeof(_tmp.meshes));")))
  (define model-materials
    (getter-with-setter
      (foreign-lambda*
        (c-pointer (struct ("Material")))
        ((model _tmp))
        "\nC_return(_tmp.materials);")
      (foreign-lambda*
        void
        ((model _tmp) ((c-pointer (struct ("Material"))) _value))
        "memcpy(&_tmp.materials, &_value, sizeof(_tmp.materials));")))
  (define model-mesh-material
    (getter-with-setter
      (foreign-lambda*
        (c-pointer integer)
        ((model _tmp))
        "\nC_return(_tmp.meshMaterial);")
      (foreign-lambda*
        void
        ((model _tmp) (s32vector _value))
        "memcpy(&_tmp.meshMaterial, &_value, sizeof(_tmp.meshMaterial));")))
  (define model-skeleton
    (getter-with-setter
      (foreign-lambda*
        model-skeleton
        ((model _tmp))
        "\nC_return(_tmp.skeleton);")
      (foreign-lambda*
        void
        ((model _tmp) (model-skeleton _value))
        "memcpy(&_tmp.skeleton, &_value, sizeof(_tmp.skeleton));")))
  (define model-current-pose
    (getter-with-setter
      (foreign-lambda*
        model-anim-pose
        ((model _tmp))
        "\nC_return(_tmp.currentPose);")
      (foreign-lambda*
        void
        ((model _tmp) (model-anim-pose _value))
        "memcpy(&_tmp.currentPose, &_value, sizeof(_tmp.currentPose));")))
  (define model-bone-matrices
    (getter-with-setter
      (foreign-lambda*
        (c-pointer (struct ("Matrix")))
        ((model _tmp))
        "\nC_return(_tmp.boneMatrices);")
      (foreign-lambda*
        void
        ((model _tmp) ((c-pointer (struct ("Matrix"))) _value))
        "memcpy(&_tmp.boneMatrices, &_value, sizeof(_tmp.boneMatrices));"))))
(begin
  (define-foreign-type model-animation (struct ("ModelAnimation")))
  (define make-model-animation
    (foreign-lambda*
      model-animation
      ((c-string name)
       (unsigned-integer boneCount)
       (integer keyframeCount)
       ((c-pointer (struct ("ModelAnimPose"))) keyframePoses))
      "ModelAnimation _tmp = { 0 };memcpy(&_tmp.name, &name, sizeof(_tmp.name));\nmemcpy(&_tmp.boneCount, &boneCount, sizeof(_tmp.boneCount));\nmemcpy(&_tmp.keyframeCount, &keyframeCount, sizeof(_tmp.keyframeCount));\nmemcpy(&_tmp.keyframePoses, &keyframePoses, sizeof(_tmp.keyframePoses));\n\nC_return(_tmp);"))
  (define model-animation-name
    (getter-with-setter
      (foreign-lambda*
        c-string
        ((model-animation _tmp))
        "\nC_return(_tmp.name);")
      (foreign-lambda*
        void
        ((model-animation _tmp) (c-string _value))
        "memcpy(&_tmp.name, &_value, sizeof(_tmp.name));")))
  (define model-animation-bone-count
    (getter-with-setter
      (foreign-lambda*
        unsigned-integer
        ((model-animation _tmp))
        "\nC_return(_tmp.boneCount);")
      (foreign-lambda*
        void
        ((model-animation _tmp) (unsigned-integer _value))
        "memcpy(&_tmp.boneCount, &_value, sizeof(_tmp.boneCount));")))
  (define model-animation-keyframe-count
    (getter-with-setter
      (foreign-lambda*
        integer
        ((model-animation _tmp))
        "\nC_return(_tmp.keyframeCount);")
      (foreign-lambda*
        void
        ((model-animation _tmp) (integer _value))
        "memcpy(&_tmp.keyframeCount, &_value, sizeof(_tmp.keyframeCount));")))
  (define model-animation-keyframe-poses
    (getter-with-setter
      (foreign-lambda*
        (c-pointer (struct ("ModelAnimPose")))
        ((model-animation _tmp))
        "\nC_return(_tmp.keyframePoses);")
      (foreign-lambda*
        void
        ((model-animation _tmp)
         ((c-pointer (struct ("ModelAnimPose"))) _value))
        "memcpy(&_tmp.keyframePoses, &_value, sizeof(_tmp.keyframePoses));"))))
(begin
  (define-foreign-type ray (struct ("Ray")))
  (define make-ray
    (foreign-lambda*
      ray
      ((vector3 position) (vector3 direction))
      "Ray _tmp = { 0 };memcpy(&_tmp.position, &position, sizeof(_tmp.position));\nmemcpy(&_tmp.direction, &direction, sizeof(_tmp.direction));\n\nC_return(_tmp);"))
  (define ray-position
    (getter-with-setter
      (foreign-lambda* vector3 ((ray _tmp)) "\nC_return(_tmp.position);")
      (foreign-lambda*
        void
        ((ray _tmp) (vector3 _value))
        "memcpy(&_tmp.position, &_value, sizeof(_tmp.position));")))
  (define ray-direction
    (getter-with-setter
      (foreign-lambda* vector3 ((ray _tmp)) "\nC_return(_tmp.direction);")
      (foreign-lambda*
        void
        ((ray _tmp) (vector3 _value))
        "memcpy(&_tmp.direction, &_value, sizeof(_tmp.direction));"))))
(begin
  (define-foreign-type ray-collision (struct ("RayCollision")))
  (define make-ray-collision
    (foreign-lambda*
      ray-collision
      ((bool hit) (float distance) (vector3 point) (vector3 normal))
      "RayCollision _tmp = { 0 };memcpy(&_tmp.hit, &hit, sizeof(_tmp.hit));\nmemcpy(&_tmp.distance, &distance, sizeof(_tmp.distance));\nmemcpy(&_tmp.point, &point, sizeof(_tmp.point));\nmemcpy(&_tmp.normal, &normal, sizeof(_tmp.normal));\n\nC_return(_tmp);"))
  (define ray-collision-hit
    (getter-with-setter
      (foreign-lambda* bool ((ray-collision _tmp)) "\nC_return(_tmp.hit);")
      (foreign-lambda*
        void
        ((ray-collision _tmp) (bool _value))
        "memcpy(&_tmp.hit, &_value, sizeof(_tmp.hit));")))
  (define ray-collision-distance
    (getter-with-setter
      (foreign-lambda*
        float
        ((ray-collision _tmp))
        "\nC_return(_tmp.distance);")
      (foreign-lambda*
        void
        ((ray-collision _tmp) (float _value))
        "memcpy(&_tmp.distance, &_value, sizeof(_tmp.distance));")))
  (define ray-collision-point
    (getter-with-setter
      (foreign-lambda*
        vector3
        ((ray-collision _tmp))
        "\nC_return(_tmp.point);")
      (foreign-lambda*
        void
        ((ray-collision _tmp) (vector3 _value))
        "memcpy(&_tmp.point, &_value, sizeof(_tmp.point));")))
  (define ray-collision-normal
    (getter-with-setter
      (foreign-lambda*
        vector3
        ((ray-collision _tmp))
        "\nC_return(_tmp.normal);")
      (foreign-lambda*
        void
        ((ray-collision _tmp) (vector3 _value))
        "memcpy(&_tmp.normal, &_value, sizeof(_tmp.normal));"))))
(begin
  (define-foreign-type bounding-box (struct ("BoundingBox")))
  (define make-bounding-box
    (foreign-lambda*
      bounding-box
      ((vector3 min) (vector3 max))
      "BoundingBox _tmp = { 0 };memcpy(&_tmp.min, &min, sizeof(_tmp.min));\nmemcpy(&_tmp.max, &max, sizeof(_tmp.max));\n\nC_return(_tmp);"))
  (define bounding-box-min
    (getter-with-setter
      (foreign-lambda* vector3 ((bounding-box _tmp)) "\nC_return(_tmp.min);")
      (foreign-lambda*
        void
        ((bounding-box _tmp) (vector3 _value))
        "memcpy(&_tmp.min, &_value, sizeof(_tmp.min));")))
  (define bounding-box-max
    (getter-with-setter
      (foreign-lambda* vector3 ((bounding-box _tmp)) "\nC_return(_tmp.max);")
      (foreign-lambda*
        void
        ((bounding-box _tmp) (vector3 _value))
        "memcpy(&_tmp.max, &_value, sizeof(_tmp.max));"))))
(begin
  (define-foreign-type wave (struct ("Wave")))
  (define make-wave
    (foreign-lambda*
      wave
      ((unsigned-integer frameCount)
       (unsigned-integer sampleRate)
       (unsigned-integer sampleSize)
       (unsigned-integer channels)
       ((c-pointer void) data))
      "Wave _tmp = { 0 };memcpy(&_tmp.frameCount, &frameCount, sizeof(_tmp.frameCount));\nmemcpy(&_tmp.sampleRate, &sampleRate, sizeof(_tmp.sampleRate));\nmemcpy(&_tmp.sampleSize, &sampleSize, sizeof(_tmp.sampleSize));\nmemcpy(&_tmp.channels, &channels, sizeof(_tmp.channels));\nmemcpy(&_tmp.data, &data, sizeof(_tmp.data));\n\nC_return(_tmp);"))
  (define wave-frame-count
    (getter-with-setter
      (foreign-lambda*
        unsigned-integer
        ((wave _tmp))
        "\nC_return(_tmp.frameCount);")
      (foreign-lambda*
        void
        ((wave _tmp) (unsigned-integer _value))
        "memcpy(&_tmp.frameCount, &_value, sizeof(_tmp.frameCount));")))
  (define wave-sample-rate
    (getter-with-setter
      (foreign-lambda*
        unsigned-integer
        ((wave _tmp))
        "\nC_return(_tmp.sampleRate);")
      (foreign-lambda*
        void
        ((wave _tmp) (unsigned-integer _value))
        "memcpy(&_tmp.sampleRate, &_value, sizeof(_tmp.sampleRate));")))
  (define wave-sample-size
    (getter-with-setter
      (foreign-lambda*
        unsigned-integer
        ((wave _tmp))
        "\nC_return(_tmp.sampleSize);")
      (foreign-lambda*
        void
        ((wave _tmp) (unsigned-integer _value))
        "memcpy(&_tmp.sampleSize, &_value, sizeof(_tmp.sampleSize));")))
  (define wave-channels
    (getter-with-setter
      (foreign-lambda*
        unsigned-integer
        ((wave _tmp))
        "\nC_return(_tmp.channels);")
      (foreign-lambda*
        void
        ((wave _tmp) (unsigned-integer _value))
        "memcpy(&_tmp.channels, &_value, sizeof(_tmp.channels));")))
  (define wave-data
    (getter-with-setter
      (foreign-lambda* (c-pointer void) ((wave _tmp)) "\nC_return(_tmp.data);")
      (foreign-lambda*
        void
        ((wave _tmp) ((c-pointer void) _value))
        "memcpy(&_tmp.data, &_value, sizeof(_tmp.data));"))))
(begin
  (define-foreign-type sound (struct ("Sound")))
  (define make-sound
    (foreign-lambda*
      sound
      ((audio-stream stream) (unsigned-integer frameCount))
      "Sound _tmp = { 0 };memcpy(&_tmp.stream, &stream, sizeof(_tmp.stream));\nmemcpy(&_tmp.frameCount, &frameCount, sizeof(_tmp.frameCount));\n\nC_return(_tmp);"))
  (define sound-stream
    (getter-with-setter
      (foreign-lambda* audio-stream ((sound _tmp)) "\nC_return(_tmp.stream);")
      (foreign-lambda*
        void
        ((sound _tmp) (audio-stream _value))
        "memcpy(&_tmp.stream, &_value, sizeof(_tmp.stream));")))
  (define sound-frame-count
    (getter-with-setter
      (foreign-lambda*
        unsigned-integer
        ((sound _tmp))
        "\nC_return(_tmp.frameCount);")
      (foreign-lambda*
        void
        ((sound _tmp) (unsigned-integer _value))
        "memcpy(&_tmp.frameCount, &_value, sizeof(_tmp.frameCount));"))))
(begin
  (define-foreign-type music (struct ("Music")))
  (define make-music
    (foreign-lambda*
      music
      ((audio-stream stream)
       (unsigned-integer frameCount)
       (bool looping)
       (integer ctxType)
       ((c-pointer void) ctxData))
      "Music _tmp = { 0 };memcpy(&_tmp.stream, &stream, sizeof(_tmp.stream));\nmemcpy(&_tmp.frameCount, &frameCount, sizeof(_tmp.frameCount));\nmemcpy(&_tmp.looping, &looping, sizeof(_tmp.looping));\nmemcpy(&_tmp.ctxType, &ctxType, sizeof(_tmp.ctxType));\nmemcpy(&_tmp.ctxData, &ctxData, sizeof(_tmp.ctxData));\n\nC_return(_tmp);"))
  (define music-stream
    (getter-with-setter
      (foreign-lambda* audio-stream ((music _tmp)) "\nC_return(_tmp.stream);")
      (foreign-lambda*
        void
        ((music _tmp) (audio-stream _value))
        "memcpy(&_tmp.stream, &_value, sizeof(_tmp.stream));")))
  (define music-frame-count
    (getter-with-setter
      (foreign-lambda*
        unsigned-integer
        ((music _tmp))
        "\nC_return(_tmp.frameCount);")
      (foreign-lambda*
        void
        ((music _tmp) (unsigned-integer _value))
        "memcpy(&_tmp.frameCount, &_value, sizeof(_tmp.frameCount));")))
  (define music-looping
    (getter-with-setter
      (foreign-lambda* bool ((music _tmp)) "\nC_return(_tmp.looping);")
      (foreign-lambda*
        void
        ((music _tmp) (bool _value))
        "memcpy(&_tmp.looping, &_value, sizeof(_tmp.looping));")))
  (define music-ctx-type
    (getter-with-setter
      (foreign-lambda* integer ((music _tmp)) "\nC_return(_tmp.ctxType);")
      (foreign-lambda*
        void
        ((music _tmp) (integer _value))
        "memcpy(&_tmp.ctxType, &_value, sizeof(_tmp.ctxType));")))
  (define music-ctx-data
    (getter-with-setter
      (foreign-lambda*
        (c-pointer void)
        ((music _tmp))
        "\nC_return(_tmp.ctxData);")
      (foreign-lambda*
        void
        ((music _tmp) ((c-pointer void) _value))
        "memcpy(&_tmp.ctxData, &_value, sizeof(_tmp.ctxData));"))))
(begin
  (define-foreign-type vr-device-info (struct ("VrDeviceInfo")))
  (define make-vr-device-info
    (foreign-lambda*
      vr-device-info
      ((integer hResolution)
       (integer vResolution)
       (float hScreenSize)
       (float vScreenSize)
       (float eyeToScreenDistance)
       (float lensSeparationDistance)
       (float interpupillaryDistance)
       (f32vector lensDistortionValues)
       (f32vector chromaAbCorrection))
      "VrDeviceInfo _tmp = { 0 };memcpy(&_tmp.hResolution, &hResolution, sizeof(_tmp.hResolution));\nmemcpy(&_tmp.vResolution, &vResolution, sizeof(_tmp.vResolution));\nmemcpy(&_tmp.hScreenSize, &hScreenSize, sizeof(_tmp.hScreenSize));\nmemcpy(&_tmp.vScreenSize, &vScreenSize, sizeof(_tmp.vScreenSize));\nmemcpy(&_tmp.eyeToScreenDistance, &eyeToScreenDistance, sizeof(_tmp.eyeToScreenDistance));\nmemcpy(&_tmp.lensSeparationDistance, &lensSeparationDistance, sizeof(_tmp.lensSeparationDistance));\nmemcpy(&_tmp.interpupillaryDistance, &interpupillaryDistance, sizeof(_tmp.interpupillaryDistance));\nmemcpy(&_tmp.lensDistortionValues, &lensDistortionValues, sizeof(_tmp.lensDistortionValues));\nmemcpy(&_tmp.chromaAbCorrection, &chromaAbCorrection, sizeof(_tmp.chromaAbCorrection));\n\nC_return(_tmp);"))
  (define vr-device-info-h-resolution
    (getter-with-setter
      (foreign-lambda*
        integer
        ((vr-device-info _tmp))
        "\nC_return(_tmp.hResolution);")
      (foreign-lambda*
        void
        ((vr-device-info _tmp) (integer _value))
        "memcpy(&_tmp.hResolution, &_value, sizeof(_tmp.hResolution));")))
  (define vr-device-info-v-resolution
    (getter-with-setter
      (foreign-lambda*
        integer
        ((vr-device-info _tmp))
        "\nC_return(_tmp.vResolution);")
      (foreign-lambda*
        void
        ((vr-device-info _tmp) (integer _value))
        "memcpy(&_tmp.vResolution, &_value, sizeof(_tmp.vResolution));")))
  (define vr-device-info-h-screen-size
    (getter-with-setter
      (foreign-lambda*
        float
        ((vr-device-info _tmp))
        "\nC_return(_tmp.hScreenSize);")
      (foreign-lambda*
        void
        ((vr-device-info _tmp) (float _value))
        "memcpy(&_tmp.hScreenSize, &_value, sizeof(_tmp.hScreenSize));")))
  (define vr-device-info-v-screen-size
    (getter-with-setter
      (foreign-lambda*
        float
        ((vr-device-info _tmp))
        "\nC_return(_tmp.vScreenSize);")
      (foreign-lambda*
        void
        ((vr-device-info _tmp) (float _value))
        "memcpy(&_tmp.vScreenSize, &_value, sizeof(_tmp.vScreenSize));")))
  (define vr-device-info-eye-to-screen-distance
    (getter-with-setter
      (foreign-lambda*
        float
        ((vr-device-info _tmp))
        "\nC_return(_tmp.eyeToScreenDistance);")
      (foreign-lambda*
        void
        ((vr-device-info _tmp) (float _value))
        "memcpy(&_tmp.eyeToScreenDistance, &_value, sizeof(_tmp.eyeToScreenDistance));")))
  (define vr-device-info-lens-separation-distance
    (getter-with-setter
      (foreign-lambda*
        float
        ((vr-device-info _tmp))
        "\nC_return(_tmp.lensSeparationDistance);")
      (foreign-lambda*
        void
        ((vr-device-info _tmp) (float _value))
        "memcpy(&_tmp.lensSeparationDistance, &_value, sizeof(_tmp.lensSeparationDistance));")))
  (define vr-device-info-interpupillary-distance
    (getter-with-setter
      (foreign-lambda*
        float
        ((vr-device-info _tmp))
        "\nC_return(_tmp.interpupillaryDistance);")
      (foreign-lambda*
        void
        ((vr-device-info _tmp) (float _value))
        "memcpy(&_tmp.interpupillaryDistance, &_value, sizeof(_tmp.interpupillaryDistance));")))
  (define vr-device-info-lens-distortion-values
    (getter-with-setter
      (foreign-lambda*
        (c-pointer float)
        ((vr-device-info _tmp))
        "\nC_return(_tmp.lensDistortionValues);")
      (foreign-lambda*
        void
        ((vr-device-info _tmp) (f32vector _value))
        "memcpy(&_tmp.lensDistortionValues, &_value, sizeof(_tmp.lensDistortionValues));")))
  (define vr-device-info-chroma-ab-correction
    (getter-with-setter
      (foreign-lambda*
        (c-pointer float)
        ((vr-device-info _tmp))
        "\nC_return(_tmp.chromaAbCorrection);")
      (foreign-lambda*
        void
        ((vr-device-info _tmp) (f32vector _value))
        "memcpy(&_tmp.chromaAbCorrection, &_value, sizeof(_tmp.chromaAbCorrection));"))))
(begin
  (define-foreign-type vr-stereo-config (struct ("VrStereoConfig")))
  (define make-vr-stereo-config
    (foreign-lambda*
      vr-stereo-config
      (((c-pointer (struct ("Matrix"))) projection)
       ((c-pointer (struct ("Matrix"))) viewOffset)
       (f32vector leftLensCenter)
       (f32vector rightLensCenter)
       (f32vector leftScreenCenter)
       (f32vector rightScreenCenter)
       (f32vector scale)
       (f32vector scaleIn))
      "VrStereoConfig _tmp = { 0 };memcpy(&_tmp.projection, &projection, sizeof(_tmp.projection));\nmemcpy(&_tmp.viewOffset, &viewOffset, sizeof(_tmp.viewOffset));\nmemcpy(&_tmp.leftLensCenter, &leftLensCenter, sizeof(_tmp.leftLensCenter));\nmemcpy(&_tmp.rightLensCenter, &rightLensCenter, sizeof(_tmp.rightLensCenter));\nmemcpy(&_tmp.leftScreenCenter, &leftScreenCenter, sizeof(_tmp.leftScreenCenter));\nmemcpy(&_tmp.rightScreenCenter, &rightScreenCenter, sizeof(_tmp.rightScreenCenter));\nmemcpy(&_tmp.scale, &scale, sizeof(_tmp.scale));\nmemcpy(&_tmp.scaleIn, &scaleIn, sizeof(_tmp.scaleIn));\n\nC_return(_tmp);"))
  (define vr-stereo-config-projection
    (getter-with-setter
      (foreign-lambda*
        (c-pointer (struct ("Matrix")))
        ((vr-stereo-config _tmp))
        "\nC_return(_tmp.projection);")
      (foreign-lambda*
        void
        ((vr-stereo-config _tmp) ((c-pointer (struct ("Matrix"))) _value))
        "memcpy(&_tmp.projection, &_value, sizeof(_tmp.projection));")))
  (define vr-stereo-config-view-offset
    (getter-with-setter
      (foreign-lambda*
        (c-pointer (struct ("Matrix")))
        ((vr-stereo-config _tmp))
        "\nC_return(_tmp.viewOffset);")
      (foreign-lambda*
        void
        ((vr-stereo-config _tmp) ((c-pointer (struct ("Matrix"))) _value))
        "memcpy(&_tmp.viewOffset, &_value, sizeof(_tmp.viewOffset));")))
  (define vr-stereo-config-left-lens-center
    (getter-with-setter
      (foreign-lambda*
        (c-pointer float)
        ((vr-stereo-config _tmp))
        "\nC_return(_tmp.leftLensCenter);")
      (foreign-lambda*
        void
        ((vr-stereo-config _tmp) (f32vector _value))
        "memcpy(&_tmp.leftLensCenter, &_value, sizeof(_tmp.leftLensCenter));")))
  (define vr-stereo-config-right-lens-center
    (getter-with-setter
      (foreign-lambda*
        (c-pointer float)
        ((vr-stereo-config _tmp))
        "\nC_return(_tmp.rightLensCenter);")
      (foreign-lambda*
        void
        ((vr-stereo-config _tmp) (f32vector _value))
        "memcpy(&_tmp.rightLensCenter, &_value, sizeof(_tmp.rightLensCenter));")))
  (define vr-stereo-config-left-screen-center
    (getter-with-setter
      (foreign-lambda*
        (c-pointer float)
        ((vr-stereo-config _tmp))
        "\nC_return(_tmp.leftScreenCenter);")
      (foreign-lambda*
        void
        ((vr-stereo-config _tmp) (f32vector _value))
        "memcpy(&_tmp.leftScreenCenter, &_value, sizeof(_tmp.leftScreenCenter));")))
  (define vr-stereo-config-right-screen-center
    (getter-with-setter
      (foreign-lambda*
        (c-pointer float)
        ((vr-stereo-config _tmp))
        "\nC_return(_tmp.rightScreenCenter);")
      (foreign-lambda*
        void
        ((vr-stereo-config _tmp) (f32vector _value))
        "memcpy(&_tmp.rightScreenCenter, &_value, sizeof(_tmp.rightScreenCenter));")))
  (define vr-stereo-config-scale
    (getter-with-setter
      (foreign-lambda*
        (c-pointer float)
        ((vr-stereo-config _tmp))
        "\nC_return(_tmp.scale);")
      (foreign-lambda*
        void
        ((vr-stereo-config _tmp) (f32vector _value))
        "memcpy(&_tmp.scale, &_value, sizeof(_tmp.scale));")))
  (define vr-stereo-config-scale-in
    (getter-with-setter
      (foreign-lambda*
        (c-pointer float)
        ((vr-stereo-config _tmp))
        "\nC_return(_tmp.scaleIn);")
      (foreign-lambda*
        void
        ((vr-stereo-config _tmp) (f32vector _value))
        "memcpy(&_tmp.scaleIn, &_value, sizeof(_tmp.scaleIn));"))))
(begin
  (define-foreign-type file-path-list (struct ("FilePathList")))
  (define make-file-path-list
    (foreign-lambda*
      file-path-list
      ((unsigned-integer count) ((c-pointer (c-pointer char)) paths))
      "FilePathList _tmp = { 0 };memcpy(&_tmp.count, &count, sizeof(_tmp.count));\nmemcpy(&_tmp.paths, &paths, sizeof(_tmp.paths));\n\nC_return(_tmp);"))
  (define file-path-list-count
    (getter-with-setter
      (foreign-lambda*
        unsigned-integer
        ((file-path-list _tmp))
        "\nC_return(_tmp.count);")
      (foreign-lambda*
        void
        ((file-path-list _tmp) (unsigned-integer _value))
        "memcpy(&_tmp.count, &_value, sizeof(_tmp.count));")))
  (define file-path-list-paths
    (getter-with-setter
      (foreign-lambda*
        (c-pointer (c-pointer char))
        ((file-path-list _tmp))
        "\nC_return(_tmp.paths);")
      (foreign-lambda*
        void
        ((file-path-list _tmp) ((c-pointer (c-pointer char)) _value))
        "memcpy(&_tmp.paths, &_value, sizeof(_tmp.paths));"))))
(begin
  (define-foreign-type automation-event (struct ("AutomationEvent")))
  (define make-automation-event
    (foreign-lambda*
      automation-event
      ((unsigned-integer frame) (unsigned-integer type) (s32vector params))
      "AutomationEvent _tmp = { 0 };memcpy(&_tmp.frame, &frame, sizeof(_tmp.frame));\nmemcpy(&_tmp.type, &type, sizeof(_tmp.type));\nmemcpy(&_tmp.params, &params, sizeof(_tmp.params));\n\nC_return(_tmp);"))
  (define automation-event-frame
    (getter-with-setter
      (foreign-lambda*
        unsigned-integer
        ((automation-event _tmp))
        "\nC_return(_tmp.frame);")
      (foreign-lambda*
        void
        ((automation-event _tmp) (unsigned-integer _value))
        "memcpy(&_tmp.frame, &_value, sizeof(_tmp.frame));")))
  (define automation-event-type
    (getter-with-setter
      (foreign-lambda*
        unsigned-integer
        ((automation-event _tmp))
        "\nC_return(_tmp.type);")
      (foreign-lambda*
        void
        ((automation-event _tmp) (unsigned-integer _value))
        "memcpy(&_tmp.type, &_value, sizeof(_tmp.type));")))
  (define automation-event-params
    (getter-with-setter
      (foreign-lambda*
        (c-pointer integer)
        ((automation-event _tmp))
        "\nC_return(_tmp.params);")
      (foreign-lambda*
        void
        ((automation-event _tmp) (s32vector _value))
        "memcpy(&_tmp.params, &_value, sizeof(_tmp.params));"))))
(begin
  (define-foreign-type automation-event-list (struct ("AutomationEventList")))
  (define make-automation-event-list
    (foreign-lambda*
      automation-event-list
      ((unsigned-integer capacity)
       (unsigned-integer count)
       ((c-pointer (struct ("AutomationEvent"))) events))
      "AutomationEventList _tmp = { 0 };memcpy(&_tmp.capacity, &capacity, sizeof(_tmp.capacity));\nmemcpy(&_tmp.count, &count, sizeof(_tmp.count));\nmemcpy(&_tmp.events, &events, sizeof(_tmp.events));\n\nC_return(_tmp);"))
  (define automation-event-list-capacity
    (getter-with-setter
      (foreign-lambda*
        unsigned-integer
        ((automation-event-list _tmp))
        "\nC_return(_tmp.capacity);")
      (foreign-lambda*
        void
        ((automation-event-list _tmp) (unsigned-integer _value))
        "memcpy(&_tmp.capacity, &_value, sizeof(_tmp.capacity));")))
  (define automation-event-list-count
    (getter-with-setter
      (foreign-lambda*
        unsigned-integer
        ((automation-event-list _tmp))
        "\nC_return(_tmp.count);")
      (foreign-lambda*
        void
        ((automation-event-list _tmp) (unsigned-integer _value))
        "memcpy(&_tmp.count, &_value, sizeof(_tmp.count));")))
  (define automation-event-list-events
    (getter-with-setter
      (foreign-lambda*
        (c-pointer (struct ("AutomationEvent")))
        ((automation-event-list _tmp))
        "\nC_return(_tmp.events);")
      (foreign-lambda*
        void
        ((automation-event-list _tmp)
         ((c-pointer (struct ("AutomationEvent"))) _value))
        "memcpy(&_tmp.events, &_value, sizeof(_tmp.events));"))))
(define init-window
  (foreign-lambda void "InitWindow" integer integer c-string))
(define close-window (foreign-lambda void "CloseWindow"))
(define window-should-close (foreign-lambda bool "WindowShouldClose"))
(define is-window-ready (foreign-lambda bool "IsWindowReady"))
(define is-window-fullscreen (foreign-lambda bool "IsWindowFullscreen"))
(define is-window-hidden (foreign-lambda bool "IsWindowHidden"))
(define is-window-minimized (foreign-lambda bool "IsWindowMinimized"))
(define is-window-maximized (foreign-lambda bool "IsWindowMaximized"))
(define is-window-focused (foreign-lambda bool "IsWindowFocused"))
(define is-window-resized (foreign-lambda bool "IsWindowResized"))
(define is-window-state (foreign-lambda bool "IsWindowState" unsigned-integer))
(define set-window-state
  (foreign-lambda void "SetWindowState" unsigned-integer))
(define clear-window-state
  (foreign-lambda void "ClearWindowState" unsigned-integer))
(define toggle-fullscreen (foreign-lambda void "ToggleFullscreen"))
(define toggle-borderless-windowed
  (foreign-lambda void "ToggleBorderlessWindowed"))
(define maximize-window (foreign-lambda void "MaximizeWindow"))
(define minimize-window (foreign-lambda void "MinimizeWindow"))
(define restore-window (foreign-lambda void "RestoreWindow"))
(define set-window-icon (foreign-lambda void "SetWindowIcon" image))
(define set-window-icons
  (foreign-lambda
    void
    "SetWindowIcons"
    (c-pointer (struct ("Image")))
    integer))
(define set-window-title (foreign-lambda void "SetWindowTitle" c-string))
(define set-window-position
  (foreign-lambda void "SetWindowPosition" integer integer))
(define set-window-monitor (foreign-lambda void "SetWindowMonitor" integer))
(define set-window-min-size
  (foreign-lambda void "SetWindowMinSize" integer integer))
(define set-window-max-size
  (foreign-lambda void "SetWindowMaxSize" integer integer))
(define set-window-size (foreign-lambda void "SetWindowSize" integer integer))
(define set-window-opacity (foreign-lambda void "SetWindowOpacity" float))
(define set-window-focused (foreign-lambda void "SetWindowFocused"))
(define get-window-handle (foreign-lambda (c-pointer void) "GetWindowHandle"))
(define get-screen-width (foreign-lambda integer "GetScreenWidth"))
(define get-screen-height (foreign-lambda integer "GetScreenHeight"))
(define get-render-width (foreign-lambda integer "GetRenderWidth"))
(define get-render-height (foreign-lambda integer "GetRenderHeight"))
(define get-monitor-count (foreign-lambda integer "GetMonitorCount"))
(define get-current-monitor (foreign-lambda integer "GetCurrentMonitor"))
(define get-monitor-position
  (foreign-lambda vector2 "GetMonitorPosition" integer))
(define get-monitor-width (foreign-lambda integer "GetMonitorWidth" integer))
(define get-monitor-height (foreign-lambda integer "GetMonitorHeight" integer))
(define get-monitor-physical-width
  (foreign-lambda integer "GetMonitorPhysicalWidth" integer))
(define get-monitor-physical-height
  (foreign-lambda integer "GetMonitorPhysicalHeight" integer))
(define get-monitor-refresh-rate
  (foreign-lambda integer "GetMonitorRefreshRate" integer))
(define get-window-position (foreign-lambda vector2 "GetWindowPosition"))
(define get-window-scale-dpi (foreign-lambda vector2 "GetWindowScaleDPI"))
(define get-monitor-name (foreign-lambda c-string "GetMonitorName" integer))
(define set-clipboard-text (foreign-lambda void "SetClipboardText" c-string))
(define get-clipboard-text (foreign-lambda c-string "GetClipboardText"))
(define get-clipboard-image (foreign-lambda image "GetClipboardImage"))
(define enable-event-waiting (foreign-lambda void "EnableEventWaiting"))
(define disable-event-waiting (foreign-lambda void "DisableEventWaiting"))
(define show-cursor (foreign-lambda void "ShowCursor"))
(define hide-cursor (foreign-lambda void "HideCursor"))
(define is-cursor-hidden (foreign-lambda bool "IsCursorHidden"))
(define enable-cursor (foreign-lambda void "EnableCursor"))
(define disable-cursor (foreign-lambda void "DisableCursor"))
(define is-cursor-on-screen (foreign-lambda bool "IsCursorOnScreen"))
(define clear-background (foreign-lambda void "ClearBackground" color))
(define begin-drawing (foreign-lambda void "BeginDrawing"))
(define end-drawing (foreign-lambda void "EndDrawing"))
(define begin-mode-2d (foreign-lambda void "BeginMode2D" camera-2d))
(define end-mode-2d (foreign-lambda void "EndMode2D"))
(define begin-mode-3d (foreign-lambda void "BeginMode3D" camera-3d))
(define end-mode-3d (foreign-lambda void "EndMode3D"))
(define begin-texture-mode
  (foreign-lambda void "BeginTextureMode" render-texture-2d))
(define end-texture-mode (foreign-lambda void "EndTextureMode"))
(define begin-shader-mode (foreign-lambda void "BeginShaderMode" shader))
(define end-shader-mode (foreign-lambda void "EndShaderMode"))
(define begin-blend-mode (foreign-lambda void "BeginBlendMode" integer))
(define end-blend-mode (foreign-lambda void "EndBlendMode"))
(define begin-scissor-mode
  (foreign-lambda void "BeginScissorMode" integer integer integer integer))
(define end-scissor-mode (foreign-lambda void "EndScissorMode"))
(define begin-vr-stereo-mode
  (foreign-lambda void "BeginVrStereoMode" vr-stereo-config))
(define end-vr-stereo-mode (foreign-lambda void "EndVrStereoMode"))
(define load-vr-stereo-config
  (foreign-lambda vr-stereo-config "LoadVrStereoConfig" vr-device-info))
(define unload-vr-stereo-config
  (foreign-lambda void "UnloadVrStereoConfig" vr-stereo-config))
(define load-shader (foreign-lambda shader "LoadShader" c-string c-string))
(define load-shader-from-memory
  (foreign-lambda shader "LoadShaderFromMemory" c-string c-string))
(define is-shader-valid (foreign-lambda bool "IsShaderValid" shader))
(define get-shader-location
  (foreign-lambda integer "GetShaderLocation" shader c-string))
(define get-shader-location-attrib
  (foreign-lambda integer "GetShaderLocationAttrib" shader c-string))
(define set-shader-value
  (foreign-lambda
    void
    "SetShaderValue"
    shader
    integer
    (c-pointer void)
    integer))
(define set-shader-v
  (foreign-lambda
    void
    "SetShaderValueV"
    shader
    integer
    (c-pointer void)
    integer
    integer))
(define set-shader-value-matrix
  (foreign-lambda void "SetShaderValueMatrix" shader integer matrix))
(define set-shader-value-texture
  (foreign-lambda void "SetShaderValueTexture" shader integer texture-2d))
(define unload-shader (foreign-lambda void "UnloadShader" shader))
(define get-screen-to-world-ray
  (foreign-lambda ray "GetScreenToWorldRay" vector2 camera))
(define get-screen-to-world-ray-ex
  (foreign-lambda ray "GetScreenToWorldRayEx" vector2 camera integer integer))
(define get-world-to-screen
  (foreign-lambda vector2 "GetWorldToScreen" vector3 camera))
(define get-world-to-screen-ex
  (foreign-lambda vector2 "GetWorldToScreenEx" vector3 camera integer integer))
(define get-world-to-screen-2d
  (foreign-lambda vector2 "GetWorldToScreen2D" vector2 camera-2d))
(define get-screen-to-world-2d
  (foreign-lambda vector2 "GetScreenToWorld2D" vector2 camera-2d))
(define get-camera-matrix (foreign-lambda matrix "GetCameraMatrix" camera))
(define get-camera-matrix-2d
  (foreign-lambda matrix "GetCameraMatrix2D" camera-2d))
(define set-target-fps (foreign-lambda void "SetTargetFPS" integer))
(define get-frame-time (foreign-lambda float "GetFrameTime"))
(define get-time (foreign-lambda double "GetTime"))
(define get-fps (foreign-lambda integer "GetFPS"))
(define swap-screen-buffer (foreign-lambda void "SwapScreenBuffer"))
(define poll-input-events (foreign-lambda void "PollInputEvents"))
(define wait-time (foreign-lambda void "WaitTime" double))
(define set-random-seed (foreign-lambda void "SetRandomSeed" unsigned-integer))
(define get-random-value
  (foreign-lambda integer "GetRandomValue" integer integer))
(define load-random-sequence
  (foreign-lambda
    (c-pointer integer)
    "LoadRandomSequence"
    unsigned-integer
    integer
    integer))
(define unload-random-sequence
  (foreign-lambda void "UnloadRandomSequence" s32vector))
(define take-screenshot (foreign-lambda void "TakeScreenshot" c-string))
(define set-config-flags
  (foreign-lambda void "SetConfigFlags" unsigned-integer))
(define open-url (foreign-lambda void "OpenURL" c-string))
(define set-trace-log-level (foreign-lambda void "SetTraceLogLevel" integer))
(define mem-alloc
  (foreign-lambda (c-pointer void) "MemAlloc" unsigned-integer))
(define mem-realloc
  (foreign-lambda
    (c-pointer void)
    "MemRealloc"
    (c-pointer void)
    unsigned-integer))
(define mem-free (foreign-lambda void "MemFree" (c-pointer void)))
(define load-file-data
  (foreign-lambda (c-pointer unsigned-char) "LoadFileData" c-string s32vector))
(define unload-file-data
  (foreign-lambda void "UnloadFileData" (c-pointer unsigned-char)))
(define save-file-data
  (foreign-lambda bool "SaveFileData" c-string (c-pointer void) integer))
(define export-data-as-code
  (foreign-lambda
    bool
    "ExportDataAsCode"
    (c-pointer unsigned-char)
    integer
    c-string))
(define load-file-text (foreign-lambda c-string "LoadFileText" c-string))
(define unload-file-text (foreign-lambda void "UnloadFileText" c-string))
(define save-file-text (foreign-lambda bool "SaveFileText" c-string c-string))
(define file-rename (foreign-lambda integer "FileRename" c-string c-string))
(define file-remove (foreign-lambda integer "FileRemove" c-string))
(define file-copy (foreign-lambda integer "FileCopy" c-string c-string))
(define file-move (foreign-lambda integer "FileMove" c-string c-string))
(define file-text-replace
  (foreign-lambda integer "FileTextReplace" c-string c-string c-string))
(define file-text-find-index
  (foreign-lambda integer "FileTextFindIndex" c-string c-string))
(define file-exists (foreign-lambda bool "FileExists" c-string))
(define directory-exists (foreign-lambda bool "DirectoryExists" c-string))
(define is-file-extension
  (foreign-lambda bool "IsFileExtension" c-string c-string))
(define is-file-hidden (foreign-lambda bool "IsFileHidden" c-string))
(define get-file-length (foreign-lambda integer "GetFileLength" c-string))
(define get-file-mod-time (foreign-lambda long "GetFileModTime" c-string))
(define get-file-extension
  (foreign-lambda c-string "GetFileExtension" c-string))
(define get-file-name (foreign-lambda c-string "GetFileName" c-string))
(define get-file-name-without-ext
  (foreign-lambda c-string "GetFileNameWithoutExt" c-string))
(define get-directory-path
  (foreign-lambda c-string "GetDirectoryPath" c-string))
(define get-prev-directory-path
  (foreign-lambda c-string "GetPrevDirectoryPath" c-string))
(define get-working-directory (foreign-lambda c-string "GetWorkingDirectory"))
(define get-application-directory
  (foreign-lambda c-string "GetApplicationDirectory"))
(define make-directory (foreign-lambda integer "MakeDirectory" c-string))
(define change-directory (foreign-lambda integer "ChangeDirectory" c-string))
(define is-path-file (foreign-lambda bool "IsPathFile" c-string))
(define is-path-directory (foreign-lambda bool "IsPathDirectory" c-string))
(define is-path-absolute (foreign-lambda bool "IsPathAbsolute" c-string))
(define is-file-name-valid (foreign-lambda bool "IsFileNameValid" c-string))
(define load-directory-files
  (foreign-lambda file-path-list "LoadDirectoryFiles" c-string))
(define load-directory-files-ex
  (foreign-lambda
    file-path-list
    "LoadDirectoryFilesEx"
    c-string
    c-string
    bool))
(define unload-directory-files
  (foreign-lambda void "UnloadDirectoryFiles" file-path-list))
(define is-file-dropped (foreign-lambda bool "IsFileDropped"))
(define load-dropped-files (foreign-lambda file-path-list "LoadDroppedFiles"))
(define unload-dropped-files
  (foreign-lambda void "UnloadDroppedFiles" file-path-list))
(define get-directory-file-count
  (foreign-lambda unsigned-integer "GetDirectoryFileCount" c-string))
(define get-directory-file-count-ex
  (foreign-lambda
    unsigned-integer
    "GetDirectoryFileCountEx"
    c-string
    c-string
    bool))
(define compress-data
  (foreign-lambda
    (c-pointer unsigned-char)
    "CompressData"
    (c-pointer unsigned-char)
    integer
    s32vector))
(define decompress-data
  (foreign-lambda
    (c-pointer unsigned-char)
    "DecompressData"
    (c-pointer unsigned-char)
    integer
    s32vector))
(define encode-data-base64
  (foreign-lambda
    c-string
    "EncodeDataBase64"
    (c-pointer unsigned-char)
    integer
    s32vector))
(define decode-data-base64
  (foreign-lambda
    (c-pointer unsigned-char)
    "DecodeDataBase64"
    c-string
    s32vector))
(define compute-crc32
  (foreign-lambda
    unsigned-integer
    "ComputeCRC32"
    (c-pointer unsigned-char)
    integer))
(define compute-md5
  (foreign-lambda
    (c-pointer unsigned-integer)
    "ComputeMD5"
    (c-pointer unsigned-char)
    integer))
(define compute-sha1
  (foreign-lambda
    (c-pointer unsigned-integer)
    "ComputeSHA1"
    (c-pointer unsigned-char)
    integer))
(define compute-sha256
  (foreign-lambda
    (c-pointer unsigned-integer)
    "ComputeSHA256"
    (c-pointer unsigned-char)
    integer))
(define load-automation-event-list
  (foreign-lambda automation-event-list "LoadAutomationEventList" c-string))
(define unload-automation-event-list
  (foreign-lambda void "UnloadAutomationEventList" automation-event-list))
(define export-automation-event-list
  (foreign-lambda
    bool
    "ExportAutomationEventList"
    automation-event-list
    c-string))
(define set-automation-event-list
  (foreign-lambda
    void
    "SetAutomationEventList"
    (c-pointer (struct ("AutomationEventList")))))
(define set-automation-event-base-frame
  (foreign-lambda void "SetAutomationEventBaseFrame" integer))
(define start-automation-event-recording
  (foreign-lambda void "StartAutomationEventRecording"))
(define stop-automation-event-recording
  (foreign-lambda void "StopAutomationEventRecording"))
(define play-automation-event
  (foreign-lambda void "PlayAutomationEvent" automation-event))
(define is-key-pressed (foreign-lambda bool "IsKeyPressed" integer))
(define is-key-pressed-repeat
  (foreign-lambda bool "IsKeyPressedRepeat" integer))
(define is-key-down (foreign-lambda bool "IsKeyDown" integer))
(define is-key-released (foreign-lambda bool "IsKeyReleased" integer))
(define is-key-up (foreign-lambda bool "IsKeyUp" integer))
(define get-key-pressed (foreign-lambda integer "GetKeyPressed"))
(define get-char-pressed (foreign-lambda integer "GetCharPressed"))
(define get-key-name (foreign-lambda c-string "GetKeyName" integer))
(define set-exit-key (foreign-lambda void "SetExitKey" integer))
(define is-gamepad-available
  (foreign-lambda bool "IsGamepadAvailable" integer))
(define get-gamepad-name (foreign-lambda c-string "GetGamepadName" integer))
(define is-gamepad-button-pressed
  (foreign-lambda bool "IsGamepadButtonPressed" integer integer))
(define is-gamepad-button-down
  (foreign-lambda bool "IsGamepadButtonDown" integer integer))
(define is-gamepad-button-released
  (foreign-lambda bool "IsGamepadButtonReleased" integer integer))
(define is-gamepad-button-up
  (foreign-lambda bool "IsGamepadButtonUp" integer integer))
(define get-gamepad-button-pressed
  (foreign-lambda integer "GetGamepadButtonPressed"))
(define get-gamepad-axis-count
  (foreign-lambda integer "GetGamepadAxisCount" integer))
(define get-gamepad-axis-movement
  (foreign-lambda float "GetGamepadAxisMovement" integer integer))
(define set-gamepad-mappings
  (foreign-lambda integer "SetGamepadMappings" c-string))
(define set-gamepad-vibration
  (foreign-lambda void "SetGamepadVibration" integer float float float))
(define is-mouse-button-pressed
  (foreign-lambda bool "IsMouseButtonPressed" integer))
(define is-mouse-button-down (foreign-lambda bool "IsMouseButtonDown" integer))
(define is-mouse-button-released
  (foreign-lambda bool "IsMouseButtonReleased" integer))
(define is-mouse-button-up (foreign-lambda bool "IsMouseButtonUp" integer))
(define get-x (foreign-lambda integer "GetMouseX"))
(define get-y (foreign-lambda integer "GetMouseY"))
(define get-mouse-position (foreign-lambda vector2 "GetMousePosition"))
(define get-mouse-delta (foreign-lambda vector2 "GetMouseDelta"))
(define set-mouse-position
  (foreign-lambda void "SetMousePosition" integer integer))
(define set-mouse-offset
  (foreign-lambda void "SetMouseOffset" integer integer))
(define set-mouse-scale (foreign-lambda void "SetMouseScale" float float))
(define get-mouse-wheel-move (foreign-lambda float "GetMouseWheelMove"))
(define get-mouse-wheel-v (foreign-lambda vector2 "GetMouseWheelMoveV"))
(define set-mouse-cursor (foreign-lambda void "SetMouseCursor" integer))
(define get-x (foreign-lambda integer "GetTouchX"))
(define get-y (foreign-lambda integer "GetTouchY"))
(define get-touch-position (foreign-lambda vector2 "GetTouchPosition" integer))
(define get-touch-point-id (foreign-lambda integer "GetTouchPointId" integer))
(define get-touch-point-count (foreign-lambda integer "GetTouchPointCount"))
(define set-gestures-enabled
  (foreign-lambda void "SetGesturesEnabled" unsigned-integer))
(define is-gesture-detected
  (foreign-lambda bool "IsGestureDetected" unsigned-integer))
(define get-gesture-detected (foreign-lambda integer "GetGestureDetected"))
(define get-gesture-hold-duration
  (foreign-lambda float "GetGestureHoldDuration"))
(define get-gesture-drag-vector
  (foreign-lambda vector2 "GetGestureDragVector"))
(define get-gesture-drag-angle (foreign-lambda float "GetGestureDragAngle"))
(define get-gesture-pinch-vector
  (foreign-lambda vector2 "GetGesturePinchVector"))
(define get-gesture-pinch-angle (foreign-lambda float "GetGesturePinchAngle"))
(define update-camera
  (foreign-lambda void "UpdateCamera" (c-pointer (struct ("Camera"))) integer))
(define update-camera-pro
  (foreign-lambda
    void
    "UpdateCameraPro"
    (c-pointer (struct ("Camera")))
    vector3
    vector3
    float))
(define set-shapes-texture
  (foreign-lambda void "SetShapesTexture" texture-2d rectangle))
(define get-shapes-texture (foreign-lambda texture-2d "GetShapesTexture"))
(define get-shapes-texture-rectangle
  (foreign-lambda rectangle "GetShapesTextureRectangle"))
(define draw-pixel (foreign-lambda void "DrawPixel" integer integer color))
(define draw-v (foreign-lambda void "DrawPixelV" vector2 color))
(define draw-line
  (foreign-lambda void "DrawLine" integer integer integer integer color))
(define draw-v (foreign-lambda void "DrawLineV" vector2 vector2 color))
(define draw-line-ex
  (foreign-lambda void "DrawLineEx" vector2 vector2 float color))
(define draw-line-strip
  (foreign-lambda
    void
    "DrawLineStrip"
    (c-pointer (struct ("Vector2")))
    integer
    color))
(define draw-line-bezier
  (foreign-lambda void "DrawLineBezier" vector2 vector2 float color))
(define draw-line-dashed
  (foreign-lambda void "DrawLineDashed" vector2 vector2 integer integer color))
(define draw-triangle
  (foreign-lambda void "DrawTriangle" vector2 vector2 vector2 color))
(define draw-triangle-gradient
  (foreign-lambda
    void
    "DrawTriangleGradient"
    vector2
    vector2
    vector2
    color
    color
    color))
(define draw-triangle-lines
  (foreign-lambda void "DrawTriangleLines" vector2 vector2 vector2 color))
(define draw-triangle-lines-ex
  (foreign-lambda
    void
    "DrawTriangleLinesEx"
    vector2
    vector2
    vector2
    float
    color))
(define draw-triangle-fan
  (foreign-lambda
    void
    "DrawTriangleFan"
    (c-pointer (struct ("Vector2")))
    integer
    color))
(define draw-triangle-strip
  (foreign-lambda
    void
    "DrawTriangleStrip"
    (c-pointer (struct ("Vector2")))
    integer
    color))
(define draw-rectangle
  (foreign-lambda void "DrawRectangle" integer integer integer integer color))
(define draw-v (foreign-lambda void "DrawRectangleV" vector2 vector2 color))
(define draw-rectangle-rec
  (foreign-lambda void "DrawRectangleRec" rectangle color))
(define draw-rectangle-pro
  (foreign-lambda void "DrawRectanglePro" rectangle vector2 float color))
(define draw-rectangle-v
  (foreign-lambda
    void
    "DrawRectangleGradientV"
    integer
    integer
    integer
    integer
    color
    color))
(define draw-rectangle-h
  (foreign-lambda
    void
    "DrawRectangleGradientH"
    integer
    integer
    integer
    integer
    color
    color))
(define draw-rectangle-gradient-ex
  (foreign-lambda
    void
    "DrawRectangleGradientEx"
    rectangle
    color
    color
    color
    color))
(define draw-rectangle-lines
  (foreign-lambda
    void
    "DrawRectangleLines"
    integer
    integer
    integer
    integer
    color))
(define draw-rectangle-lines-ex
  (foreign-lambda void "DrawRectangleLinesEx" rectangle float color))
(define draw-rectangle-rounded
  (foreign-lambda void "DrawRectangleRounded" rectangle float integer color))
(define draw-rectangle-rounded-lines
  (foreign-lambda
    void
    "DrawRectangleRoundedLines"
    rectangle
    float
    integer
    color))
(define draw-rectangle-rounded-lines-ex
  (foreign-lambda
    void
    "DrawRectangleRoundedLinesEx"
    rectangle
    float
    integer
    float
    color))
(define draw-poly
  (foreign-lambda void "DrawPoly" vector2 integer float float color))
(define draw-poly-lines
  (foreign-lambda void "DrawPolyLines" vector2 integer float float color))
(define draw-poly-lines-ex
  (foreign-lambda
    void
    "DrawPolyLinesEx"
    vector2
    integer
    float
    float
    float
    color))
(define draw-circle
  (foreign-lambda void "DrawCircle" integer integer float color))
(define draw-v (foreign-lambda void "DrawCircleV" vector2 float color))
(define draw-circle-gradient
  (foreign-lambda void "DrawCircleGradient" vector2 float color color))
(define draw-circle-sector
  (foreign-lambda
    void
    "DrawCircleSector"
    vector2
    float
    float
    float
    integer
    color))
(define draw-circle-sector-lines
  (foreign-lambda
    void
    "DrawCircleSectorLines"
    vector2
    float
    float
    float
    integer
    color))
(define draw-circle-sector-lines-ex
  (foreign-lambda
    void
    "DrawCircleSectorLinesEx"
    vector2
    float
    float
    float
    integer
    float
    color))
(define draw-circle-lines
  (foreign-lambda void "DrawCircleLines" integer integer float color))
(define draw-circle-v
  (foreign-lambda void "DrawCircleLinesV" vector2 float color))
(define draw-circle-lines-ex
  (foreign-lambda void "DrawCircleLinesEx" vector2 float float color))
(define draw-ellipse
  (foreign-lambda void "DrawEllipse" integer integer float float color))
(define draw-v (foreign-lambda void "DrawEllipseV" vector2 float float color))
(define draw-ellipse-lines
  (foreign-lambda void "DrawEllipseLines" integer integer float float color))
(define draw-ellipse-v
  (foreign-lambda void "DrawEllipseLinesV" vector2 float float color))
(define draw-ellipse-lines-ex
  (foreign-lambda void "DrawEllipseLinesEx" vector2 float float float color))
(define draw-ring
  (foreign-lambda
    void
    "DrawRing"
    vector2
    float
    float
    float
    float
    integer
    color))
(define draw-ring-lines
  (foreign-lambda
    void
    "DrawRingLines"
    vector2
    float
    float
    float
    float
    integer
    color))
(define draw-ring-lines-ex
  (foreign-lambda
    void
    "DrawRingLinesEx"
    vector2
    float
    float
    float
    float
    integer
    float
    color))
(define draw-spline-linear
  (foreign-lambda
    void
    "DrawSplineLinear"
    (c-pointer (struct ("Vector2")))
    integer
    float
    color))
(define draw-spline-basis
  (foreign-lambda
    void
    "DrawSplineBasis"
    (c-pointer (struct ("Vector2")))
    integer
    float
    color))
(define draw-spline-catmull-rom
  (foreign-lambda
    void
    "DrawSplineCatmullRom"
    (c-pointer (struct ("Vector2")))
    integer
    float
    color))
(define draw-spline-bezier-quadratic
  (foreign-lambda
    void
    "DrawSplineBezierQuadratic"
    (c-pointer (struct ("Vector2")))
    integer
    float
    color))
(define draw-spline-bezier-cubic
  (foreign-lambda
    void
    "DrawSplineBezierCubic"
    (c-pointer (struct ("Vector2")))
    integer
    float
    color))
(define draw-spline-segment-linear
  (foreign-lambda void "DrawSplineSegmentLinear" vector2 vector2 float color))
(define draw-spline-segment-basis
  (foreign-lambda
    void
    "DrawSplineSegmentBasis"
    vector2
    vector2
    vector2
    vector2
    float
    color))
(define draw-spline-segment-catmull-rom
  (foreign-lambda
    void
    "DrawSplineSegmentCatmullRom"
    vector2
    vector2
    vector2
    vector2
    float
    color))
(define draw-spline-segment-bezier-quadratic
  (foreign-lambda
    void
    "DrawSplineSegmentBezierQuadratic"
    vector2
    vector2
    vector2
    float
    color))
(define draw-spline-segment-bezier-cubic
  (foreign-lambda
    void
    "DrawSplineSegmentBezierCubic"
    vector2
    vector2
    vector2
    vector2
    float
    color))
(define get-spline-point-linear
  (foreign-lambda vector2 "GetSplinePointLinear" vector2 vector2 float))
(define get-spline-point-basis
  (foreign-lambda
    vector2
    "GetSplinePointBasis"
    vector2
    vector2
    vector2
    vector2
    float))
(define get-spline-point-catmull-rom
  (foreign-lambda
    vector2
    "GetSplinePointCatmullRom"
    vector2
    vector2
    vector2
    vector2
    float))
(define get-spline-point-bezier-quadratic
  (foreign-lambda
    vector2
    "GetSplinePointBezierQuadratic"
    vector2
    vector2
    vector2
    float))
(define get-spline-point-bezier-cubic
  (foreign-lambda
    vector2
    "GetSplinePointBezierCubic"
    vector2
    vector2
    vector2
    vector2
    float))
(define check-collision-recs
  (foreign-lambda bool "CheckCollisionRecs" rectangle rectangle))
(define check-collision-circles
  (foreign-lambda bool "CheckCollisionCircles" vector2 float vector2 float))
(define check-collision-circle-rec
  (foreign-lambda bool "CheckCollisionCircleRec" vector2 float rectangle))
(define check-collision-circle-line
  (foreign-lambda
    bool
    "CheckCollisionCircleLine"
    vector2
    float
    vector2
    vector2))
(define check-collision-point-rec
  (foreign-lambda bool "CheckCollisionPointRec" vector2 rectangle))
(define check-collision-point-circle
  (foreign-lambda bool "CheckCollisionPointCircle" vector2 vector2 float))
(define check-collision-point-triangle
  (foreign-lambda
    bool
    "CheckCollisionPointTriangle"
    vector2
    vector2
    vector2
    vector2))
(define check-collision-point-line
  (foreign-lambda
    bool
    "CheckCollisionPointLine"
    vector2
    vector2
    vector2
    integer))
(define check-collision-point-poly
  (foreign-lambda
    bool
    "CheckCollisionPointPoly"
    vector2
    (c-pointer (struct ("Vector2")))
    integer))
(define check-collision-lines
  (foreign-lambda
    bool
    "CheckCollisionLines"
    vector2
    vector2
    vector2
    vector2
    (c-pointer (struct ("Vector2")))))
(define get-collision-rec
  (foreign-lambda rectangle "GetCollisionRec" rectangle rectangle))
(define load-image (foreign-lambda image "LoadImage" c-string))
(define load-image-raw
  (foreign-lambda
    image
    "LoadImageRaw"
    c-string
    integer
    integer
    integer
    integer))
(define load-image-anim
  (foreign-lambda image "LoadImageAnim" c-string s32vector))
(define load-image-anim-from-memory
  (foreign-lambda
    image
    "LoadImageAnimFromMemory"
    c-string
    (c-pointer unsigned-char)
    integer
    s32vector))
(define load-image-from-memory
  (foreign-lambda
    image
    "LoadImageFromMemory"
    c-string
    (c-pointer unsigned-char)
    integer))
(define load-image-from-texture
  (foreign-lambda image "LoadImageFromTexture" texture-2d))
(define load-image-from-screen (foreign-lambda image "LoadImageFromScreen"))
(define is-image-valid (foreign-lambda bool "IsImageValid" image))
(define unload-image (foreign-lambda void "UnloadImage" image))
(define export-image (foreign-lambda bool "ExportImage" image c-string))
(define export-image-to-memory
  (foreign-lambda
    (c-pointer unsigned-char)
    "ExportImageToMemory"
    image
    c-string
    s32vector))
(define export-image-as-code
  (foreign-lambda bool "ExportImageAsCode" image c-string))
(define gen-image-color
  (foreign-lambda image "GenImageColor" integer integer color))
(define gen-image-gradient-linear
  (foreign-lambda
    image
    "GenImageGradientLinear"
    integer
    integer
    integer
    color
    color))
(define gen-image-gradient-radial
  (foreign-lambda
    image
    "GenImageGradientRadial"
    integer
    integer
    float
    color
    color))
(define gen-image-gradient-square
  (foreign-lambda
    image
    "GenImageGradientSquare"
    integer
    integer
    float
    color
    color))
(define gen-image-checked
  (foreign-lambda
    image
    "GenImageChecked"
    integer
    integer
    integer
    integer
    color
    color))
(define gen-image-white-noise
  (foreign-lambda image "GenImageWhiteNoise" integer integer float))
(define gen-image-perlin-noise
  (foreign-lambda
    image
    "GenImagePerlinNoise"
    integer
    integer
    integer
    integer
    float))
(define gen-image-cellular
  (foreign-lambda image "GenImageCellular" integer integer integer))
(define gen-image-text
  (foreign-lambda image "GenImageText" integer integer c-string))
(define image-copy (foreign-lambda image "ImageCopy" image))
(define image-from-image
  (foreign-lambda image "ImageFromImage" image rectangle))
(define image-from-channel
  (foreign-lambda image "ImageFromChannel" image integer))
(define image-text (foreign-lambda image "ImageText" c-string integer color))
(define image-text-ex
  (foreign-lambda image "ImageTextEx" font c-string float float color))
(define image-format
  (foreign-lambda void "ImageFormat" (c-pointer (struct ("Image"))) integer))
(define image-to-pot
  (foreign-lambda void "ImageToPOT" (c-pointer (struct ("Image"))) color))
(define image-crop
  (foreign-lambda void "ImageCrop" (c-pointer (struct ("Image"))) rectangle))
(define image-alpha-crop
  (foreign-lambda void "ImageAlphaCrop" (c-pointer (struct ("Image"))) float))
(define image-alpha-clear
  (foreign-lambda
    void
    "ImageAlphaClear"
    (c-pointer (struct ("Image")))
    color
    float))
(define image-alpha-mask
  (foreign-lambda void "ImageAlphaMask" (c-pointer (struct ("Image"))) image))
(define image-alpha-premultiply
  (foreign-lambda void "ImageAlphaPremultiply" (c-pointer (struct ("Image")))))
(define image-blur-gaussian
  (foreign-lambda
    void
    "ImageBlurGaussian"
    (c-pointer (struct ("Image")))
    integer))
(define image-kernel-convolution
  (foreign-lambda
    void
    "ImageKernelConvolution"
    (c-pointer (struct ("Image")))
    f32vector
    integer))
(define image-resize
  (foreign-lambda
    void
    "ImageResize"
    (c-pointer (struct ("Image")))
    integer
    integer))
(define image-resize-nn
  (foreign-lambda
    void
    "ImageResizeNN"
    (c-pointer (struct ("Image")))
    integer
    integer))
(define image-resize-canvas
  (foreign-lambda
    void
    "ImageResizeCanvas"
    (c-pointer (struct ("Image")))
    integer
    integer
    integer
    integer
    color))
(define image-mipmaps
  (foreign-lambda void "ImageMipmaps" (c-pointer (struct ("Image")))))
(define image-dither
  (foreign-lambda
    void
    "ImageDither"
    (c-pointer (struct ("Image")))
    integer
    integer
    integer
    integer))
(define image-flip-vertical
  (foreign-lambda void "ImageFlipVertical" (c-pointer (struct ("Image")))))
(define image-flip-horizontal
  (foreign-lambda void "ImageFlipHorizontal" (c-pointer (struct ("Image")))))
(define image-rotate
  (foreign-lambda void "ImageRotate" (c-pointer (struct ("Image"))) integer))
(define image-rotate-cw
  (foreign-lambda void "ImageRotateCW" (c-pointer (struct ("Image")))))
(define image-rotate-ccw
  (foreign-lambda void "ImageRotateCCW" (c-pointer (struct ("Image")))))
(define image-color-tint
  (foreign-lambda void "ImageColorTint" (c-pointer (struct ("Image"))) color))
(define image-color-invert
  (foreign-lambda void "ImageColorInvert" (c-pointer (struct ("Image")))))
(define image-color-grayscale
  (foreign-lambda void "ImageColorGrayscale" (c-pointer (struct ("Image")))))
(define image-color-contrast
  (foreign-lambda
    void
    "ImageColorContrast"
    (c-pointer (struct ("Image")))
    integer))
(define image-color-brightness
  (foreign-lambda
    void
    "ImageColorBrightness"
    (c-pointer (struct ("Image")))
    integer))
(define image-color-replace
  (foreign-lambda
    void
    "ImageColorReplace"
    (c-pointer (struct ("Image")))
    color
    color))
(define load-image-colors
  (foreign-lambda (c-pointer (struct ("Color"))) "LoadImageColors" image))
(define load-image-palette
  (foreign-lambda
    (c-pointer (struct ("Color")))
    "LoadImagePalette"
    image
    integer
    s32vector))
(define unload-image-colors
  (foreign-lambda void "UnloadImageColors" (c-pointer (struct ("Color")))))
(define unload-image-palette
  (foreign-lambda void "UnloadImagePalette" (c-pointer (struct ("Color")))))
(define get-image-alpha-border
  (foreign-lambda rectangle "GetImageAlphaBorder" image float))
(define get-image-color
  (foreign-lambda color "GetImageColor" image integer integer))
(define image-clear-background
  (foreign-lambda
    void
    "ImageClearBackground"
    (c-pointer (struct ("Image")))
    color))
(define image-draw-pixel
  (foreign-lambda
    void
    "ImageDrawPixel"
    (c-pointer (struct ("Image")))
    integer
    integer
    color))
(define image-draw-v
  (foreign-lambda
    void
    "ImageDrawPixelV"
    (c-pointer (struct ("Image")))
    vector2
    color))
(define image-draw-line
  (foreign-lambda
    void
    "ImageDrawLine"
    (c-pointer (struct ("Image")))
    integer
    integer
    integer
    integer
    color))
(define image-draw-v
  (foreign-lambda
    void
    "ImageDrawLineV"
    (c-pointer (struct ("Image")))
    vector2
    vector2
    color))
(define image-draw-line-ex
  (foreign-lambda
    void
    "ImageDrawLineEx"
    (c-pointer (struct ("Image")))
    vector2
    vector2
    integer
    color))
(define image-draw-line-strip
  (foreign-lambda
    void
    "ImageDrawLineStrip"
    (c-pointer (struct ("Image")))
    (c-pointer (struct ("Vector2")))
    integer
    color))
(define image-draw-triangle
  (foreign-lambda
    void
    "ImageDrawTriangle"
    (c-pointer (struct ("Image")))
    vector2
    vector2
    vector2
    color))
(define image-draw-triangle-gradient
  (foreign-lambda
    void
    "ImageDrawTriangleGradient"
    (c-pointer (struct ("Image")))
    vector2
    vector2
    vector2
    color
    color
    color))
(define image-draw-triangle-lines
  (foreign-lambda
    void
    "ImageDrawTriangleLines"
    (c-pointer (struct ("Image")))
    vector2
    vector2
    vector2
    color))
(define image-draw-triangle-fan
  (foreign-lambda
    void
    "ImageDrawTriangleFan"
    (c-pointer (struct ("Image")))
    (c-pointer (struct ("Vector2")))
    integer
    color))
(define image-draw-triangle-strip
  (foreign-lambda
    void
    "ImageDrawTriangleStrip"
    (c-pointer (struct ("Image")))
    (c-pointer (struct ("Vector2")))
    integer
    color))
(define image-draw-rectangle
  (foreign-lambda
    void
    "ImageDrawRectangle"
    (c-pointer (struct ("Image")))
    integer
    integer
    integer
    integer
    color))
(define image-draw-v
  (foreign-lambda
    void
    "ImageDrawRectangleV"
    (c-pointer (struct ("Image")))
    vector2
    vector2
    color))
(define image-draw-rectangle-rec
  (foreign-lambda
    void
    "ImageDrawRectangleRec"
    (c-pointer (struct ("Image")))
    rectangle
    color))
(define image-draw-rectangle-pro
  (foreign-lambda
    void
    "ImageDrawRectanglePro"
    (c-pointer (struct ("Image")))
    rectangle
    vector2
    float
    color))
(define image-draw-rectangle-lines
  (foreign-lambda
    void
    "ImageDrawRectangleLines"
    (c-pointer (struct ("Image")))
    integer
    integer
    integer
    integer
    color))
(define image-draw-rectangle-lines-ex
  (foreign-lambda
    void
    "ImageDrawRectangleLinesEx"
    (c-pointer (struct ("Image")))
    rectangle
    integer
    color))
(define image-draw-rectangle-gradient-ex
  (foreign-lambda
    void
    "ImageDrawRectangleGradientEx"
    (c-pointer (struct ("Image")))
    rectangle
    color
    color
    color
    color))
(define image-draw-circle
  (foreign-lambda
    void
    "ImageDrawCircle"
    (c-pointer (struct ("Image")))
    integer
    integer
    integer
    color))
(define image-draw-v
  (foreign-lambda
    void
    "ImageDrawCircleV"
    (c-pointer (struct ("Image")))
    vector2
    integer
    color))
(define image-draw-circle-lines
  (foreign-lambda
    void
    "ImageDrawCircleLines"
    (c-pointer (struct ("Image")))
    integer
    integer
    integer
    color))
(define image-draw-circle-v
  (foreign-lambda
    void
    "ImageDrawCircleLinesV"
    (c-pointer (struct ("Image")))
    vector2
    integer
    color))
(define image-draw-circle-gradient
  (foreign-lambda
    void
    "ImageDrawCircleGradient"
    (c-pointer (struct ("Image")))
    vector2
    float
    color
    color))
(define image-draw-image
  (foreign-lambda
    void
    "ImageDrawImage"
    (c-pointer (struct ("Image")))
    image
    integer
    integer
    color))
(define image-draw-image-ex
  (foreign-lambda
    void
    "ImageDrawImageEx"
    (c-pointer (struct ("Image")))
    image
    vector2
    float
    float
    color))
(define image-draw-image-rec
  (foreign-lambda
    void
    "ImageDrawImageRec"
    (c-pointer (struct ("Image")))
    image
    rectangle
    vector2
    color))
(define image-draw-image-pro
  (foreign-lambda
    void
    "ImageDrawImagePro"
    (c-pointer (struct ("Image")))
    image
    rectangle
    rectangle
    vector2
    float
    color))
(define image-draw-text
  (foreign-lambda
    void
    "ImageDrawText"
    (c-pointer (struct ("Image")))
    c-string
    integer
    integer
    integer
    color))
(define image-draw-text-ex
  (foreign-lambda
    void
    "ImageDrawTextEx"
    (c-pointer (struct ("Image")))
    font
    c-string
    vector2
    float
    float
    color))
(define image-draw-text-pro
  (foreign-lambda
    void
    "ImageDrawTextPro"
    (c-pointer (struct ("Image")))
    font
    c-string
    vector2
    vector2
    float
    float
    float
    color))
(define load-texture (foreign-lambda texture-2d "LoadTexture" c-string))
(define load-texture-from-image
  (foreign-lambda texture-2d "LoadTextureFromImage" image))
(define load-texture-cubemap
  (foreign-lambda texture-cubemap "LoadTextureCubemap" image integer))
(define load-render-texture
  (foreign-lambda render-texture-2d "LoadRenderTexture" integer integer))
(define load-render-texture-ex
  (foreign-lambda
    render-texture-2d
    "LoadRenderTextureEx"
    integer
    integer
    integer))
(define is-texture-valid (foreign-lambda bool "IsTextureValid" texture-2d))
(define unload-texture (foreign-lambda void "UnloadTexture" texture-2d))
(define is-render-texture-valid
  (foreign-lambda bool "IsRenderTextureValid" render-texture-2d))
(define unload-render-texture
  (foreign-lambda void "UnloadRenderTexture" render-texture-2d))
(define update-texture
  (foreign-lambda void "UpdateTexture" texture-2d (c-pointer void)))
(define update-texture-rec
  (foreign-lambda
    void
    "UpdateTextureRec"
    texture-2d
    rectangle
    (c-pointer void)))
(define gen-texture-mipmaps
  (foreign-lambda void "GenTextureMipmaps" (c-pointer (struct ("Texture2D")))))
(define set-texture-filter
  (foreign-lambda void "SetTextureFilter" texture-2d integer))
(define set-texture-wrap
  (foreign-lambda void "SetTextureWrap" texture-2d integer))
(define draw-texture
  (foreign-lambda void "DrawTexture" texture-2d integer integer color))
(define draw-v (foreign-lambda void "DrawTextureV" texture-2d vector2 color))
(define draw-texture-ex
  (foreign-lambda void "DrawTextureEx" texture-2d vector2 float float color))
(define draw-texture-rec
  (foreign-lambda void "DrawTextureRec" texture-2d rectangle vector2 color))
(define draw-texture-pro
  (foreign-lambda
    void
    "DrawTexturePro"
    texture-2d
    rectangle
    rectangle
    vector2
    float
    color))
(define draw-texture-n-patch
  (foreign-lambda
    void
    "DrawTextureNPatch"
    texture-2d
    n-patch-info
    rectangle
    vector2
    float
    color))
(define color-is-equal (foreign-lambda bool "ColorIsEqual" color color))
(define fade (foreign-lambda color "Fade" color float))
(define color-to-int (foreign-lambda integer "ColorToInt" color))
(define color-normalize (foreign-lambda vector4 "ColorNormalize" color))
(define color-from-normalized
  (foreign-lambda color "ColorFromNormalized" vector4))
(define color-to-hsv (foreign-lambda vector3 "ColorToHSV" color))
(define color-from-hsv (foreign-lambda color "ColorFromHSV" float float float))
(define color-tint (foreign-lambda color "ColorTint" color color))
(define color-brightness (foreign-lambda color "ColorBrightness" color float))
(define color-contrast (foreign-lambda color "ColorContrast" color float))
(define color-alpha (foreign-lambda color "ColorAlpha" color float))
(define color-alpha-blend
  (foreign-lambda color "ColorAlphaBlend" color color color))
(define color-lerp (foreign-lambda color "ColorLerp" color color float))
(define get-color (foreign-lambda color "GetColor" unsigned-integer))
(define get-pixel-color
  (foreign-lambda color "GetPixelColor" (c-pointer void) integer))
(define set-pixel-color
  (foreign-lambda void "SetPixelColor" (c-pointer void) color integer))
(define get-pixel-data-size
  (foreign-lambda integer "GetPixelDataSize" integer integer integer))
(define get-font-default (foreign-lambda font "GetFontDefault"))
(define load-font (foreign-lambda font "LoadFont" c-string))
(define load-font-ex
  (foreign-lambda font "LoadFontEx" c-string integer s32vector integer))
(define load-font-from-image
  (foreign-lambda font "LoadFontFromImage" image color integer))
(define load-font-from-memory
  (foreign-lambda
    font
    "LoadFontFromMemory"
    c-string
    (c-pointer unsigned-char)
    integer
    integer
    s32vector
    integer))
(define is-font-valid (foreign-lambda bool "IsFontValid" font))
(define load-font-data
  (foreign-lambda
    (c-pointer (struct ("GlyphInfo")))
    "LoadFontData"
    (c-pointer unsigned-char)
    integer
    integer
    s32vector
    integer
    integer
    s32vector))
(define gen-image-font-atlas
  (foreign-lambda
    image
    "GenImageFontAtlas"
    (c-pointer (struct ("GlyphInfo")))
    (c-pointer (c-pointer (struct ("Rectangle"))))
    integer
    integer
    integer
    integer))
(define unload-font-data
  (foreign-lambda
    void
    "UnloadFontData"
    (c-pointer (struct ("GlyphInfo")))
    integer))
(define unload-font (foreign-lambda void "UnloadFont" font))
(define export-font-as-code
  (foreign-lambda bool "ExportFontAsCode" font c-string))
(define draw-fps (foreign-lambda void "DrawFPS" integer integer))
(define draw-text
  (foreign-lambda void "DrawText" c-string integer integer integer color))
(define draw-text-ex
  (foreign-lambda void "DrawTextEx" font c-string vector2 float float color))
(define draw-text-pro
  (foreign-lambda
    void
    "DrawTextPro"
    font
    c-string
    vector2
    vector2
    float
    float
    float
    color))
(define draw-text-codepoint
  (foreign-lambda void "DrawTextCodepoint" font integer vector2 float color))
(define draw-text-codepoints
  (foreign-lambda
    void
    "DrawTextCodepoints"
    font
    s32vector
    integer
    vector2
    float
    float
    color))
(define set-text-line-spacing
  (foreign-lambda void "SetTextLineSpacing" integer))
(define measure-text (foreign-lambda integer "MeasureText" c-string integer))
(define measure-text-ex
  (foreign-lambda vector2 "MeasureTextEx" font c-string float float))
(define measure-text-codepoints
  (foreign-lambda
    vector2
    "MeasureTextCodepoints"
    font
    s32vector
    integer
    float
    float))
(define get-glyph-index (foreign-lambda integer "GetGlyphIndex" font integer))
(define get-glyph-info (foreign-lambda glyph-info "GetGlyphInfo" font integer))
(define get-glyph-atlas-rec
  (foreign-lambda rectangle "GetGlyphAtlasRec" font integer))
(define load-utf8 (foreign-lambda c-string "LoadUTF8" s32vector integer))
(define unload-utf8 (foreign-lambda void "UnloadUTF8" c-string))
(define load-codepoints
  (foreign-lambda (c-pointer integer) "LoadCodepoints" c-string s32vector))
(define unload-codepoints (foreign-lambda void "UnloadCodepoints" s32vector))
(define get-codepoint-count
  (foreign-lambda integer "GetCodepointCount" c-string))
(define get-codepoint
  (foreign-lambda integer "GetCodepoint" c-string s32vector))
(define get-codepoint-next
  (foreign-lambda integer "GetCodepointNext" c-string s32vector))
(define get-codepoint-previous
  (foreign-lambda integer "GetCodepointPrevious" c-string s32vector))
(define codepoint-to-utf8
  (foreign-lambda c-string "CodepointToUTF8" integer s32vector))
(define load-text-lines
  (foreign-lambda
    (c-pointer (c-pointer char))
    "LoadTextLines"
    c-string
    s32vector))
(define unload-text-lines
  (foreign-lambda void "UnloadTextLines" (c-pointer (c-pointer char)) integer))
(define text-copy (foreign-lambda integer "TextCopy" c-string c-string))
(define text-is-equal (foreign-lambda bool "TextIsEqual" c-string c-string))
(define text-length (foreign-lambda unsigned-integer "TextLength" c-string))
(define text-subtext
  (foreign-lambda c-string "TextSubtext" c-string integer integer))
(define text-remove-spaces
  (foreign-lambda c-string "TextRemoveSpaces" c-string))
(define get-text-between
  (foreign-lambda c-string "GetTextBetween" c-string c-string c-string))
(define text-replace
  (foreign-lambda c-string "TextReplace" c-string c-string c-string))
(define text-replace-alloc
  (foreign-lambda c-string "TextReplaceAlloc" c-string c-string c-string))
(define text-replace-between
  (foreign-lambda
    c-string
    "TextReplaceBetween"
    c-string
    c-string
    c-string
    c-string))
(define text-replace-between-alloc
  (foreign-lambda
    c-string
    "TextReplaceBetweenAlloc"
    c-string
    c-string
    c-string
    c-string))
(define text-insert
  (foreign-lambda c-string "TextInsert" c-string c-string integer))
(define text-insert-alloc
  (foreign-lambda c-string "TextInsertAlloc" c-string c-string integer))
(define text-join
  (foreign-lambda
    c-string
    "TextJoin"
    (c-pointer (c-pointer char))
    integer
    c-string))
(define text-split
  (foreign-lambda
    (c-pointer (c-pointer char))
    "TextSplit"
    c-string
    char
    s32vector))
(define text-append
  (foreign-lambda void "TextAppend" c-string c-string s32vector))
(define text-find-index
  (foreign-lambda integer "TextFindIndex" c-string c-string))
(define text-to-upper (foreign-lambda c-string "TextToUpper" c-string))
(define text-to-lower (foreign-lambda c-string "TextToLower" c-string))
(define text-to-pascal (foreign-lambda c-string "TextToPascal" c-string))
(define text-to-snake (foreign-lambda c-string "TextToSnake" c-string))
(define text-to-camel (foreign-lambda c-string "TextToCamel" c-string))
(define text-to-integer (foreign-lambda integer "TextToInteger" c-string))
(define text-to-float (foreign-lambda float "TextToFloat" c-string))
(define draw-line-3d (foreign-lambda void "DrawLine3D" vector3 vector3 color))
(define draw-point-3d (foreign-lambda void "DrawPoint3D" vector3 color))
(define draw-circle-3d
  (foreign-lambda void "DrawCircle3D" vector3 float vector3 float color))
(define draw-triangle-3d
  (foreign-lambda void "DrawTriangle3D" vector3 vector3 vector3 color))
(define draw-triangle-strip-3d
  (foreign-lambda
    void
    "DrawTriangleStrip3D"
    (c-pointer (struct ("Vector3")))
    integer
    color))
(define draw-cube
  (foreign-lambda void "DrawCube" vector3 float float float color))
(define draw-v (foreign-lambda void "DrawCubeV" vector3 vector3 color))
(define draw-cube-wires
  (foreign-lambda void "DrawCubeWires" vector3 float float float color))
(define draw-cube-v
  (foreign-lambda void "DrawCubeWiresV" vector3 vector3 color))
(define draw-sphere (foreign-lambda void "DrawSphere" vector3 float color))
(define draw-sphere-ex
  (foreign-lambda void "DrawSphereEx" vector3 float integer integer color))
(define draw-sphere-wires
  (foreign-lambda void "DrawSphereWires" vector3 float integer integer color))
(define draw-cylinder
  (foreign-lambda void "DrawCylinder" vector3 float float float integer color))
(define draw-cylinder-ex
  (foreign-lambda
    void
    "DrawCylinderEx"
    vector3
    vector3
    float
    float
    integer
    color))
(define draw-cylinder-wires
  (foreign-lambda
    void
    "DrawCylinderWires"
    vector3
    float
    float
    float
    integer
    color))
(define draw-cylinder-wires-ex
  (foreign-lambda
    void
    "DrawCylinderWiresEx"
    vector3
    vector3
    float
    float
    integer
    color))
(define draw-capsule
  (foreign-lambda
    void
    "DrawCapsule"
    vector3
    vector3
    float
    integer
    integer
    color))
(define draw-capsule-wires
  (foreign-lambda
    void
    "DrawCapsuleWires"
    vector3
    vector3
    float
    integer
    integer
    color))
(define draw-plane (foreign-lambda void "DrawPlane" vector3 vector2 color))
(define draw-ray (foreign-lambda void "DrawRay" ray color))
(define draw-grid (foreign-lambda void "DrawGrid" integer float))
(define load-model (foreign-lambda model "LoadModel" c-string))
(define load-model-from-mesh (foreign-lambda model "LoadModelFromMesh" mesh))
(define is-model-valid (foreign-lambda bool "IsModelValid" model))
(define unload-model (foreign-lambda void "UnloadModel" model))
(define get-model-bounding-box
  (foreign-lambda bounding-box "GetModelBoundingBox" model))
(define draw-model (foreign-lambda void "DrawModel" model vector3 float color))
(define draw-model-ex
  (foreign-lambda
    void
    "DrawModelEx"
    model
    vector3
    vector3
    float
    vector3
    color))
(define draw-model-wires
  (foreign-lambda void "DrawModelWires" model vector3 float color))
(define draw-model-wires-ex
  (foreign-lambda
    void
    "DrawModelWiresEx"
    model
    vector3
    vector3
    float
    vector3
    color))
(define draw-bounding-box
  (foreign-lambda void "DrawBoundingBox" bounding-box color))
(define draw-billboard
  (foreign-lambda void "DrawBillboard" camera texture-2d vector3 float color))
(define draw-billboard-rec
  (foreign-lambda
    void
    "DrawBillboardRec"
    camera
    texture-2d
    rectangle
    vector3
    vector2
    color))
(define draw-billboard-pro
  (foreign-lambda
    void
    "DrawBillboardPro"
    camera
    texture-2d
    rectangle
    vector3
    vector3
    vector2
    vector2
    float
    color))
(define upload-mesh
  (foreign-lambda void "UploadMesh" (c-pointer (struct ("Mesh"))) bool))
(define update-mesh-buffer
  (foreign-lambda
    void
    "UpdateMeshBuffer"
    mesh
    integer
    (c-pointer void)
    integer
    integer))
(define unload-mesh (foreign-lambda void "UnloadMesh" mesh))
(define draw-mesh (foreign-lambda void "DrawMesh" mesh material matrix))
(define draw-mesh-instanced
  (foreign-lambda
    void
    "DrawMeshInstanced"
    mesh
    material
    (c-pointer (struct ("Matrix")))
    integer))
(define get-mesh-bounding-box
  (foreign-lambda bounding-box "GetMeshBoundingBox" mesh))
(define gen-mesh-tangents
  (foreign-lambda void "GenMeshTangents" (c-pointer (struct ("Mesh")))))
(define export-mesh (foreign-lambda bool "ExportMesh" mesh c-string))
(define export-mesh-as-code
  (foreign-lambda bool "ExportMeshAsCode" mesh c-string))
(define gen-mesh-poly (foreign-lambda mesh "GenMeshPoly" integer float))
(define gen-mesh-plane
  (foreign-lambda mesh "GenMeshPlane" float float integer integer))
(define gen-mesh-cube (foreign-lambda mesh "GenMeshCube" float float float))
(define gen-mesh-sphere
  (foreign-lambda mesh "GenMeshSphere" float integer integer))
(define gen-mesh-hemi-sphere
  (foreign-lambda mesh "GenMeshHemiSphere" float integer integer))
(define gen-mesh-cylinder
  (foreign-lambda mesh "GenMeshCylinder" float float integer))
(define gen-mesh-cone (foreign-lambda mesh "GenMeshCone" float float integer))
(define gen-mesh-torus
  (foreign-lambda mesh "GenMeshTorus" float float integer integer))
(define gen-mesh-knot
  (foreign-lambda mesh "GenMeshKnot" float float integer integer))
(define gen-mesh-heightmap
  (foreign-lambda mesh "GenMeshHeightmap" image vector3))
(define gen-mesh-cubicmap
  (foreign-lambda mesh "GenMeshCubicmap" image vector3))
(define load-materials
  (foreign-lambda
    (c-pointer (struct ("Material")))
    "LoadMaterials"
    c-string
    s32vector))
(define load-material-default (foreign-lambda material "LoadMaterialDefault"))
(define is-material-valid (foreign-lambda bool "IsMaterialValid" material))
(define unload-material (foreign-lambda void "UnloadMaterial" material))
(define set-material-texture
  (foreign-lambda
    void
    "SetMaterialTexture"
    (c-pointer (struct ("Material")))
    integer
    texture-2d))
(define set-model-mesh-material
  (foreign-lambda
    void
    "SetModelMeshMaterial"
    (c-pointer (struct ("Model")))
    integer
    integer))
(define load-model-animations
  (foreign-lambda
    (c-pointer (struct ("ModelAnimation")))
    "LoadModelAnimations"
    c-string
    s32vector))
(define update-model-animation
  (foreign-lambda void "UpdateModelAnimation" model model-animation float))
(define update-model-animation-ex
  (foreign-lambda
    void
    "UpdateModelAnimationEx"
    model
    model-animation
    float
    model-animation
    float
    float))
(define unload-model-animations
  (foreign-lambda
    void
    "UnloadModelAnimations"
    (c-pointer (struct ("ModelAnimation")))
    integer))
(define is-model-animation-valid
  (foreign-lambda bool "IsModelAnimationValid" model model-animation))
(define check-collision-spheres
  (foreign-lambda bool "CheckCollisionSpheres" vector3 float vector3 float))
(define check-collision-boxes
  (foreign-lambda bool "CheckCollisionBoxes" bounding-box bounding-box))
(define check-collision-box-sphere
  (foreign-lambda bool "CheckCollisionBoxSphere" bounding-box vector3 float))
(define get-ray-collision-sphere
  (foreign-lambda ray-collision "GetRayCollisionSphere" ray vector3 float))
(define get-ray-collision-box
  (foreign-lambda ray-collision "GetRayCollisionBox" ray bounding-box))
(define get-ray-collision-mesh
  (foreign-lambda ray-collision "GetRayCollisionMesh" ray mesh matrix))
(define get-ray-collision-triangle
  (foreign-lambda
    ray-collision
    "GetRayCollisionTriangle"
    ray
    vector3
    vector3
    vector3))
(define get-ray-collision-quad
  (foreign-lambda
    ray-collision
    "GetRayCollisionQuad"
    ray
    vector3
    vector3
    vector3
    vector3))
(define init-audio-device (foreign-lambda void "InitAudioDevice"))
(define close-audio-device (foreign-lambda void "CloseAudioDevice"))
(define is-audio-device-ready (foreign-lambda bool "IsAudioDeviceReady"))
(define set-master-volume (foreign-lambda void "SetMasterVolume" float))
(define get-master-volume (foreign-lambda float "GetMasterVolume"))
(define load-wave (foreign-lambda wave "LoadWave" c-string))
(define load-wave-from-memory
  (foreign-lambda
    wave
    "LoadWaveFromMemory"
    c-string
    (c-pointer unsigned-char)
    integer))
(define is-wave-valid (foreign-lambda bool "IsWaveValid" wave))
(define load-sound (foreign-lambda sound "LoadSound" c-string))
(define load-sound-from-wave (foreign-lambda sound "LoadSoundFromWave" wave))
(define load-sound-alias (foreign-lambda sound "LoadSoundAlias" sound))
(define is-sound-valid (foreign-lambda bool "IsSoundValid" sound))
(define update-sound
  (foreign-lambda void "UpdateSound" sound (c-pointer void) integer))
(define unload-wave (foreign-lambda void "UnloadWave" wave))
(define unload-sound (foreign-lambda void "UnloadSound" sound))
(define unload-sound-alias (foreign-lambda void "UnloadSoundAlias" sound))
(define export-wave (foreign-lambda bool "ExportWave" wave c-string))
(define export-wave-as-code
  (foreign-lambda bool "ExportWaveAsCode" wave c-string))
(define play-sound (foreign-lambda void "PlaySound" sound))
(define stop-sound (foreign-lambda void "StopSound" sound))
(define pause-sound (foreign-lambda void "PauseSound" sound))
(define resume-sound (foreign-lambda void "ResumeSound" sound))
(define is-sound-playing (foreign-lambda bool "IsSoundPlaying" sound))
(define set-sound-volume (foreign-lambda void "SetSoundVolume" sound float))
(define set-sound-pitch (foreign-lambda void "SetSoundPitch" sound float))
(define set-sound-pan (foreign-lambda void "SetSoundPan" sound float))
(define wave-copy (foreign-lambda wave "WaveCopy" wave))
(define wave-crop
  (foreign-lambda
    void
    "WaveCrop"
    (c-pointer (struct ("Wave")))
    integer
    integer))
(define wave-format
  (foreign-lambda
    void
    "WaveFormat"
    (c-pointer (struct ("Wave")))
    integer
    integer
    integer))
(define load-wave-samples
  (foreign-lambda (c-pointer float) "LoadWaveSamples" wave))
(define unload-wave-samples
  (foreign-lambda void "UnloadWaveSamples" f32vector))
(define load-music-stream (foreign-lambda music "LoadMusicStream" c-string))
(define load-music-stream-from-memory
  (foreign-lambda
    music
    "LoadMusicStreamFromMemory"
    c-string
    (c-pointer unsigned-char)
    integer))
(define is-music-valid (foreign-lambda bool "IsMusicValid" music))
(define unload-music-stream (foreign-lambda void "UnloadMusicStream" music))
(define play-music-stream (foreign-lambda void "PlayMusicStream" music))
(define is-music-stream-playing
  (foreign-lambda bool "IsMusicStreamPlaying" music))
(define update-music-stream (foreign-lambda void "UpdateMusicStream" music))
(define stop-music-stream (foreign-lambda void "StopMusicStream" music))
(define pause-music-stream (foreign-lambda void "PauseMusicStream" music))
(define resume-music-stream (foreign-lambda void "ResumeMusicStream" music))
(define seek-music-stream (foreign-lambda void "SeekMusicStream" music float))
(define set-music-volume (foreign-lambda void "SetMusicVolume" music float))
(define set-music-pitch (foreign-lambda void "SetMusicPitch" music float))
(define set-music-pan (foreign-lambda void "SetMusicPan" music float))
(define get-music-time-length
  (foreign-lambda float "GetMusicTimeLength" music))
(define get-music-time-played
  (foreign-lambda float "GetMusicTimePlayed" music))
(define load-audio-stream
  (foreign-lambda
    audio-stream
    "LoadAudioStream"
    unsigned-integer
    unsigned-integer
    unsigned-integer))
(define is-audio-stream-valid
  (foreign-lambda bool "IsAudioStreamValid" audio-stream))
(define unload-audio-stream
  (foreign-lambda void "UnloadAudioStream" audio-stream))
(define update-audio-stream
  (foreign-lambda
    void
    "UpdateAudioStream"
    audio-stream
    (c-pointer void)
    integer))
(define is-audio-stream-processed
  (foreign-lambda bool "IsAudioStreamProcessed" audio-stream))
(define play-audio-stream (foreign-lambda void "PlayAudioStream" audio-stream))
(define pause-audio-stream
  (foreign-lambda void "PauseAudioStream" audio-stream))
(define resume-audio-stream
  (foreign-lambda void "ResumeAudioStream" audio-stream))
(define is-audio-stream-playing
  (foreign-lambda bool "IsAudioStreamPlaying" audio-stream))
(define stop-audio-stream (foreign-lambda void "StopAudioStream" audio-stream))
(define set-audio-stream-volume
  (foreign-lambda void "SetAudioStreamVolume" audio-stream float))
(define set-audio-stream-pitch
  (foreign-lambda void "SetAudioStreamPitch" audio-stream float))
(define set-audio-stream-pan
  (foreign-lambda void "SetAudioStreamPan" audio-stream float))
(define set-audio-stream-buffer-size-default
  (foreign-lambda void "SetAudioStreamBufferSizeDefault" integer))
