(begin
  (define RESULT_NONE 0)
  (define RESULT_PRESSED 1)
  (define RESULT_CHANGED 2)
  (define RESULT_TAB_CLOSE 4))
(begin
  (define STATE_NORMAL 0)
  (define STATE_FOCUSED 1)
  (define STATE_PRESSED 2)
  (define STATE_DISABLED 3))
(begin
  (define TEXT_ALIGN_LEFT 0)
  (define TEXT_ALIGN_CENTER 1)
  (define TEXT_ALIGN_RIGHT 2))
(begin
  (define TEXT_ALIGN_TOP 0)
  (define TEXT_ALIGN_MIDDLE 1)
  (define TEXT_ALIGN_BOTTOM 2))
(begin
  (define TEXT_WRAP_NONE 0)
  (define TEXT_WRAP_CHAR 1)
  (define TEXT_WRAP_WORD 2))
(begin
  (define DEFAULT 0)
  (define LABEL 1)
  (define BUTTON 2)
  (define TOGGLE 3)
  (define SLIDER 4)
  (define PROGRESSBAR 5)
  (define CHECKBOX 6)
  (define COMBOBOX 7)
  (define DROPDOWNBOX 8)
  (define TEXTBOX 9)
  (define VALUEBOX 10)
  (define TABBAR 11)
  (define LISTVIEW 12)
  (define COLORPICKER 13)
  (define SCROLLBAR 14)
  (define STATUSBAR 15))
(begin
  (define BORDER_COLOR_NORMAL 0)
  (define BASE_COLOR_NORMAL 1)
  (define TEXT_COLOR_NORMAL 2)
  (define BORDER_COLOR_FOCUSED 3)
  (define BASE_COLOR_FOCUSED 4)
  (define TEXT_COLOR_FOCUSED 5)
  (define BORDER_COLOR_PRESSED 6)
  (define BASE_COLOR_PRESSED 7)
  (define TEXT_COLOR_PRESSED 8)
  (define BORDER_COLOR_DISABLED 9)
  (define BASE_COLOR_DISABLED 10)
  (define TEXT_COLOR_DISABLED 11)
  (define BORDER_WIDTH 12)
  (define TEXT_PADDING 13)
  (define TEXT_ALIGNMENT 14)
  (define BASEPROP16 15))
(begin
  (define TEXT_SIZE 16)
  (define TEXT_SPACING 17)
  (define LINE_COLOR 18)
  (define BACKGROUND_COLOR 19)
  (define TEXT_LINE_SPACING 20)
  (define TEXT_ALIGNMENT_VERTICAL 21)
  (define TEXT_WRAP_MODE 22)
  (define EXTPROP08 23))
(begin (define GROUP_PADDING 16) (define GROUP_WIDTH_FULL 17))
(begin (define SLIDER_WIDTH 16) (define SLIDER_PADDING 17))
(begin (define PROGRESS_PADDING 16) (define PROGRESS_SIDE 17))
(begin
  (define ARROWS_SIZE 16)
  (define ARROWS_VISIBLE 17)
  (define SCROLL_SLIDER_PADDING 18)
  (define SCROLL_SLIDER_SIZE 19)
  (define SCROLL_PADDING 20)
  (define SCROLL_SPEED 21))
(begin (define CHECK_PADDING 16))
(begin (define COMBO_BUTTON_WIDTH 16) (define COMBO_BUTTON_SPACING 17))
(begin
  (define ARROW_PADDING 16)
  (define DROPDOWN_ITEMS_SPACING 17)
  (define DROPDOWN_ARROW_HIDDEN 18)
  (define DROPDOWN_ROLL_UP 19))
(begin (define TEXT_READONLY 16))
(begin (define SPINNER_BUTTON_WIDTH 16) (define SPINNER_BUTTON_SPACING 17))
(begin
  (define TAB_ITEMS_WIDTH 16)
  (define TAB_CLOSE_BUTTON 17)
  (define TAB_LINE_SIDE 18))
(begin
  (define LIST_ITEMS_HEIGHT 16)
  (define LIST_ITEMS_SPACING 17)
  (define SCROLLBAR_WIDTH 18)
  (define SCROLLBAR_SIDE 19)
  (define LIST_ITEMS_BORDER_NORMAL 20)
  (define LIST_ITEMS_BORDER_WIDTH 21))
(begin
  (define COLOR_SELECTOR_SIZE 16)
  (define HUEBAR_WIDTH 17)
  (define HUEBAR_PADDING 18)
  (define HUEBAR_SELECTOR_HEIGHT 19)
  (define HUEBAR_SELECTOR_OVERFLOW 20))
(begin
  (define ICON_NONE 0)
  (define ICON_FOLDER_FILE_OPEN 1)
  (define ICON_FILE_SAVE_CLASSIC 2)
  (define ICON_FOLDER_OPEN 3)
  (define ICON_FOLDER_SAVE 4)
  (define ICON_FILE_OPEN 5)
  (define ICON_FILE_SAVE 6)
  (define ICON_FILE_EXPORT 7)
  (define ICON_FILE_ADD 8)
  (define ICON_FILE_DELETE 9)
  (define ICON_FILETYPE_TEXT 10)
  (define ICON_FILETYPE_AUDIO 11)
  (define ICON_FILETYPE_IMAGE 12)
  (define ICON_FILETYPE_PLAY 13)
  (define ICON_FILETYPE_VIDEO 14)
  (define ICON_FILETYPE_INFO 15)
  (define ICON_FILE_COPY 16)
  (define ICON_FILE_CUT 17)
  (define ICON_FILE_PASTE 18)
  (define ICON_CURSOR_HAND 19)
  (define ICON_CURSOR_POINTER 20)
  (define ICON_CURSOR_CLASSIC 21)
  (define ICON_PENCIL 22)
  (define ICON_PENCIL_BIG 23)
  (define ICON_BRUSH_CLASSIC 24)
  (define ICON_BRUSH_PAINTER 25)
  (define ICON_WATER_DROP 26)
  (define ICON_COLOR_PICKER 27)
  (define ICON_RUBBER 28)
  (define ICON_COLOR_BUCKET 29)
  (define ICON_TEXT_T 30)
  (define ICON_TEXT_A 31)
  (define ICON_SCALE 32)
  (define ICON_RESIZE 33)
  (define ICON_FILTER_POINT 34)
  (define ICON_FILTER_BILINEAR 35)
  (define ICON_CROP 36)
  (define ICON_CROP_ALPHA 37)
  (define ICON_SQUARE_TOGGLE 38)
  (define ICON_SYMMETRY 39)
  (define ICON_SYMMETRY_HORIZONTAL 40)
  (define ICON_SYMMETRY_VERTICAL 41)
  (define ICON_LENS 42)
  (define ICON_LENS_BIG 43)
  (define ICON_EYE_ON 44)
  (define ICON_EYE_OFF 45)
  (define ICON_FILTER_TOP 46)
  (define ICON_FILTER 47)
  (define ICON_TARGET_POINT 48)
  (define ICON_TARGET_SMALL 49)
  (define ICON_TARGET_BIG 50)
  (define ICON_TARGET_MOVE 51)
  (define ICON_CURSOR_MOVE 52)
  (define ICON_CURSOR_SCALE 53)
  (define ICON_CURSOR_SCALE_RIGHT 54)
  (define ICON_CURSOR_SCALE_LEFT 55)
  (define ICON_UNDO 56)
  (define ICON_REDO 57)
  (define ICON_REREDO 58)
  (define ICON_MUTATE 59)
  (define ICON_ROTATE 60)
  (define ICON_REPEAT 61)
  (define ICON_SHUFFLE 62)
  (define ICON_EMPTYBOX 63)
  (define ICON_TARGET 64)
  (define ICON_TARGET_SMALL_FILL 65)
  (define ICON_TARGET_BIG_FILL 66)
  (define ICON_TARGET_MOVE_FILL 67)
  (define ICON_CURSOR_MOVE_FILL 68)
  (define ICON_CURSOR_SCALE_FILL 69)
  (define ICON_CURSOR_SCALE_RIGHT_FILL 70)
  (define ICON_CURSOR_SCALE_LEFT_FILL 71)
  (define ICON_UNDO_FILL 72)
  (define ICON_REDO_FILL 73)
  (define ICON_REREDO_FILL 74)
  (define ICON_MUTATE_FILL 75)
  (define ICON_ROTATE_FILL 76)
  (define ICON_REPEAT_FILL 77)
  (define ICON_SHUFFLE_FILL 78)
  (define ICON_EMPTYBOX_SMALL 79)
  (define ICON_BOX 80)
  (define ICON_BOX_TOP 81)
  (define ICON_BOX_TOP_RIGHT 82)
  (define ICON_BOX_RIGHT 83)
  (define ICON_BOX_BOTTOM_RIGHT 84)
  (define ICON_BOX_BOTTOM 85)
  (define ICON_BOX_BOTTOM_LEFT 86)
  (define ICON_BOX_LEFT 87)
  (define ICON_BOX_TOP_LEFT 88)
  (define ICON_BOX_CENTER 89)
  (define ICON_BOX_CIRCLE_MASK 90)
  (define ICON_POT 91)
  (define ICON_ALPHA_MULTIPLY 92)
  (define ICON_ALPHA_CLEAR 93)
  (define ICON_DITHERING 94)
  (define ICON_MIPMAPS 95)
  (define ICON_BOX_GRID 96)
  (define ICON_GRID 97)
  (define ICON_BOX_CORNERS_SMALL 98)
  (define ICON_BOX_CORNERS_BIG 99)
  (define ICON_FOUR_BOXES 100)
  (define ICON_GRID_FILL 101)
  (define ICON_BOX_MULTISIZE 102)
  (define ICON_ZOOM_SMALL 103)
  (define ICON_ZOOM_MEDIUM 104)
  (define ICON_ZOOM_BIG 105)
  (define ICON_ZOOM_ALL 106)
  (define ICON_ZOOM_CENTER 107)
  (define ICON_BOX_DOTS_SMALL 108)
  (define ICON_BOX_DOTS_BIG 109)
  (define ICON_BOX_CONCENTRIC 110)
  (define ICON_BOX_GRID_BIG 111)
  (define ICON_OK_TICK 112)
  (define ICON_CROSS 113)
  (define ICON_ARROW_LEFT 114)
  (define ICON_ARROW_RIGHT 115)
  (define ICON_ARROW_DOWN 116)
  (define ICON_ARROW_UP 117)
  (define ICON_ARROW_LEFT_FILL 118)
  (define ICON_ARROW_RIGHT_FILL 119)
  (define ICON_ARROW_DOWN_FILL 120)
  (define ICON_ARROW_UP_FILL 121)
  (define ICON_AUDIO 122)
  (define ICON_FX 123)
  (define ICON_WAVE 124)
  (define ICON_WAVE_SINUS 125)
  (define ICON_WAVE_SQUARE 126)
  (define ICON_WAVE_TRIANGULAR 127)
  (define ICON_CROSS_SMALL 128)
  (define ICON_PLAYER_PREVIOUS 129)
  (define ICON_PLAYER_PLAY_BACK 130)
  (define ICON_PLAYER_PLAY 131)
  (define ICON_PLAYER_PAUSE 132)
  (define ICON_PLAYER_STOP 133)
  (define ICON_PLAYER_NEXT 134)
  (define ICON_PLAYER_RECORD 135)
  (define ICON_MAGNET 136)
  (define ICON_LOCK_CLOSE 137)
  (define ICON_LOCK_OPEN 138)
  (define ICON_CLOCK 139)
  (define ICON_TOOLS 140)
  (define ICON_GEAR 141)
  (define ICON_GEAR_BIG 142)
  (define ICON_BIN 143)
  (define ICON_HAND_POINTER 144)
  (define ICON_LASER 145)
  (define ICON_COIN 146)
  (define ICON_EXPLOSION 147)
  (define ICON_1UP 148)
  (define ICON_PLAYER 149)
  (define ICON_PLAYER_JUMP 150)
  (define ICON_KEY 151)
  (define ICON_DEMON 152)
  (define ICON_TEXT_POPUP 153)
  (define ICON_GEAR_EX 154)
  (define ICON_CRACK 155)
  (define ICON_CRACK_POINTS 156)
  (define ICON_STAR 157)
  (define ICON_DOOR 158)
  (define ICON_EXIT 159)
  (define ICON_MODE_2D 160)
  (define ICON_MODE_3D 161)
  (define ICON_CUBE 162)
  (define ICON_CUBE_FACE_TOP 163)
  (define ICON_CUBE_FACE_LEFT 164)
  (define ICON_CUBE_FACE_FRONT 165)
  (define ICON_CUBE_FACE_BOTTOM 166)
  (define ICON_CUBE_FACE_RIGHT 167)
  (define ICON_CUBE_FACE_BACK 168)
  (define ICON_CAMERA 169)
  (define ICON_SPECIAL 170)
  (define ICON_LINK_NET 171)
  (define ICON_LINK_BOXES 172)
  (define ICON_LINK_MULTI 173)
  (define ICON_LINK 174)
  (define ICON_LINK_BROKE 175)
  (define ICON_TEXT_NOTES 176)
  (define ICON_NOTEBOOK 177)
  (define ICON_SUITCASE 178)
  (define ICON_SUITCASE_ZIP 179)
  (define ICON_MAILBOX 180)
  (define ICON_MONITOR 181)
  (define ICON_PRINTER 182)
  (define ICON_PHOTO_CAMERA 183)
  (define ICON_PHOTO_CAMERA_FLASH 184)
  (define ICON_HOUSE 185)
  (define ICON_HEART 186)
  (define ICON_CORNER 187)
  (define ICON_VERTICAL_BARS 188)
  (define ICON_VERTICAL_BARS_FILL 189)
  (define ICON_LIFE_BARS 190)
  (define ICON_INFO 191)
  (define ICON_CROSSLINE 192)
  (define ICON_HELP 193)
  (define ICON_FILETYPE_ALPHA 194)
  (define ICON_FILETYPE_HOME 195)
  (define ICON_LAYERS_VISIBLE 196)
  (define ICON_LAYERS 197)
  (define ICON_WINDOW 198)
  (define ICON_HIDPI 199)
  (define ICON_FILETYPE_BINARY 200)
  (define ICON_HEX 201)
  (define ICON_SHIELD 202)
  (define ICON_FILE_NEW 203)
  (define ICON_FOLDER_ADD 204)
  (define ICON_ALARM 205)
  (define ICON_CPU 206)
  (define ICON_ROM 207)
  (define ICON_STEP_OVER 208)
  (define ICON_STEP_INTO 209)
  (define ICON_STEP_OUT 210)
  (define ICON_RESTART 211)
  (define ICON_BREAKPOINT_ON 212)
  (define ICON_BREAKPOINT_OFF 213)
  (define ICON_BURGER_MENU 214)
  (define ICON_CASE_SENSITIVE 215)
  (define ICON_REG_EXP 216)
  (define ICON_FOLDER 217)
  (define ICON_FILE 218)
  (define ICON_SAND_TIMER 219)
  (define ICON_WARNING 220)
  (define ICON_HELP_BOX 221)
  (define ICON_INFO_BOX 222)
  (define ICON_PRIORITY 223)
  (define ICON_LAYERS_ISO 224)
  (define ICON_LAYERS2 225)
  (define ICON_MLAYERS 226)
  (define ICON_MAPS 227)
  (define ICON_HOT 228)
  (define ICON_LABEL 229)
  (define ICON_NAME_ID 230)
  (define ICON_SLICING 231)
  (define ICON_MANUAL_CONTROL 232)
  (define ICON_COLLISION 233)
  (define ICON_CIRCLE_ADD 234)
  (define ICON_CIRCLE_ADD_FILL 235)
  (define ICON_CIRCLE_WARNING 236)
  (define ICON_CIRCLE_WARNING_FILL 237)
  (define ICON_BOX_MORE 238)
  (define ICON_BOX_MORE_FILL 239)
  (define ICON_BOX_MINUS 240)
  (define ICON_BOX_MINUS_FILL 241)
  (define ICON_UNION 242)
  (define ICON_INTERSECTION 243)
  (define ICON_DIFFERENCE 244)
  (define ICON_SPHERE 245)
  (define ICON_CYLINDER 246)
  (define ICON_CONE 247)
  (define ICON_ELLIPSOID 248)
  (define ICON_CAPSULE 249)
  (define ICON_FILETYPE_FONT 250)
  (define ICON_FILETYPE_3D 251)
  (define ICON_FILETYPE_CODE_XML 252)
  (define ICON_FILETYPE_CODE_C 253)
  (define ICON_FILETYPE_CODE_PYTHON 254)
  (define ICON_FILETYPE_CODE_JS 255)
  (define ICON_FILETYPE_ICON 256))
(define-foreign-type texture-2d texture)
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
  (define-foreign-type gui-style-prop (struct ("GuiStyleProp")))
  (define make-gui-style-prop
    (foreign-lambda*
      gui-style-prop
      ((unsigned-short controlId)
       (unsigned-short propertyId)
       (integer propertyValue))
      "GuiStyleProp _tmpp = { 0 };\nGuiStyleProp * _tmp = &_tmpp;\n_tmp->controlId = controlId;_tmp->propertyId = propertyId;_tmp->propertyValue = propertyValue;\nC_return(_tmpp);"))
  (define gui-style-prop-control-id
    (getter-with-setter
      (foreign-lambda*
        unsigned-short
        ((gui-style-prop _tmp))
        "\nC_return(_tmp.controlId);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer gui-style-prop) _tmp) (unsigned-short _value))
           "_tmp->controlId = _value;")
         (make-locative s)
         v))))
  (define gui-style-prop-property-id
    (getter-with-setter
      (foreign-lambda*
        unsigned-short
        ((gui-style-prop _tmp))
        "\nC_return(_tmp.propertyId);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer gui-style-prop) _tmp) (unsigned-short _value))
           "_tmp->propertyId = _value;")
         (make-locative s)
         v))))
  (define gui-style-prop-property-value
    (getter-with-setter
      (foreign-lambda*
        integer
        ((gui-style-prop _tmp))
        "\nC_return(_tmp.propertyValue);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer gui-style-prop) _tmp) (integer _value))
           "_tmp->propertyValue = _value;")
         (make-locative s)
         v)))))
(define gui-enable (foreign-lambda void "GuiEnable"))
(define gui-disable (foreign-lambda void "GuiDisable"))
(define gui-lock (foreign-lambda void "GuiLock"))
(define gui-unlock (foreign-lambda void "GuiUnlock"))
(define gui-is-locked (foreign-lambda bool "GuiIsLocked"))
(define gui-set-alpha (foreign-lambda void "GuiSetAlpha" float))
(define gui-set-state (foreign-lambda void "GuiSetState" integer))
(define gui-get-state (foreign-lambda integer "GuiGetState"))
(define gui-set-font (foreign-lambda void "GuiSetFont" font))
(define gui-get-font (foreign-lambda font "GuiGetFont"))
(define gui-set-style
  (foreign-lambda void "GuiSetStyle" integer integer integer))
(define gui-get-style (foreign-lambda integer "GuiGetStyle" integer integer))
(define gui-load-style (foreign-lambda void "GuiLoadStyle" c-string))
(define gui-load-style-from-memory
  (foreign-lambda
    void
    "GuiLoadStyleFromMemory"
    (c-pointer unsigned-char)
    integer))
(define gui-load-style-default (foreign-lambda void "GuiLoadStyleDefault"))
(define gui-enable-tooltip (foreign-lambda void "GuiEnableTooltip"))
(define gui-disable-tooltip (foreign-lambda void "GuiDisableTooltip"))
(define gui-set-tooltip (foreign-lambda void "GuiSetTooltip" c-string))
(define gui-icon-text (foreign-lambda c-string "GuiIconText" integer c-string))
(define gui-set-icon-scale (foreign-lambda void "GuiSetIconScale" integer))
(define gui-get-icons
  (foreign-lambda (c-pointer unsigned-integer) "GuiGetIcons"))
(define gui-load-icons
  (foreign-lambda (c-pointer (c-pointer char)) "GuiLoadIcons" c-string bool))
(define gui-load-icons-from-memory
  (foreign-lambda
    (c-pointer (c-pointer char))
    "GuiLoadIconsFromMemory"
    (c-pointer unsigned-char)
    integer
    bool))
(define gui-draw-icon
  (foreign-lambda void "GuiDrawIcon" integer integer integer integer color))
(define gui-get-text-width (foreign-lambda integer "GuiGetTextWidth" c-string))
(define gui-window-box
  (foreign-lambda integer "GuiWindowBox" rectangle c-string))
(define gui-group-box
  (foreign-lambda integer "GuiGroupBox" rectangle c-string))
(define gui-line (foreign-lambda integer "GuiLine" rectangle c-string))
(define gui-panel (foreign-lambda integer "GuiPanel" rectangle c-string))
(define gui-scroll-panel
  (foreign-lambda
    integer
    "GuiScrollPanel"
    rectangle
    c-string
    rectangle
    (c-pointer (struct ("Vector2")))
    (c-pointer (struct ("Rectangle")))))
(define gui-label (foreign-lambda integer "GuiLabel" rectangle c-string))
(define gui-button (foreign-lambda integer "GuiButton" rectangle c-string))
(define gui-label-button
  (foreign-lambda integer "GuiLabelButton" rectangle c-string))
(define gui-toggle
  (foreign-lambda integer "GuiToggle" rectangle c-string (c-pointer bool)))
(define gui-toggle-group
  (foreign-lambda integer "GuiToggleGroup" rectangle c-string s32vector))
(define gui-toggle-slider
  (foreign-lambda integer "GuiToggleSlider" rectangle c-string s32vector))
(define gui-check-box
  (foreign-lambda integer "GuiCheckBox" rectangle c-string (c-pointer bool)))
(define gui-combo-box
  (foreign-lambda integer "GuiComboBox" rectangle c-string s32vector))
(define gui-dropdown-box
  (foreign-lambda integer "GuiDropdownBox" rectangle c-string s32vector bool))
(define gui-spinner
  (foreign-lambda
    integer
    "GuiSpinner"
    rectangle
    c-string
    s32vector
    integer
    integer
    bool))
(define gui-value-box
  (foreign-lambda
    integer
    "GuiValueBox"
    rectangle
    c-string
    s32vector
    integer
    integer
    bool))
(define gui-value-box-float
  (foreign-lambda
    integer
    "GuiValueBoxFloat"
    rectangle
    c-string
    c-string
    f32vector
    bool))
(define gui-text-box
  (foreign-lambda integer "GuiTextBox" rectangle c-string integer bool))
(define gui-slider
  (foreign-lambda
    integer
    "GuiSlider"
    rectangle
    c-string
    c-string
    f32vector
    float
    float))
(define gui-slider-bar
  (foreign-lambda
    integer
    "GuiSliderBar"
    rectangle
    c-string
    c-string
    f32vector
    float
    float))
(define gui-progress-bar
  (foreign-lambda
    integer
    "GuiProgressBar"
    rectangle
    c-string
    c-string
    f32vector
    float
    float))
(define gui-status-bar
  (foreign-lambda integer "GuiStatusBar" rectangle c-string))
(define gui-dummy-rec
  (foreign-lambda integer "GuiDummyRec" rectangle c-string))
(define gui-grid
  (foreign-lambda
    integer
    "GuiGrid"
    rectangle
    c-string
    float
    integer
    (c-pointer (struct ("Vector2")))))
(define gui-list-view
  (foreign-lambda
    integer
    "GuiListView"
    rectangle
    c-string
    s32vector
    s32vector))
(define gui-list-view-ex
  (foreign-lambda
    integer
    "GuiListViewEx"
    rectangle
    (c-pointer (c-pointer char))
    integer
    s32vector
    s32vector
    s32vector))
(define gui-tab-bar
  (foreign-lambda integer "GuiTabBar" rectangle c-string s32vector s32vector))
(define gui-tab-bar-ex
  (foreign-lambda
    integer
    "GuiTabBarEx"
    rectangle
    (c-pointer (c-pointer char))
    integer
    s32vector
    s32vector
    s32vector))
(define gui-message-box
  (foreign-lambda
    integer
    "GuiMessageBox"
    rectangle
    c-string
    c-string
    c-string
    s32vector))
(define gui-text-input-box
  (foreign-lambda
    integer
    "GuiTextInputBox"
    rectangle
    c-string
    c-string
    c-string
    integer
    c-string
    s32vector
    (c-pointer bool)))
(define gui-color-picker
  (foreign-lambda
    integer
    "GuiColorPicker"
    rectangle
    c-string
    (c-pointer (struct ("Color")))))
(define gui-color-panel
  (foreign-lambda
    integer
    "GuiColorPanel"
    rectangle
    c-string
    (c-pointer (struct ("Color")))))
(define gui-color-bar-alpha
  (foreign-lambda integer "GuiColorBarAlpha" rectangle c-string f32vector))
(define gui-color-bar-hue
  (foreign-lambda integer "GuiColorBarHue" rectangle c-string f32vector))
(define gui-color-picker-hsv
  (foreign-lambda
    integer
    "GuiColorPickerHSV"
    rectangle
    c-string
    (c-pointer (struct ("Vector3")))))
(define gui-color-panel-hsv
  (foreign-lambda
    integer
    "GuiColorPanelHSV"
    rectangle
    c-string
    (c-pointer (struct ("Vector3")))))
