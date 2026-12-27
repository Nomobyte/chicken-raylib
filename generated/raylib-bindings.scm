(begin
  (define FLAG_VSYNC_HINT 64)
  (define FLAG_FULLSCREEN_MODE 2)
  (define FLAG_WINDOW_RESIZABLE 4)
  (define FLAG_WINDOW_UNDECORATED 8)
  (define FLAG_WINDOW_HIDDEN 128)
  (define FLAG_WINDOW_MINIMIZED 512)
  (define FLAG_WINDOW_MAXIMIZED 1024)
  (define FLAG_WINDOW_UNFOCUSED 2048)
  (define FLAG_WINDOW_TOPMOST 4096)
  (define FLAG_WINDOW_ALWAYS_RUN 256)
  (define FLAG_WINDOW_TRANSPARENT 16)
  (define FLAG_WINDOW_HIGHDPI 8192)
  (define FLAG_WINDOW_MOUSE_PASSTHROUGH 16384)
  (define FLAG_BORDERLESS_WINDOWED_MODE 32768)
  (define FLAG_MSAA_4X_HINT 32)
  (define FLAG_INTERLACED_HINT 65536))
(begin
  (define LOG_ALL 0)
  (define LOG_TRACE 1)
  (define LOG_DEBUG 2)
  (define LOG_INFO 3)
  (define LOG_WARNING 4)
  (define LOG_ERROR 5)
  (define LOG_FATAL 6)
  (define LOG_NONE 7))
(begin
  (define KEY_NULL 0)
  (define KEY_APOSTROPHE 39)
  (define KEY_COMMA 44)
  (define KEY_MINUS 45)
  (define KEY_PERIOD 46)
  (define KEY_SLASH 47)
  (define KEY_ZERO 48)
  (define KEY_ONE 49)
  (define KEY_TWO 50)
  (define KEY_THREE 51)
  (define KEY_FOUR 52)
  (define KEY_FIVE 53)
  (define KEY_SIX 54)
  (define KEY_SEVEN 55)
  (define KEY_EIGHT 56)
  (define KEY_NINE 57)
  (define KEY_SEMICOLON 59)
  (define KEY_EQUAL 61)
  (define KEY_A 65)
  (define KEY_B 66)
  (define KEY_C 67)
  (define KEY_D 68)
  (define KEY_E 69)
  (define KEY_F 70)
  (define KEY_G 71)
  (define KEY_H 72)
  (define KEY_I 73)
  (define KEY_J 74)
  (define KEY_K 75)
  (define KEY_L 76)
  (define KEY_M 77)
  (define KEY_N 78)
  (define KEY_O 79)
  (define KEY_P 80)
  (define KEY_Q 81)
  (define KEY_R 82)
  (define KEY_S 83)
  (define KEY_T 84)
  (define KEY_U 85)
  (define KEY_V 86)
  (define KEY_W 87)
  (define KEY_X 88)
  (define KEY_Y 89)
  (define KEY_Z 90)
  (define KEY_LEFT_BRACKET 91)
  (define KEY_BACKSLASH 92)
  (define KEY_RIGHT_BRACKET 93)
  (define KEY_GRAVE 96)
  (define KEY_SPACE 32)
  (define KEY_ESCAPE 256)
  (define KEY_ENTER 257)
  (define KEY_TAB 258)
  (define KEY_BACKSPACE 259)
  (define KEY_INSERT 260)
  (define KEY_DELETE 261)
  (define KEY_RIGHT 262)
  (define KEY_LEFT 263)
  (define KEY_DOWN 264)
  (define KEY_UP 265)
  (define KEY_PAGE_UP 266)
  (define KEY_PAGE_DOWN 267)
  (define KEY_HOME 268)
  (define KEY_END 269)
  (define KEY_CAPS_LOCK 280)
  (define KEY_SCROLL_LOCK 281)
  (define KEY_NUM_LOCK 282)
  (define KEY_PRINT_SCREEN 283)
  (define KEY_PAUSE 284)
  (define KEY_F1 290)
  (define KEY_F2 291)
  (define KEY_F3 292)
  (define KEY_F4 293)
  (define KEY_F5 294)
  (define KEY_F6 295)
  (define KEY_F7 296)
  (define KEY_F8 297)
  (define KEY_F9 298)
  (define KEY_F10 299)
  (define KEY_F11 300)
  (define KEY_F12 301)
  (define KEY_LEFT_SHIFT 340)
  (define KEY_LEFT_CONTROL 341)
  (define KEY_LEFT_ALT 342)
  (define KEY_LEFT_SUPER 343)
  (define KEY_RIGHT_SHIFT 344)
  (define KEY_RIGHT_CONTROL 345)
  (define KEY_RIGHT_ALT 346)
  (define KEY_RIGHT_SUPER 347)
  (define KEY_KB_MENU 348)
  (define KEY_KP_0 320)
  (define KEY_KP_1 321)
  (define KEY_KP_2 322)
  (define KEY_KP_3 323)
  (define KEY_KP_4 324)
  (define KEY_KP_5 325)
  (define KEY_KP_6 326)
  (define KEY_KP_7 327)
  (define KEY_KP_8 328)
  (define KEY_KP_9 329)
  (define KEY_KP_DECIMAL 330)
  (define KEY_KP_DIVIDE 331)
  (define KEY_KP_MULTIPLY 332)
  (define KEY_KP_SUBTRACT 333)
  (define KEY_KP_ADD 334)
  (define KEY_KP_ENTER 335)
  (define KEY_KP_EQUAL 336)
  (define KEY_BACK 4)
  (define KEY_MENU 5)
  (define KEY_VOLUME_UP 24)
  (define KEY_VOLUME_DOWN 25))
(begin
  (define MOUSE_BUTTON_LEFT 0)
  (define MOUSE_BUTTON_RIGHT 1)
  (define MOUSE_BUTTON_MIDDLE 2)
  (define MOUSE_BUTTON_SIDE 3)
  (define MOUSE_BUTTON_EXTRA 4)
  (define MOUSE_BUTTON_FORWARD 5)
  (define MOUSE_BUTTON_BACK 6))
(begin
  (define MOUSE_CURSOR_DEFAULT 0)
  (define MOUSE_CURSOR_ARROW 1)
  (define MOUSE_CURSOR_IBEAM 2)
  (define MOUSE_CURSOR_CROSSHAIR 3)
  (define MOUSE_CURSOR_POINTING_HAND 4)
  (define MOUSE_CURSOR_RESIZE_EW 5)
  (define MOUSE_CURSOR_RESIZE_NS 6)
  (define MOUSE_CURSOR_RESIZE_NWSE 7)
  (define MOUSE_CURSOR_RESIZE_NESW 8)
  (define MOUSE_CURSOR_RESIZE_ALL 9)
  (define MOUSE_CURSOR_NOT_ALLOWED 10))
(begin
  (define GAMEPAD_BUTTON_UNKNOWN 0)
  (define GAMEPAD_BUTTON_LEFT_FACE_UP 1)
  (define GAMEPAD_BUTTON_LEFT_FACE_RIGHT 2)
  (define GAMEPAD_BUTTON_LEFT_FACE_DOWN 3)
  (define GAMEPAD_BUTTON_LEFT_FACE_LEFT 4)
  (define GAMEPAD_BUTTON_RIGHT_FACE_UP 5)
  (define GAMEPAD_BUTTON_RIGHT_FACE_RIGHT 6)
  (define GAMEPAD_BUTTON_RIGHT_FACE_DOWN 7)
  (define GAMEPAD_BUTTON_RIGHT_FACE_LEFT 8)
  (define GAMEPAD_BUTTON_LEFT_TRIGGER_1 9)
  (define GAMEPAD_BUTTON_LEFT_TRIGGER_2 10)
  (define GAMEPAD_BUTTON_RIGHT_TRIGGER_1 11)
  (define GAMEPAD_BUTTON_RIGHT_TRIGGER_2 12)
  (define GAMEPAD_BUTTON_MIDDLE_LEFT 13)
  (define GAMEPAD_BUTTON_MIDDLE 14)
  (define GAMEPAD_BUTTON_MIDDLE_RIGHT 15)
  (define GAMEPAD_BUTTON_LEFT_THUMB 16)
  (define GAMEPAD_BUTTON_RIGHT_THUMB 17))
(begin
  (define GAMEPAD_AXIS_LEFT_X 0)
  (define GAMEPAD_AXIS_LEFT_Y 1)
  (define GAMEPAD_AXIS_RIGHT_X 2)
  (define GAMEPAD_AXIS_RIGHT_Y 3)
  (define GAMEPAD_AXIS_LEFT_TRIGGER 4)
  (define GAMEPAD_AXIS_RIGHT_TRIGGER 5))
(begin
  (define MATERIAL_MAP_ALBEDO 0)
  (define MATERIAL_MAP_METALNESS 1)
  (define MATERIAL_MAP_NORMAL 2)
  (define MATERIAL_MAP_ROUGHNESS 3)
  (define MATERIAL_MAP_OCCLUSION 4)
  (define MATERIAL_MAP_EMISSION 5)
  (define MATERIAL_MAP_HEIGHT 6)
  (define MATERIAL_MAP_CUBEMAP 7)
  (define MATERIAL_MAP_IRRADIANCE 8)
  (define MATERIAL_MAP_PREFILTER 9)
  (define MATERIAL_MAP_BRDF 10))
(begin
  (define SHADER_LOC_VERTEX_POSITION 0)
  (define SHADER_LOC_VERTEX_TEXCOORD01 1)
  (define SHADER_LOC_VERTEX_TEXCOORD02 2)
  (define SHADER_LOC_VERTEX_NORMAL 3)
  (define SHADER_LOC_VERTEX_TANGENT 4)
  (define SHADER_LOC_VERTEX_COLOR 5)
  (define SHADER_LOC_MATRIX_MVP 6)
  (define SHADER_LOC_MATRIX_VIEW 7)
  (define SHADER_LOC_MATRIX_PROJECTION 8)
  (define SHADER_LOC_MATRIX_MODEL 9)
  (define SHADER_LOC_MATRIX_NORMAL 10)
  (define SHADER_LOC_VECTOR_VIEW 11)
  (define SHADER_LOC_COLOR_DIFFUSE 12)
  (define SHADER_LOC_COLOR_SPECULAR 13)
  (define SHADER_LOC_COLOR_AMBIENT 14)
  (define SHADER_LOC_MAP_ALBEDO 15)
  (define SHADER_LOC_MAP_METALNESS 16)
  (define SHADER_LOC_MAP_NORMAL 17)
  (define SHADER_LOC_MAP_ROUGHNESS 18)
  (define SHADER_LOC_MAP_OCCLUSION 19)
  (define SHADER_LOC_MAP_EMISSION 20)
  (define SHADER_LOC_MAP_HEIGHT 21)
  (define SHADER_LOC_MAP_CUBEMAP 22)
  (define SHADER_LOC_MAP_IRRADIANCE 23)
  (define SHADER_LOC_MAP_PREFILTER 24)
  (define SHADER_LOC_MAP_BRDF 25)
  (define SHADER_LOC_VERTEX_BONEIDS 26)
  (define SHADER_LOC_VERTEX_BONEWEIGHTS 27)
  (define SHADER_LOC_MATRIX_BONETRANSFORMS 28)
  (define SHADER_LOC_VERTEX_INSTANCETRANSFORM 29))
(begin
  (define SHADER_UNIFORM_FLOAT 0)
  (define SHADER_UNIFORM_VEC2 1)
  (define SHADER_UNIFORM_VEC3 2)
  (define SHADER_UNIFORM_VEC4 3)
  (define SHADER_UNIFORM_INT 4)
  (define SHADER_UNIFORM_IVEC2 5)
  (define SHADER_UNIFORM_IVEC3 6)
  (define SHADER_UNIFORM_IVEC4 7)
  (define SHADER_UNIFORM_UINT 8)
  (define SHADER_UNIFORM_UIVEC2 9)
  (define SHADER_UNIFORM_UIVEC3 10)
  (define SHADER_UNIFORM_UIVEC4 11)
  (define SHADER_UNIFORM_SAMPLER2D 12))
(begin
  (define SHADER_ATTRIB_FLOAT 0)
  (define SHADER_ATTRIB_VEC2 1)
  (define SHADER_ATTRIB_VEC3 2)
  (define SHADER_ATTRIB_VEC4 3))
(begin
  (define PIXELFORMAT_UNCOMPRESSED_GRAYSCALE 1)
  (define PIXELFORMAT_UNCOMPRESSED_GRAY_ALPHA 2)
  (define PIXELFORMAT_UNCOMPRESSED_R5G6B5 3)
  (define PIXELFORMAT_UNCOMPRESSED_R8G8B8 4)
  (define PIXELFORMAT_UNCOMPRESSED_R5G5B5A1 5)
  (define PIXELFORMAT_UNCOMPRESSED_R4G4B4A4 6)
  (define PIXELFORMAT_UNCOMPRESSED_R8G8B8A8 7)
  (define PIXELFORMAT_UNCOMPRESSED_R32 8)
  (define PIXELFORMAT_UNCOMPRESSED_R32G32B32 9)
  (define PIXELFORMAT_UNCOMPRESSED_R32G32B32A32 10)
  (define PIXELFORMAT_UNCOMPRESSED_R16 11)
  (define PIXELFORMAT_UNCOMPRESSED_R16G16B16 12)
  (define PIXELFORMAT_UNCOMPRESSED_R16G16B16A16 13)
  (define PIXELFORMAT_COMPRESSED_DXT1_RGB 14)
  (define PIXELFORMAT_COMPRESSED_DXT1_RGBA 15)
  (define PIXELFORMAT_COMPRESSED_DXT3_RGBA 16)
  (define PIXELFORMAT_COMPRESSED_DXT5_RGBA 17)
  (define PIXELFORMAT_COMPRESSED_ETC1_RGB 18)
  (define PIXELFORMAT_COMPRESSED_ETC2_RGB 19)
  (define PIXELFORMAT_COMPRESSED_ETC2_EAC_RGBA 20)
  (define PIXELFORMAT_COMPRESSED_PVRT_RGB 21)
  (define PIXELFORMAT_COMPRESSED_PVRT_RGBA 22)
  (define PIXELFORMAT_COMPRESSED_ASTC_4x4_RGBA 23)
  (define PIXELFORMAT_COMPRESSED_ASTC_8x8_RGBA 24))
(begin
  (define TEXTURE_FILTER_POINT 0)
  (define TEXTURE_FILTER_BILINEAR 1)
  (define TEXTURE_FILTER_TRILINEAR 2)
  (define TEXTURE_FILTER_ANISOTROPIC_4X 3)
  (define TEXTURE_FILTER_ANISOTROPIC_8X 4)
  (define TEXTURE_FILTER_ANISOTROPIC_16X 5))
(begin
  (define TEXTURE_WRAP_REPEAT 0)
  (define TEXTURE_WRAP_CLAMP 1)
  (define TEXTURE_WRAP_MIRROR_REPEAT 2)
  (define TEXTURE_WRAP_MIRROR_CLAMP 3))
(begin
  (define CUBEMAP_LAYOUT_AUTO_DETECT 0)
  (define CUBEMAP_LAYOUT_LINE_VERTICAL 1)
  (define CUBEMAP_LAYOUT_LINE_HORIZONTAL 2)
  (define CUBEMAP_LAYOUT_CROSS_THREE_BY_FOUR 3)
  (define CUBEMAP_LAYOUT_CROSS_FOUR_BY_THREE 4))
(begin (define FONT_DEFAULT 0) (define FONT_BITMAP 1) (define FONT_SDF 2))
(begin
  (define BLEND_ALPHA 0)
  (define BLEND_ADDITIVE 1)
  (define BLEND_MULTIPLIED 2)
  (define BLEND_ADD_COLORS 3)
  (define BLEND_SUBTRACT_COLORS 4)
  (define BLEND_ALPHA_PREMULTIPLY 5)
  (define BLEND_CUSTOM 6)
  (define BLEND_CUSTOM_SEPARATE 7))
(begin
  (define GESTURE_NONE 0)
  (define GESTURE_TAP 1)
  (define GESTURE_DOUBLETAP 2)
  (define GESTURE_HOLD 4)
  (define GESTURE_DRAG 8)
  (define GESTURE_SWIPE_RIGHT 16)
  (define GESTURE_SWIPE_LEFT 32)
  (define GESTURE_SWIPE_UP 64)
  (define GESTURE_SWIPE_DOWN 128)
  (define GESTURE_PINCH_IN 256)
  (define GESTURE_PINCH_OUT 512))
(begin
  (define CAMERA_CUSTOM 0)
  (define CAMERA_FREE 1)
  (define CAMERA_ORBITAL 2)
  (define CAMERA_FIRST_PERSON 3)
  (define CAMERA_THIRD_PERSON 4))
(begin (define CAMERA_PERSPECTIVE 0) (define CAMERA_ORTHOGRAPHIC 1))
(begin
  (define NPATCH_NINE_PATCH 0)
  (define NPATCH_THREE_PATCH_VERTICAL 1)
  (define NPATCH_THREE_PATCH_HORIZONTAL 2))
(define-foreign-type quaternion vector4)
(define-foreign-type texture-2d texture)
(define-foreign-type texture-cubemap texture)
(define-foreign-type render-texture-2d render-texture)
(define-foreign-type camera camera-3d)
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
      (lambda (vec) (f32vector-ref vec 0))
      (lambda (vec x) (f32vector-set! vec 0 x))))
  (define vector2-y
    (getter-with-setter
      (lambda (vec) (f32vector-ref vec 1))
      (lambda (vec y) (f32vector-set! vec 1 y)))))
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
      (lambda (vec) (f32vector-ref vec 0))
      (lambda (vec x) (f32vector-set! vec 0 x))))
  (define vector3-y
    (getter-with-setter
      (lambda (vec) (f32vector-ref vec 1))
      (lambda (vec y) (f32vector-set! vec 1 y))))
  (define vector3-z
    (getter-with-setter
      (lambda (vec) (f32vector-ref vec 2))
      (lambda (vec z) (f32vector-set! vec 2 z)))))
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
      (lambda (vec) (f32vector-ref vec 0))
      (lambda (vec x) (f32vector-set! vec 0 x))))
  (define vector4-y
    (getter-with-setter
      (lambda (vec) (f32vector-ref vec 1))
      (lambda (vec y) (f32vector-set! vec 1 y))))
  (define vector4-z
    (getter-with-setter
      (lambda (vec) (f32vector-ref vec 2))
      (lambda (vec z) (f32vector-set! vec 2 z))))
  (define vector4-w
    (getter-with-setter
      (lambda (vec) (f32vector-ref vec 3))
      (lambda (vec w) (f32vector-set! vec 3 w)))))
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
      (lambda (vec) (f32vector-ref vec 0))
      (lambda (vec m0) (f32vector-set! vec 0 m0))))
  (define matrix-m4
    (getter-with-setter
      (lambda (vec) (f32vector-ref vec 1))
      (lambda (vec m4) (f32vector-set! vec 1 m4))))
  (define matrix-m8
    (getter-with-setter
      (lambda (vec) (f32vector-ref vec 2))
      (lambda (vec m8) (f32vector-set! vec 2 m8))))
  (define matrix-m12
    (getter-with-setter
      (lambda (vec) (f32vector-ref vec 3))
      (lambda (vec m12) (f32vector-set! vec 3 m12))))
  (define matrix-m1
    (getter-with-setter
      (lambda (vec) (f32vector-ref vec 4))
      (lambda (vec m1) (f32vector-set! vec 4 m1))))
  (define matrix-m5
    (getter-with-setter
      (lambda (vec) (f32vector-ref vec 5))
      (lambda (vec m5) (f32vector-set! vec 5 m5))))
  (define matrix-m9
    (getter-with-setter
      (lambda (vec) (f32vector-ref vec 6))
      (lambda (vec m9) (f32vector-set! vec 6 m9))))
  (define matrix-m13
    (getter-with-setter
      (lambda (vec) (f32vector-ref vec 7))
      (lambda (vec m13) (f32vector-set! vec 7 m13))))
  (define matrix-m2
    (getter-with-setter
      (lambda (vec) (f32vector-ref vec 8))
      (lambda (vec m2) (f32vector-set! vec 8 m2))))
  (define matrix-m6
    (getter-with-setter
      (lambda (vec) (f32vector-ref vec 9))
      (lambda (vec m6) (f32vector-set! vec 9 m6))))
  (define matrix-m10
    (getter-with-setter
      (lambda (vec) (f32vector-ref vec 10))
      (lambda (vec m10) (f32vector-set! vec 10 m10))))
  (define matrix-m14
    (getter-with-setter
      (lambda (vec) (f32vector-ref vec 11))
      (lambda (vec m14) (f32vector-set! vec 11 m14))))
  (define matrix-m3
    (getter-with-setter
      (lambda (vec) (f32vector-ref vec 12))
      (lambda (vec m3) (f32vector-set! vec 12 m3))))
  (define matrix-m7
    (getter-with-setter
      (lambda (vec) (f32vector-ref vec 13))
      (lambda (vec m7) (f32vector-set! vec 13 m7))))
  (define matrix-m11
    (getter-with-setter
      (lambda (vec) (f32vector-ref vec 14))
      (lambda (vec m11) (f32vector-set! vec 14 m11))))
  (define matrix-m15
    (getter-with-setter
      (lambda (vec) (f32vector-ref vec 15))
      (lambda (vec m15) (f32vector-set! vec 15 m15)))))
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
      (lambda (vec) (u8vector-ref vec 0))
      (lambda (vec r) (u8vector-set! vec 0 r))))
  (define color-g
    (getter-with-setter
      (lambda (vec) (u8vector-ref vec 1))
      (lambda (vec g) (u8vector-set! vec 1 g))))
  (define color-b
    (getter-with-setter
      (lambda (vec) (u8vector-ref vec 2))
      (lambda (vec b) (u8vector-set! vec 2 b))))
  (define color-a
    (getter-with-setter
      (lambda (vec) (u8vector-ref vec 3))
      (lambda (vec a) (u8vector-set! vec 3 a)))))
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
      (lambda (vec) (f32vector-ref vec 0))
      (lambda (vec x) (f32vector-set! vec 0 x))))
  (define rectangle-y
    (getter-with-setter
      (lambda (vec) (f32vector-ref vec 1))
      (lambda (vec y) (f32vector-set! vec 1 y))))
  (define rectangle-width
    (getter-with-setter
      (lambda (vec) (f32vector-ref vec 2))
      (lambda (vec width) (f32vector-set! vec 2 width))))
  (define rectangle-height
    (getter-with-setter
      (lambda (vec) (f32vector-ref vec 3))
      (lambda (vec height) (f32vector-set! vec 3 height)))))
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
      "Image _tmpp = { 0 };\nImage * _tmp = &_tmpp;\n_tmp->data = data;_tmp->width = width;_tmp->height = height;_tmp->mipmaps = mipmaps;_tmp->format = format;\nC_return(_tmpp);"))
  (define image-data
    (getter-with-setter
      (foreign-lambda*
        (c-pointer void)
        ((image _tmp))
        "\nC_return(_tmp.data);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer image) _tmp) ((c-pointer void) _value))
           "_tmp->data = _value;")
         (make-locative s)
         v))))
  (define image-width
    (getter-with-setter
      (foreign-lambda* integer ((image _tmp)) "\nC_return(_tmp.width);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer image) _tmp) (integer _value))
           "_tmp->width = _value;")
         (make-locative s)
         v))))
  (define image-height
    (getter-with-setter
      (foreign-lambda* integer ((image _tmp)) "\nC_return(_tmp.height);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer image) _tmp) (integer _value))
           "_tmp->height = _value;")
         (make-locative s)
         v))))
  (define image-mipmaps
    (getter-with-setter
      (foreign-lambda* integer ((image _tmp)) "\nC_return(_tmp.mipmaps);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer image) _tmp) (integer _value))
           "_tmp->mipmaps = _value;")
         (make-locative s)
         v))))
  (define image-format
    (getter-with-setter
      (foreign-lambda* integer ((image _tmp)) "\nC_return(_tmp.format);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer image) _tmp) (integer _value))
           "_tmp->format = _value;")
         (make-locative s)
         v)))))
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
      "Texture _tmpp = { 0 };\nTexture * _tmp = &_tmpp;\n_tmp->id = id;_tmp->width = width;_tmp->height = height;_tmp->mipmaps = mipmaps;_tmp->format = format;\nC_return(_tmpp);"))
  (define texture-id
    (getter-with-setter
      (foreign-lambda*
        unsigned-integer
        ((texture _tmp))
        "\nC_return(_tmp.id);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer texture) _tmp) (unsigned-integer _value))
           "_tmp->id = _value;")
         (make-locative s)
         v))))
  (define texture-width
    (getter-with-setter
      (foreign-lambda* integer ((texture _tmp)) "\nC_return(_tmp.width);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer texture) _tmp) (integer _value))
           "_tmp->width = _value;")
         (make-locative s)
         v))))
  (define texture-height
    (getter-with-setter
      (foreign-lambda* integer ((texture _tmp)) "\nC_return(_tmp.height);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer texture) _tmp) (integer _value))
           "_tmp->height = _value;")
         (make-locative s)
         v))))
  (define texture-mipmaps
    (getter-with-setter
      (foreign-lambda* integer ((texture _tmp)) "\nC_return(_tmp.mipmaps);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer texture) _tmp) (integer _value))
           "_tmp->mipmaps = _value;")
         (make-locative s)
         v))))
  (define texture-format
    (getter-with-setter
      (foreign-lambda* integer ((texture _tmp)) "\nC_return(_tmp.format);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer texture) _tmp) (integer _value))
           "_tmp->format = _value;")
         (make-locative s)
         v)))))
(begin
  (define-foreign-type render-texture (struct ("RenderTexture")))
  (define make-render-texture
    (foreign-lambda*
      render-texture
      ((unsigned-integer id) (texture texture) (texture depth))
      "RenderTexture _tmpp = { 0 };\nRenderTexture * _tmp = &_tmpp;\n_tmp->id = id;_tmp->texture = texture;_tmp->depth = depth;\nC_return(_tmpp);"))
  (define render-texture-id
    (getter-with-setter
      (foreign-lambda*
        unsigned-integer
        ((render-texture _tmp))
        "\nC_return(_tmp.id);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer render-texture) _tmp) (unsigned-integer _value))
           "_tmp->id = _value;")
         (make-locative s)
         v))))
  (define render-texture-texture
    (getter-with-setter
      (foreign-lambda*
        texture
        ((render-texture _tmp))
        "\nC_return(_tmp.texture);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer render-texture) _tmp) (texture _value))
           "_tmp->texture = _value;")
         (make-locative s)
         v))))
  (define render-texture-depth
    (getter-with-setter
      (foreign-lambda*
        texture
        ((render-texture _tmp))
        "\nC_return(_tmp.depth);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer render-texture) _tmp) (texture _value))
           "_tmp->depth = _value;")
         (make-locative s)
         v)))))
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
      "NPatchInfo _tmpp = { 0 };\nNPatchInfo * _tmp = &_tmpp;\n_tmp->source = source;_tmp->left = left;_tmp->top = top;_tmp->right = right;_tmp->bottom = bottom;_tmp->layout = layout;\nC_return(_tmpp);"))
  (define n-patch-info-source
    (getter-with-setter
      (foreign-lambda*
        rectangle
        ((n-patch-info _tmp))
        "\nC_return(_tmp.source);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer n-patch-info) _tmp) (rectangle _value))
           "_tmp->source = _value;")
         (make-locative s)
         v))))
  (define n-patch-info-left
    (getter-with-setter
      (foreign-lambda* integer ((n-patch-info _tmp)) "\nC_return(_tmp.left);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer n-patch-info) _tmp) (integer _value))
           "_tmp->left = _value;")
         (make-locative s)
         v))))
  (define n-patch-info-top
    (getter-with-setter
      (foreign-lambda* integer ((n-patch-info _tmp)) "\nC_return(_tmp.top);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer n-patch-info) _tmp) (integer _value))
           "_tmp->top = _value;")
         (make-locative s)
         v))))
  (define n-patch-info-right
    (getter-with-setter
      (foreign-lambda* integer ((n-patch-info _tmp)) "\nC_return(_tmp.right);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer n-patch-info) _tmp) (integer _value))
           "_tmp->right = _value;")
         (make-locative s)
         v))))
  (define n-patch-info-bottom
    (getter-with-setter
      (foreign-lambda*
        integer
        ((n-patch-info _tmp))
        "\nC_return(_tmp.bottom);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer n-patch-info) _tmp) (integer _value))
           "_tmp->bottom = _value;")
         (make-locative s)
         v))))
  (define n-patch-info-layout
    (getter-with-setter
      (foreign-lambda*
        integer
        ((n-patch-info _tmp))
        "\nC_return(_tmp.layout);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer n-patch-info) _tmp) (integer _value))
           "_tmp->layout = _value;")
         (make-locative s)
         v)))))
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
      "GlyphInfo _tmpp = { 0 };\nGlyphInfo * _tmp = &_tmpp;\n_tmp->value = value;_tmp->offsetX = offsetX;_tmp->offsetY = offsetY;_tmp->advanceX = advanceX;_tmp->image = image;\nC_return(_tmpp);"))
  (define glyph-info-value
    (getter-with-setter
      (foreign-lambda* integer ((glyph-info _tmp)) "\nC_return(_tmp.value);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer glyph-info) _tmp) (integer _value))
           "_tmp->value = _value;")
         (make-locative s)
         v))))
  (define glyph-info-x
    (getter-with-setter
      (foreign-lambda* integer ((glyph-info _tmp)) "\nC_return(_tmp.offsetX);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer glyph-info) _tmp) (integer _value))
           "_tmp->offsetX = _value;")
         (make-locative s)
         v))))
  (define glyph-info-y
    (getter-with-setter
      (foreign-lambda* integer ((glyph-info _tmp)) "\nC_return(_tmp.offsetY);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer glyph-info) _tmp) (integer _value))
           "_tmp->offsetY = _value;")
         (make-locative s)
         v))))
  (define glyph-info-x
    (getter-with-setter
      (foreign-lambda*
        integer
        ((glyph-info _tmp))
        "\nC_return(_tmp.advanceX);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer glyph-info) _tmp) (integer _value))
           "_tmp->advanceX = _value;")
         (make-locative s)
         v))))
  (define glyph-info-image
    (getter-with-setter
      (foreign-lambda* image ((glyph-info _tmp)) "\nC_return(_tmp.image);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer glyph-info) _tmp) (image _value))
           "_tmp->image = _value;")
         (make-locative s)
         v)))))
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
      "Font _tmpp = { 0 };\nFont * _tmp = &_tmpp;\n_tmp->baseSize = baseSize;_tmp->glyphCount = glyphCount;_tmp->glyphPadding = glyphPadding;_tmp->texture = texture;_tmp->recs = recs;_tmp->glyphs = glyphs;\nC_return(_tmpp);"))
  (define font-base-size
    (getter-with-setter
      (foreign-lambda* integer ((font _tmp)) "\nC_return(_tmp.baseSize);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer font) _tmp) (integer _value))
           "_tmp->baseSize = _value;")
         (make-locative s)
         v))))
  (define font-glyph-count
    (getter-with-setter
      (foreign-lambda* integer ((font _tmp)) "\nC_return(_tmp.glyphCount);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer font) _tmp) (integer _value))
           "_tmp->glyphCount = _value;")
         (make-locative s)
         v))))
  (define font-glyph-padding
    (getter-with-setter
      (foreign-lambda* integer ((font _tmp)) "\nC_return(_tmp.glyphPadding);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer font) _tmp) (integer _value))
           "_tmp->glyphPadding = _value;")
         (make-locative s)
         v))))
  (define font-texture
    (getter-with-setter
      (foreign-lambda* texture-2d ((font _tmp)) "\nC_return(_tmp.texture);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer font) _tmp) (texture-2d _value))
           "_tmp->texture = _value;")
         (make-locative s)
         v))))
  (define font-recs
    (getter-with-setter
      (foreign-lambda*
        (c-pointer (struct ("Rectangle")))
        ((font _tmp))
        "\nC_return(_tmp.recs);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer font) _tmp)
            ((c-pointer (struct ("Rectangle"))) _value))
           "_tmp->recs = _value;")
         (make-locative s)
         v))))
  (define font-glyphs
    (getter-with-setter
      (foreign-lambda*
        (c-pointer (struct ("GlyphInfo")))
        ((font _tmp))
        "\nC_return(_tmp.glyphs);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer font) _tmp)
            ((c-pointer (struct ("GlyphInfo"))) _value))
           "_tmp->glyphs = _value;")
         (make-locative s)
         v)))))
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
      "Camera3D _tmpp = { 0 };\nCamera3D * _tmp = &_tmpp;\n_tmp->position = position;_tmp->target = target;_tmp->up = up;_tmp->fovy = fovy;_tmp->projection = projection;\nC_return(_tmpp);"))
  (define camera-3d-position
    (getter-with-setter
      (foreign-lambda* vector3 ((camera-3d _tmp)) "\nC_return(_tmp.position);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer camera-3d) _tmp) (vector3 _value))
           "_tmp->position = _value;")
         (make-locative s)
         v))))
  (define camera-3d-target
    (getter-with-setter
      (foreign-lambda* vector3 ((camera-3d _tmp)) "\nC_return(_tmp.target);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer camera-3d) _tmp) (vector3 _value))
           "_tmp->target = _value;")
         (make-locative s)
         v))))
  (define camera-3d-up
    (getter-with-setter
      (foreign-lambda* vector3 ((camera-3d _tmp)) "\nC_return(_tmp.up);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer camera-3d) _tmp) (vector3 _value))
           "_tmp->up = _value;")
         (make-locative s)
         v))))
  (define camera-3d-fovy
    (getter-with-setter
      (foreign-lambda* float ((camera-3d _tmp)) "\nC_return(_tmp.fovy);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer camera-3d) _tmp) (float _value))
           "_tmp->fovy = _value;")
         (make-locative s)
         v))))
  (define camera-3d-projection
    (getter-with-setter
      (foreign-lambda*
        integer
        ((camera-3d _tmp))
        "\nC_return(_tmp.projection);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer camera-3d) _tmp) (integer _value))
           "_tmp->projection = _value;")
         (make-locative s)
         v)))))
(begin
  (define-foreign-type camera-2d (struct ("Camera2D")))
  (define make-camera-2d
    (foreign-lambda*
      camera-2d
      ((vector2 offset) (vector2 target) (float rotation) (float zoom))
      "Camera2D _tmpp = { 0 };\nCamera2D * _tmp = &_tmpp;\n_tmp->offset = offset;_tmp->target = target;_tmp->rotation = rotation;_tmp->zoom = zoom;\nC_return(_tmpp);"))
  (define camera-2d-offset
    (getter-with-setter
      (foreign-lambda* vector2 ((camera-2d _tmp)) "\nC_return(_tmp.offset);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer camera-2d) _tmp) (vector2 _value))
           "_tmp->offset = _value;")
         (make-locative s)
         v))))
  (define camera-2d-target
    (getter-with-setter
      (foreign-lambda* vector2 ((camera-2d _tmp)) "\nC_return(_tmp.target);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer camera-2d) _tmp) (vector2 _value))
           "_tmp->target = _value;")
         (make-locative s)
         v))))
  (define camera-2d-rotation
    (getter-with-setter
      (foreign-lambda* float ((camera-2d _tmp)) "\nC_return(_tmp.rotation);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer camera-2d) _tmp) (float _value))
           "_tmp->rotation = _value;")
         (make-locative s)
         v))))
  (define camera-2d-zoom
    (getter-with-setter
      (foreign-lambda* float ((camera-2d _tmp)) "\nC_return(_tmp.zoom);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer camera-2d) _tmp) (float _value))
           "_tmp->zoom = _value;")
         (make-locative s)
         v)))))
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
      "Mesh _tmpp = { 0 };\nMesh * _tmp = &_tmpp;\n_tmp->vertexCount = vertexCount;_tmp->triangleCount = triangleCount;_tmp->vertices = vertices;_tmp->texcoords = texcoords;_tmp->texcoords2 = texcoords2;_tmp->normals = normals;_tmp->tangents = tangents;_tmp->colors = colors;_tmp->indices = indices;_tmp->boneCount = boneCount;_tmp->boneIndices = boneIndices;_tmp->boneWeights = boneWeights;_tmp->animVertices = animVertices;_tmp->animNormals = animNormals;_tmp->vaoId = vaoId;_tmp->vboId = vboId;\nC_return(_tmpp);"))
  (define mesh-vertex-count
    (getter-with-setter
      (foreign-lambda* integer ((mesh _tmp)) "\nC_return(_tmp.vertexCount);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer mesh) _tmp) (integer _value))
           "_tmp->vertexCount = _value;")
         (make-locative s)
         v))))
  (define mesh-triangle-count
    (getter-with-setter
      (foreign-lambda* integer ((mesh _tmp)) "\nC_return(_tmp.triangleCount);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer mesh) _tmp) (integer _value))
           "_tmp->triangleCount = _value;")
         (make-locative s)
         v))))
  (define mesh-vertices
    (getter-with-setter
      (foreign-lambda*
        (c-pointer float)
        ((mesh _tmp))
        "\nC_return(_tmp.vertices);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer mesh) _tmp) (f32vector _value))
           "_tmp->vertices = _value;")
         (make-locative s)
         v))))
  (define mesh-texcoords
    (getter-with-setter
      (foreign-lambda*
        (c-pointer float)
        ((mesh _tmp))
        "\nC_return(_tmp.texcoords);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer mesh) _tmp) (f32vector _value))
           "_tmp->texcoords = _value;")
         (make-locative s)
         v))))
  (define mesh-texcoords2
    (getter-with-setter
      (foreign-lambda*
        (c-pointer float)
        ((mesh _tmp))
        "\nC_return(_tmp.texcoords2);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer mesh) _tmp) (f32vector _value))
           "_tmp->texcoords2 = _value;")
         (make-locative s)
         v))))
  (define mesh-normals
    (getter-with-setter
      (foreign-lambda*
        (c-pointer float)
        ((mesh _tmp))
        "\nC_return(_tmp.normals);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer mesh) _tmp) (f32vector _value))
           "_tmp->normals = _value;")
         (make-locative s)
         v))))
  (define mesh-tangents
    (getter-with-setter
      (foreign-lambda*
        (c-pointer float)
        ((mesh _tmp))
        "\nC_return(_tmp.tangents);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer mesh) _tmp) (f32vector _value))
           "_tmp->tangents = _value;")
         (make-locative s)
         v))))
  (define mesh-colors
    (getter-with-setter
      (foreign-lambda*
        (c-pointer unsigned-char)
        ((mesh _tmp))
        "\nC_return(_tmp.colors);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer mesh) _tmp) ((c-pointer unsigned-char) _value))
           "_tmp->colors = _value;")
         (make-locative s)
         v))))
  (define mesh-indices
    (getter-with-setter
      (foreign-lambda*
        (c-pointer unsigned-short)
        ((mesh _tmp))
        "\nC_return(_tmp.indices);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer mesh) _tmp) ((c-pointer unsigned-short) _value))
           "_tmp->indices = _value;")
         (make-locative s)
         v))))
  (define mesh-bone-count
    (getter-with-setter
      (foreign-lambda* integer ((mesh _tmp)) "\nC_return(_tmp.boneCount);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer mesh) _tmp) (integer _value))
           "_tmp->boneCount = _value;")
         (make-locative s)
         v))))
  (define mesh-bone-indices
    (getter-with-setter
      (foreign-lambda*
        (c-pointer unsigned-char)
        ((mesh _tmp))
        "\nC_return(_tmp.boneIndices);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer mesh) _tmp) ((c-pointer unsigned-char) _value))
           "_tmp->boneIndices = _value;")
         (make-locative s)
         v))))
  (define mesh-bone-weights
    (getter-with-setter
      (foreign-lambda*
        (c-pointer float)
        ((mesh _tmp))
        "\nC_return(_tmp.boneWeights);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer mesh) _tmp) (f32vector _value))
           "_tmp->boneWeights = _value;")
         (make-locative s)
         v))))
  (define mesh-anim-vertices
    (getter-with-setter
      (foreign-lambda*
        (c-pointer float)
        ((mesh _tmp))
        "\nC_return(_tmp.animVertices);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer mesh) _tmp) (f32vector _value))
           "_tmp->animVertices = _value;")
         (make-locative s)
         v))))
  (define mesh-anim-normals
    (getter-with-setter
      (foreign-lambda*
        (c-pointer float)
        ((mesh _tmp))
        "\nC_return(_tmp.animNormals);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer mesh) _tmp) (f32vector _value))
           "_tmp->animNormals = _value;")
         (make-locative s)
         v))))
  (define mesh-vao-id
    (getter-with-setter
      (foreign-lambda*
        unsigned-integer
        ((mesh _tmp))
        "\nC_return(_tmp.vaoId);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer mesh) _tmp) (unsigned-integer _value))
           "_tmp->vaoId = _value;")
         (make-locative s)
         v))))
  (define mesh-vbo-id
    (getter-with-setter
      (foreign-lambda*
        (c-pointer unsigned-integer)
        ((mesh _tmp))
        "\nC_return(_tmp.vboId);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer mesh) _tmp) (u32vector _value))
           "_tmp->vboId = _value;")
         (make-locative s)
         v)))))
(begin
  (define-foreign-type shader (struct ("Shader")))
  (define make-shader
    (foreign-lambda*
      shader
      ((unsigned-integer id) (s32vector locs))
      "Shader _tmpp = { 0 };\nShader * _tmp = &_tmpp;\n_tmp->id = id;_tmp->locs = locs;\nC_return(_tmpp);"))
  (define shader-id
    (getter-with-setter
      (foreign-lambda* unsigned-integer ((shader _tmp)) "\nC_return(_tmp.id);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer shader) _tmp) (unsigned-integer _value))
           "_tmp->id = _value;")
         (make-locative s)
         v))))
  (define shader-locs
    (getter-with-setter
      (foreign-lambda*
        (c-pointer integer)
        ((shader _tmp))
        "\nC_return(_tmp.locs);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer shader) _tmp) (s32vector _value))
           "_tmp->locs = _value;")
         (make-locative s)
         v)))))
(begin
  (define-foreign-type material-map (struct ("MaterialMap")))
  (define make-material-map
    (foreign-lambda*
      material-map
      ((texture-2d texture) (color color) (float value))
      "MaterialMap _tmpp = { 0 };\nMaterialMap * _tmp = &_tmpp;\n_tmp->texture = texture;_tmp->color = color;_tmp->value = value;\nC_return(_tmpp);"))
  (define material-map-texture
    (getter-with-setter
      (foreign-lambda*
        texture-2d
        ((material-map _tmp))
        "\nC_return(_tmp.texture);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer material-map) _tmp) (texture-2d _value))
           "_tmp->texture = _value;")
         (make-locative s)
         v))))
  (define material-map-color
    (getter-with-setter
      (foreign-lambda* color ((material-map _tmp)) "\nC_return(_tmp.color);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer material-map) _tmp) (color _value))
           "_tmp->color = _value;")
         (make-locative s)
         v))))
  (define material-map-value
    (getter-with-setter
      (foreign-lambda* float ((material-map _tmp)) "\nC_return(_tmp.value);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer material-map) _tmp) (float _value))
           "_tmp->value = _value;")
         (make-locative s)
         v)))))
(begin
  (define-foreign-type material (struct ("Material")))
  (define make-material
    (foreign-lambda*
      material
      ((shader shader)
       ((c-pointer (struct ("MaterialMap"))) maps)
       (f32vector params))
      "Material _tmpp = { 0 };\nMaterial * _tmp = &_tmpp;\n_tmp->shader = shader;_tmp->maps = maps;memcpy(_tmp->params, params, sizeof(_tmp->params));\nC_return(_tmpp);"))
  (define material-shader
    (getter-with-setter
      (foreign-lambda* shader ((material _tmp)) "\nC_return(_tmp.shader);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer material) _tmp) (shader _value))
           "_tmp->shader = _value;")
         (make-locative s)
         v))))
  (define material-maps
    (getter-with-setter
      (foreign-lambda*
        (c-pointer (struct ("MaterialMap")))
        ((material _tmp))
        "\nC_return(_tmp.maps);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer material) _tmp)
            ((c-pointer (struct ("MaterialMap"))) _value))
           "_tmp->maps = _value;")
         (make-locative s)
         v))))
  (define material-params
    (getter-with-setter
      (foreign-lambda*
        (c-pointer float)
        ((material _tmp))
        "\nC_return(_tmp.params);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer material) _tmp) (f32vector _value))
           "memcpy(_tmp->params, _value, sizeof(_tmp->params));")
         (make-locative s)
         v)))))
(begin
  (define-foreign-type transform (struct ("Transform")))
  (define make-transform
    (foreign-lambda*
      transform
      ((vector3 translation) (quaternion rotation) (vector3 scale))
      "Transform _tmpp = { 0 };\nTransform * _tmp = &_tmpp;\n_tmp->translation = translation;_tmp->rotation = rotation;_tmp->scale = scale;\nC_return(_tmpp);"))
  (define transform-translation
    (getter-with-setter
      (foreign-lambda*
        vector3
        ((transform _tmp))
        "\nC_return(_tmp.translation);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer transform) _tmp) (vector3 _value))
           "_tmp->translation = _value;")
         (make-locative s)
         v))))
  (define transform-rotation
    (getter-with-setter
      (foreign-lambda*
        quaternion
        ((transform _tmp))
        "\nC_return(_tmp.rotation);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer transform) _tmp) (quaternion _value))
           "_tmp->rotation = _value;")
         (make-locative s)
         v))))
  (define transform-scale
    (getter-with-setter
      (foreign-lambda* vector3 ((transform _tmp)) "\nC_return(_tmp.scale);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer transform) _tmp) (vector3 _value))
           "_tmp->scale = _value;")
         (make-locative s)
         v)))))
(begin
  (define-foreign-type bone-info (struct ("BoneInfo")))
  (define make-bone-info
    (foreign-lambda*
      bone-info
      ((c-string name) (integer parent))
      "BoneInfo _tmpp = { 0 };\nBoneInfo * _tmp = &_tmpp;\nmemcpy(_tmp->name, name, sizeof(_tmp->name));_tmp->parent = parent;\nC_return(_tmpp);"))
  (define bone-info-name
    (getter-with-setter
      (foreign-lambda* c-string ((bone-info _tmp)) "\nC_return(_tmp.name);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer bone-info) _tmp) (c-string _value))
           "memcpy(_tmp->name, _value, sizeof(_tmp->name));")
         (make-locative s)
         v))))
  (define bone-info-parent
    (getter-with-setter
      (foreign-lambda* integer ((bone-info _tmp)) "\nC_return(_tmp.parent);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer bone-info) _tmp) (integer _value))
           "_tmp->parent = _value;")
         (make-locative s)
         v)))))
(begin
  (define-foreign-type model-skeleton (struct ("ModelSkeleton")))
  (define make-model-skeleton
    (foreign-lambda*
      model-skeleton
      ((unsigned-integer boneCount)
       ((c-pointer (struct ("BoneInfo"))) bones)
       (model-anim-pose bindPose))
      "ModelSkeleton _tmpp = { 0 };\nModelSkeleton * _tmp = &_tmpp;\n_tmp->boneCount = boneCount;_tmp->bones = bones;_tmp->bindPose = bindPose;\nC_return(_tmpp);"))
  (define model-skeleton-bone-count
    (getter-with-setter
      (foreign-lambda*
        unsigned-integer
        ((model-skeleton _tmp))
        "\nC_return(_tmp.boneCount);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer model-skeleton) _tmp) (unsigned-integer _value))
           "_tmp->boneCount = _value;")
         (make-locative s)
         v))))
  (define model-skeleton-bones
    (getter-with-setter
      (foreign-lambda*
        (c-pointer (struct ("BoneInfo")))
        ((model-skeleton _tmp))
        "\nC_return(_tmp.bones);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer model-skeleton) _tmp)
            ((c-pointer (struct ("BoneInfo"))) _value))
           "_tmp->bones = _value;")
         (make-locative s)
         v))))
  (define model-skeleton-bind-pose
    (getter-with-setter
      (foreign-lambda*
        model-anim-pose
        ((model-skeleton _tmp))
        "\nC_return(_tmp.bindPose);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer model-skeleton) _tmp) (model-anim-pose _value))
           "_tmp->bindPose = _value;")
         (make-locative s)
         v)))))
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
      "Model _tmpp = { 0 };\nModel * _tmp = &_tmpp;\n_tmp->transform = transform;_tmp->meshCount = meshCount;_tmp->materialCount = materialCount;_tmp->meshes = meshes;_tmp->materials = materials;_tmp->meshMaterial = meshMaterial;_tmp->skeleton = skeleton;_tmp->currentPose = currentPose;_tmp->boneMatrices = boneMatrices;\nC_return(_tmpp);"))
  (define model-transform
    (getter-with-setter
      (foreign-lambda* matrix ((model _tmp)) "\nC_return(_tmp.transform);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer model) _tmp) (matrix _value))
           "_tmp->transform = _value;")
         (make-locative s)
         v))))
  (define model-mesh-count
    (getter-with-setter
      (foreign-lambda* integer ((model _tmp)) "\nC_return(_tmp.meshCount);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer model) _tmp) (integer _value))
           "_tmp->meshCount = _value;")
         (make-locative s)
         v))))
  (define model-material-count
    (getter-with-setter
      (foreign-lambda*
        integer
        ((model _tmp))
        "\nC_return(_tmp.materialCount);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer model) _tmp) (integer _value))
           "_tmp->materialCount = _value;")
         (make-locative s)
         v))))
  (define model-meshes
    (getter-with-setter
      (foreign-lambda*
        (c-pointer (struct ("Mesh")))
        ((model _tmp))
        "\nC_return(_tmp.meshes);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer model) _tmp) ((c-pointer (struct ("Mesh"))) _value))
           "_tmp->meshes = _value;")
         (make-locative s)
         v))))
  (define model-materials
    (getter-with-setter
      (foreign-lambda*
        (c-pointer (struct ("Material")))
        ((model _tmp))
        "\nC_return(_tmp.materials);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer model) _tmp)
            ((c-pointer (struct ("Material"))) _value))
           "_tmp->materials = _value;")
         (make-locative s)
         v))))
  (define model-mesh-material
    (getter-with-setter
      (foreign-lambda*
        (c-pointer integer)
        ((model _tmp))
        "\nC_return(_tmp.meshMaterial);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer model) _tmp) (s32vector _value))
           "_tmp->meshMaterial = _value;")
         (make-locative s)
         v))))
  (define model-skeleton
    (getter-with-setter
      (foreign-lambda*
        model-skeleton
        ((model _tmp))
        "\nC_return(_tmp.skeleton);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer model) _tmp) (model-skeleton _value))
           "_tmp->skeleton = _value;")
         (make-locative s)
         v))))
  (define model-current-pose
    (getter-with-setter
      (foreign-lambda*
        model-anim-pose
        ((model _tmp))
        "\nC_return(_tmp.currentPose);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer model) _tmp) (model-anim-pose _value))
           "_tmp->currentPose = _value;")
         (make-locative s)
         v))))
  (define model-bone-matrices
    (getter-with-setter
      (foreign-lambda*
        (c-pointer (struct ("Matrix")))
        ((model _tmp))
        "\nC_return(_tmp.boneMatrices);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer model) _tmp) ((c-pointer (struct ("Matrix"))) _value))
           "_tmp->boneMatrices = _value;")
         (make-locative s)
         v)))))
(begin
  (define-foreign-type model-animation (struct ("ModelAnimation")))
  (define make-model-animation
    (foreign-lambda*
      model-animation
      ((c-string name)
       (unsigned-integer boneCount)
       (integer keyframeCount)
       ((c-pointer (struct ("ModelAnimPose"))) keyframePoses))
      "ModelAnimation _tmpp = { 0 };\nModelAnimation * _tmp = &_tmpp;\nmemcpy(_tmp->name, name, sizeof(_tmp->name));_tmp->boneCount = boneCount;_tmp->keyframeCount = keyframeCount;_tmp->keyframePoses = keyframePoses;\nC_return(_tmpp);"))
  (define model-animation-name
    (getter-with-setter
      (foreign-lambda*
        c-string
        ((model-animation _tmp))
        "\nC_return(_tmp.name);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer model-animation) _tmp) (c-string _value))
           "memcpy(_tmp->name, _value, sizeof(_tmp->name));")
         (make-locative s)
         v))))
  (define model-animation-bone-count
    (getter-with-setter
      (foreign-lambda*
        unsigned-integer
        ((model-animation _tmp))
        "\nC_return(_tmp.boneCount);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer model-animation) _tmp) (unsigned-integer _value))
           "_tmp->boneCount = _value;")
         (make-locative s)
         v))))
  (define model-animation-keyframe-count
    (getter-with-setter
      (foreign-lambda*
        integer
        ((model-animation _tmp))
        "\nC_return(_tmp.keyframeCount);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer model-animation) _tmp) (integer _value))
           "_tmp->keyframeCount = _value;")
         (make-locative s)
         v))))
  (define model-animation-keyframe-poses
    (getter-with-setter
      (foreign-lambda*
        (c-pointer (struct ("ModelAnimPose")))
        ((model-animation _tmp))
        "\nC_return(_tmp.keyframePoses);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer model-animation) _tmp)
            ((c-pointer (struct ("ModelAnimPose"))) _value))
           "_tmp->keyframePoses = _value;")
         (make-locative s)
         v)))))
(begin
  (define-foreign-type ray (struct ("Ray")))
  (define make-ray
    (foreign-lambda*
      ray
      ((vector3 position) (vector3 direction))
      "Ray _tmpp = { 0 };\nRay * _tmp = &_tmpp;\n_tmp->position = position;_tmp->direction = direction;\nC_return(_tmpp);"))
  (define ray-position
    (getter-with-setter
      (foreign-lambda* vector3 ((ray _tmp)) "\nC_return(_tmp.position);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer ray) _tmp) (vector3 _value))
           "_tmp->position = _value;")
         (make-locative s)
         v))))
  (define ray-direction
    (getter-with-setter
      (foreign-lambda* vector3 ((ray _tmp)) "\nC_return(_tmp.direction);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer ray) _tmp) (vector3 _value))
           "_tmp->direction = _value;")
         (make-locative s)
         v)))))
(begin
  (define-foreign-type ray-collision (struct ("RayCollision")))
  (define make-ray-collision
    (foreign-lambda*
      ray-collision
      ((bool hit) (float distance) (vector3 point) (vector3 normal))
      "RayCollision _tmpp = { 0 };\nRayCollision * _tmp = &_tmpp;\n_tmp->hit = hit;_tmp->distance = distance;_tmp->point = point;_tmp->normal = normal;\nC_return(_tmpp);"))
  (define ray-collision-hit
    (getter-with-setter
      (foreign-lambda* bool ((ray-collision _tmp)) "\nC_return(_tmp.hit);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer ray-collision) _tmp) (bool _value))
           "_tmp->hit = _value;")
         (make-locative s)
         v))))
  (define ray-collision-distance
    (getter-with-setter
      (foreign-lambda*
        float
        ((ray-collision _tmp))
        "\nC_return(_tmp.distance);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer ray-collision) _tmp) (float _value))
           "_tmp->distance = _value;")
         (make-locative s)
         v))))
  (define ray-collision-point
    (getter-with-setter
      (foreign-lambda*
        vector3
        ((ray-collision _tmp))
        "\nC_return(_tmp.point);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer ray-collision) _tmp) (vector3 _value))
           "_tmp->point = _value;")
         (make-locative s)
         v))))
  (define ray-collision-normal
    (getter-with-setter
      (foreign-lambda*
        vector3
        ((ray-collision _tmp))
        "\nC_return(_tmp.normal);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer ray-collision) _tmp) (vector3 _value))
           "_tmp->normal = _value;")
         (make-locative s)
         v)))))
(begin
  (define-foreign-type bounding-box (struct ("BoundingBox")))
  (define make-bounding-box
    (foreign-lambda*
      bounding-box
      ((vector3 min) (vector3 max))
      "BoundingBox _tmpp = { 0 };\nBoundingBox * _tmp = &_tmpp;\n_tmp->min = min;_tmp->max = max;\nC_return(_tmpp);"))
  (define bounding-box-min
    (getter-with-setter
      (foreign-lambda* vector3 ((bounding-box _tmp)) "\nC_return(_tmp.min);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer bounding-box) _tmp) (vector3 _value))
           "_tmp->min = _value;")
         (make-locative s)
         v))))
  (define bounding-box-max
    (getter-with-setter
      (foreign-lambda* vector3 ((bounding-box _tmp)) "\nC_return(_tmp.max);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer bounding-box) _tmp) (vector3 _value))
           "_tmp->max = _value;")
         (make-locative s)
         v)))))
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
      "Wave _tmpp = { 0 };\nWave * _tmp = &_tmpp;\n_tmp->frameCount = frameCount;_tmp->sampleRate = sampleRate;_tmp->sampleSize = sampleSize;_tmp->channels = channels;_tmp->data = data;\nC_return(_tmpp);"))
  (define wave-frame-count
    (getter-with-setter
      (foreign-lambda*
        unsigned-integer
        ((wave _tmp))
        "\nC_return(_tmp.frameCount);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer wave) _tmp) (unsigned-integer _value))
           "_tmp->frameCount = _value;")
         (make-locative s)
         v))))
  (define wave-sample-rate
    (getter-with-setter
      (foreign-lambda*
        unsigned-integer
        ((wave _tmp))
        "\nC_return(_tmp.sampleRate);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer wave) _tmp) (unsigned-integer _value))
           "_tmp->sampleRate = _value;")
         (make-locative s)
         v))))
  (define wave-sample-size
    (getter-with-setter
      (foreign-lambda*
        unsigned-integer
        ((wave _tmp))
        "\nC_return(_tmp.sampleSize);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer wave) _tmp) (unsigned-integer _value))
           "_tmp->sampleSize = _value;")
         (make-locative s)
         v))))
  (define wave-channels
    (getter-with-setter
      (foreign-lambda*
        unsigned-integer
        ((wave _tmp))
        "\nC_return(_tmp.channels);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer wave) _tmp) (unsigned-integer _value))
           "_tmp->channels = _value;")
         (make-locative s)
         v))))
  (define wave-data
    (getter-with-setter
      (foreign-lambda* (c-pointer void) ((wave _tmp)) "\nC_return(_tmp.data);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer wave) _tmp) ((c-pointer void) _value))
           "_tmp->data = _value;")
         (make-locative s)
         v)))))
(begin
  (define-foreign-type sound (struct ("Sound")))
  (define make-sound
    (foreign-lambda*
      sound
      ((audio-stream stream) (unsigned-integer frameCount))
      "Sound _tmpp = { 0 };\nSound * _tmp = &_tmpp;\n_tmp->stream = stream;_tmp->frameCount = frameCount;\nC_return(_tmpp);"))
  (define sound-stream
    (getter-with-setter
      (foreign-lambda* audio-stream ((sound _tmp)) "\nC_return(_tmp.stream);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer sound) _tmp) (audio-stream _value))
           "_tmp->stream = _value;")
         (make-locative s)
         v))))
  (define sound-frame-count
    (getter-with-setter
      (foreign-lambda*
        unsigned-integer
        ((sound _tmp))
        "\nC_return(_tmp.frameCount);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer sound) _tmp) (unsigned-integer _value))
           "_tmp->frameCount = _value;")
         (make-locative s)
         v)))))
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
      "Music _tmpp = { 0 };\nMusic * _tmp = &_tmpp;\n_tmp->stream = stream;_tmp->frameCount = frameCount;_tmp->looping = looping;_tmp->ctxType = ctxType;_tmp->ctxData = ctxData;\nC_return(_tmpp);"))
  (define music-stream
    (getter-with-setter
      (foreign-lambda* audio-stream ((music _tmp)) "\nC_return(_tmp.stream);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer music) _tmp) (audio-stream _value))
           "_tmp->stream = _value;")
         (make-locative s)
         v))))
  (define music-frame-count
    (getter-with-setter
      (foreign-lambda*
        unsigned-integer
        ((music _tmp))
        "\nC_return(_tmp.frameCount);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer music) _tmp) (unsigned-integer _value))
           "_tmp->frameCount = _value;")
         (make-locative s)
         v))))
  (define music-looping
    (getter-with-setter
      (foreign-lambda* bool ((music _tmp)) "\nC_return(_tmp.looping);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer music) _tmp) (bool _value))
           "_tmp->looping = _value;")
         (make-locative s)
         v))))
  (define music-ctx-type
    (getter-with-setter
      (foreign-lambda* integer ((music _tmp)) "\nC_return(_tmp.ctxType);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer music) _tmp) (integer _value))
           "_tmp->ctxType = _value;")
         (make-locative s)
         v))))
  (define music-ctx-data
    (getter-with-setter
      (foreign-lambda*
        (c-pointer void)
        ((music _tmp))
        "\nC_return(_tmp.ctxData);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer music) _tmp) ((c-pointer void) _value))
           "_tmp->ctxData = _value;")
         (make-locative s)
         v)))))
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
      "VrDeviceInfo _tmpp = { 0 };\nVrDeviceInfo * _tmp = &_tmpp;\n_tmp->hResolution = hResolution;_tmp->vResolution = vResolution;_tmp->hScreenSize = hScreenSize;_tmp->vScreenSize = vScreenSize;_tmp->eyeToScreenDistance = eyeToScreenDistance;_tmp->lensSeparationDistance = lensSeparationDistance;_tmp->interpupillaryDistance = interpupillaryDistance;memcpy(_tmp->lensDistortionValues, lensDistortionValues, sizeof(_tmp->lensDistortionValues));memcpy(_tmp->chromaAbCorrection, chromaAbCorrection, sizeof(_tmp->chromaAbCorrection));\nC_return(_tmpp);"))
  (define vr-device-info-h-resolution
    (getter-with-setter
      (foreign-lambda*
        integer
        ((vr-device-info _tmp))
        "\nC_return(_tmp.hResolution);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer vr-device-info) _tmp) (integer _value))
           "_tmp->hResolution = _value;")
         (make-locative s)
         v))))
  (define vr-device-info-v-resolution
    (getter-with-setter
      (foreign-lambda*
        integer
        ((vr-device-info _tmp))
        "\nC_return(_tmp.vResolution);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer vr-device-info) _tmp) (integer _value))
           "_tmp->vResolution = _value;")
         (make-locative s)
         v))))
  (define vr-device-info-h-screen-size
    (getter-with-setter
      (foreign-lambda*
        float
        ((vr-device-info _tmp))
        "\nC_return(_tmp.hScreenSize);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer vr-device-info) _tmp) (float _value))
           "_tmp->hScreenSize = _value;")
         (make-locative s)
         v))))
  (define vr-device-info-v-screen-size
    (getter-with-setter
      (foreign-lambda*
        float
        ((vr-device-info _tmp))
        "\nC_return(_tmp.vScreenSize);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer vr-device-info) _tmp) (float _value))
           "_tmp->vScreenSize = _value;")
         (make-locative s)
         v))))
  (define vr-device-info-eye-to-screen-distance
    (getter-with-setter
      (foreign-lambda*
        float
        ((vr-device-info _tmp))
        "\nC_return(_tmp.eyeToScreenDistance);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer vr-device-info) _tmp) (float _value))
           "_tmp->eyeToScreenDistance = _value;")
         (make-locative s)
         v))))
  (define vr-device-info-lens-separation-distance
    (getter-with-setter
      (foreign-lambda*
        float
        ((vr-device-info _tmp))
        "\nC_return(_tmp.lensSeparationDistance);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer vr-device-info) _tmp) (float _value))
           "_tmp->lensSeparationDistance = _value;")
         (make-locative s)
         v))))
  (define vr-device-info-interpupillary-distance
    (getter-with-setter
      (foreign-lambda*
        float
        ((vr-device-info _tmp))
        "\nC_return(_tmp.interpupillaryDistance);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer vr-device-info) _tmp) (float _value))
           "_tmp->interpupillaryDistance = _value;")
         (make-locative s)
         v))))
  (define vr-device-info-lens-distortion-values
    (getter-with-setter
      (foreign-lambda*
        (c-pointer float)
        ((vr-device-info _tmp))
        "\nC_return(_tmp.lensDistortionValues);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer vr-device-info) _tmp) (f32vector _value))
           "memcpy(_tmp->lensDistortionValues, _value, sizeof(_tmp->lensDistortionValues));")
         (make-locative s)
         v))))
  (define vr-device-info-chroma-ab-correction
    (getter-with-setter
      (foreign-lambda*
        (c-pointer float)
        ((vr-device-info _tmp))
        "\nC_return(_tmp.chromaAbCorrection);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer vr-device-info) _tmp) (f32vector _value))
           "memcpy(_tmp->chromaAbCorrection, _value, sizeof(_tmp->chromaAbCorrection));")
         (make-locative s)
         v)))))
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
      "VrStereoConfig _tmpp = { 0 };\nVrStereoConfig * _tmp = &_tmpp;\nmemcpy(_tmp->projection, projection, sizeof(_tmp->projection));memcpy(_tmp->viewOffset, viewOffset, sizeof(_tmp->viewOffset));memcpy(_tmp->leftLensCenter, leftLensCenter, sizeof(_tmp->leftLensCenter));memcpy(_tmp->rightLensCenter, rightLensCenter, sizeof(_tmp->rightLensCenter));memcpy(_tmp->leftScreenCenter, leftScreenCenter, sizeof(_tmp->leftScreenCenter));memcpy(_tmp->rightScreenCenter, rightScreenCenter, sizeof(_tmp->rightScreenCenter));memcpy(_tmp->scale, scale, sizeof(_tmp->scale));memcpy(_tmp->scaleIn, scaleIn, sizeof(_tmp->scaleIn));\nC_return(_tmpp);"))
  (define vr-stereo-config-projection
    (getter-with-setter
      (foreign-lambda*
        (c-pointer (struct ("Matrix")))
        ((vr-stereo-config _tmp))
        "\nC_return(_tmp.projection);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer vr-stereo-config) _tmp)
            ((c-pointer (struct ("Matrix"))) _value))
           "memcpy(_tmp->projection, _value, sizeof(_tmp->projection));")
         (make-locative s)
         v))))
  (define vr-stereo-config-view-offset
    (getter-with-setter
      (foreign-lambda*
        (c-pointer (struct ("Matrix")))
        ((vr-stereo-config _tmp))
        "\nC_return(_tmp.viewOffset);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer vr-stereo-config) _tmp)
            ((c-pointer (struct ("Matrix"))) _value))
           "memcpy(_tmp->viewOffset, _value, sizeof(_tmp->viewOffset));")
         (make-locative s)
         v))))
  (define vr-stereo-config-left-lens-center
    (getter-with-setter
      (foreign-lambda*
        (c-pointer float)
        ((vr-stereo-config _tmp))
        "\nC_return(_tmp.leftLensCenter);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer vr-stereo-config) _tmp) (f32vector _value))
           "memcpy(_tmp->leftLensCenter, _value, sizeof(_tmp->leftLensCenter));")
         (make-locative s)
         v))))
  (define vr-stereo-config-right-lens-center
    (getter-with-setter
      (foreign-lambda*
        (c-pointer float)
        ((vr-stereo-config _tmp))
        "\nC_return(_tmp.rightLensCenter);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer vr-stereo-config) _tmp) (f32vector _value))
           "memcpy(_tmp->rightLensCenter, _value, sizeof(_tmp->rightLensCenter));")
         (make-locative s)
         v))))
  (define vr-stereo-config-left-screen-center
    (getter-with-setter
      (foreign-lambda*
        (c-pointer float)
        ((vr-stereo-config _tmp))
        "\nC_return(_tmp.leftScreenCenter);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer vr-stereo-config) _tmp) (f32vector _value))
           "memcpy(_tmp->leftScreenCenter, _value, sizeof(_tmp->leftScreenCenter));")
         (make-locative s)
         v))))
  (define vr-stereo-config-right-screen-center
    (getter-with-setter
      (foreign-lambda*
        (c-pointer float)
        ((vr-stereo-config _tmp))
        "\nC_return(_tmp.rightScreenCenter);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer vr-stereo-config) _tmp) (f32vector _value))
           "memcpy(_tmp->rightScreenCenter, _value, sizeof(_tmp->rightScreenCenter));")
         (make-locative s)
         v))))
  (define vr-stereo-config-scale
    (getter-with-setter
      (foreign-lambda*
        (c-pointer float)
        ((vr-stereo-config _tmp))
        "\nC_return(_tmp.scale);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer vr-stereo-config) _tmp) (f32vector _value))
           "memcpy(_tmp->scale, _value, sizeof(_tmp->scale));")
         (make-locative s)
         v))))
  (define vr-stereo-config-scale-in
    (getter-with-setter
      (foreign-lambda*
        (c-pointer float)
        ((vr-stereo-config _tmp))
        "\nC_return(_tmp.scaleIn);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer vr-stereo-config) _tmp) (f32vector _value))
           "memcpy(_tmp->scaleIn, _value, sizeof(_tmp->scaleIn));")
         (make-locative s)
         v)))))
(begin
  (define-foreign-type file-path-list (struct ("FilePathList")))
  (define make-file-path-list
    (foreign-lambda*
      file-path-list
      ((unsigned-integer count) ((c-pointer (c-pointer char)) paths))
      "FilePathList _tmpp = { 0 };\nFilePathList * _tmp = &_tmpp;\n_tmp->count = count;_tmp->paths = paths;\nC_return(_tmpp);"))
  (define file-path-list-count
    (getter-with-setter
      (foreign-lambda*
        unsigned-integer
        ((file-path-list _tmp))
        "\nC_return(_tmp.count);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer file-path-list) _tmp) (unsigned-integer _value))
           "_tmp->count = _value;")
         (make-locative s)
         v))))
  (define file-path-list-paths
    (getter-with-setter
      (foreign-lambda*
        (c-pointer (c-pointer char))
        ((file-path-list _tmp))
        "\nC_return(_tmp.paths);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer file-path-list) _tmp)
            ((c-pointer (c-pointer char)) _value))
           "_tmp->paths = _value;")
         (make-locative s)
         v)))))
(begin
  (define-foreign-type automation-event (struct ("AutomationEvent")))
  (define make-automation-event
    (foreign-lambda*
      automation-event
      ((unsigned-integer frame) (unsigned-integer type) (s32vector params))
      "AutomationEvent _tmpp = { 0 };\nAutomationEvent * _tmp = &_tmpp;\n_tmp->frame = frame;_tmp->type = type;memcpy(_tmp->params, params, sizeof(_tmp->params));\nC_return(_tmpp);"))
  (define automation-event-frame
    (getter-with-setter
      (foreign-lambda*
        unsigned-integer
        ((automation-event _tmp))
        "\nC_return(_tmp.frame);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer automation-event) _tmp) (unsigned-integer _value))
           "_tmp->frame = _value;")
         (make-locative s)
         v))))
  (define automation-event-type
    (getter-with-setter
      (foreign-lambda*
        unsigned-integer
        ((automation-event _tmp))
        "\nC_return(_tmp.type);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer automation-event) _tmp) (unsigned-integer _value))
           "_tmp->type = _value;")
         (make-locative s)
         v))))
  (define automation-event-params
    (getter-with-setter
      (foreign-lambda*
        (c-pointer integer)
        ((automation-event _tmp))
        "\nC_return(_tmp.params);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer automation-event) _tmp) (s32vector _value))
           "memcpy(_tmp->params, _value, sizeof(_tmp->params));")
         (make-locative s)
         v)))))
(begin
  (define-foreign-type automation-event-list (struct ("AutomationEventList")))
  (define make-automation-event-list
    (foreign-lambda*
      automation-event-list
      ((unsigned-integer capacity)
       (unsigned-integer count)
       ((c-pointer (struct ("AutomationEvent"))) events))
      "AutomationEventList _tmpp = { 0 };\nAutomationEventList * _tmp = &_tmpp;\n_tmp->capacity = capacity;_tmp->count = count;_tmp->events = events;\nC_return(_tmpp);"))
  (define automation-event-list-capacity
    (getter-with-setter
      (foreign-lambda*
        unsigned-integer
        ((automation-event-list _tmp))
        "\nC_return(_tmp.capacity);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer automation-event-list) _tmp) (unsigned-integer _value))
           "_tmp->capacity = _value;")
         (make-locative s)
         v))))
  (define automation-event-list-count
    (getter-with-setter
      (foreign-lambda*
        unsigned-integer
        ((automation-event-list _tmp))
        "\nC_return(_tmp.count);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer automation-event-list) _tmp) (unsigned-integer _value))
           "_tmp->count = _value;")
         (make-locative s)
         v))))
  (define automation-event-list-events
    (getter-with-setter
      (foreign-lambda*
        (c-pointer (struct ("AutomationEvent")))
        ((automation-event-list _tmp))
        "\nC_return(_tmp.events);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer automation-event-list) _tmp)
            ((c-pointer (struct ("AutomationEvent"))) _value))
           "_tmp->events = _value;")
         (make-locative s)
         v)))))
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
