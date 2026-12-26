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
  (define-foreign-type texture (struct ("Texture")))
  (define make-texture
    (foreign-lambda*
      texture
      ((unsigned-integer id)
       (integer width)
       (integer height)
       (integer mipmaps)
       (integer format))
      "Texture _tmp = { 0 };_tmp.id = id;_tmp.width = width;_tmp.height = height;_tmp.mipmaps = mipmaps;_tmp.format = format;\nC_return(_tmp);"))
  (define texture-id
    (getter-with-setter
      (foreign-lambda*
        unsigned-integer
        ((texture _tmp))
        "\nC_return(_tmp.id);")
      (foreign-lambda*
        void
        ((texture _tmp) (unsigned-integer _value))
        "_tmp.id = _value;")))
  (define texture-width
    (getter-with-setter
      (foreign-lambda* integer ((texture _tmp)) "\nC_return(_tmp.width);")
      (foreign-lambda*
        void
        ((texture _tmp) (integer _value))
        "_tmp.width = _value;")))
  (define texture-height
    (getter-with-setter
      (foreign-lambda* integer ((texture _tmp)) "\nC_return(_tmp.height);")
      (foreign-lambda*
        void
        ((texture _tmp) (integer _value))
        "_tmp.height = _value;")))
  (define texture-mipmaps
    (getter-with-setter
      (foreign-lambda* integer ((texture _tmp)) "\nC_return(_tmp.mipmaps);")
      (foreign-lambda*
        void
        ((texture _tmp) (integer _value))
        "_tmp.mipmaps = _value;")))
  (define texture-format
    (getter-with-setter
      (foreign-lambda* integer ((texture _tmp)) "\nC_return(_tmp.format);")
      (foreign-lambda*
        void
        ((texture _tmp) (integer _value))
        "_tmp.format = _value;"))))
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
      "Image _tmp = { 0 };_tmp.data = data;_tmp.width = width;_tmp.height = height;_tmp.mipmaps = mipmaps;_tmp.format = format;\nC_return(_tmp);"))
  (define image-data
    (getter-with-setter
      (foreign-lambda*
        (c-pointer void)
        ((image _tmp))
        "\nC_return(_tmp.data);")
      (foreign-lambda*
        void
        ((image _tmp) ((c-pointer void) _value))
        "_tmp.data = _value;")))
  (define image-width
    (getter-with-setter
      (foreign-lambda* integer ((image _tmp)) "\nC_return(_tmp.width);")
      (foreign-lambda*
        void
        ((image _tmp) (integer _value))
        "_tmp.width = _value;")))
  (define image-height
    (getter-with-setter
      (foreign-lambda* integer ((image _tmp)) "\nC_return(_tmp.height);")
      (foreign-lambda*
        void
        ((image _tmp) (integer _value))
        "_tmp.height = _value;")))
  (define image-mipmaps
    (getter-with-setter
      (foreign-lambda* integer ((image _tmp)) "\nC_return(_tmp.mipmaps);")
      (foreign-lambda*
        void
        ((image _tmp) (integer _value))
        "_tmp.mipmaps = _value;")))
  (define image-format
    (getter-with-setter
      (foreign-lambda* integer ((image _tmp)) "\nC_return(_tmp.format);")
      (foreign-lambda*
        void
        ((image _tmp) (integer _value))
        "_tmp.format = _value;"))))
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
      "GlyphInfo _tmp = { 0 };_tmp.value = value;_tmp.offsetX = offsetX;_tmp.offsetY = offsetY;_tmp.advanceX = advanceX;_tmp.image = image;\nC_return(_tmp);"))
  (define glyph-info-value
    (getter-with-setter
      (foreign-lambda* integer ((glyph-info _tmp)) "\nC_return(_tmp.value);")
      (foreign-lambda*
        void
        ((glyph-info _tmp) (integer _value))
        "_tmp.value = _value;")))
  (define glyph-info-x
    (getter-with-setter
      (foreign-lambda* integer ((glyph-info _tmp)) "\nC_return(_tmp.offsetX);")
      (foreign-lambda*
        void
        ((glyph-info _tmp) (integer _value))
        "_tmp.offsetX = _value;")))
  (define glyph-info-y
    (getter-with-setter
      (foreign-lambda* integer ((glyph-info _tmp)) "\nC_return(_tmp.offsetY);")
      (foreign-lambda*
        void
        ((glyph-info _tmp) (integer _value))
        "_tmp.offsetY = _value;")))
  (define glyph-info-x
    (getter-with-setter
      (foreign-lambda*
        integer
        ((glyph-info _tmp))
        "\nC_return(_tmp.advanceX);")
      (foreign-lambda*
        void
        ((glyph-info _tmp) (integer _value))
        "_tmp.advanceX = _value;")))
  (define glyph-info-image
    (getter-with-setter
      (foreign-lambda* image ((glyph-info _tmp)) "\nC_return(_tmp.image);")
      (foreign-lambda*
        void
        ((glyph-info _tmp) (image _value))
        "_tmp.image = _value;"))))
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
      "Font _tmp = { 0 };_tmp.baseSize = baseSize;_tmp.glyphCount = glyphCount;_tmp.glyphPadding = glyphPadding;_tmp.texture = texture;_tmp.recs = recs;_tmp.glyphs = glyphs;\nC_return(_tmp);"))
  (define font-base-size
    (getter-with-setter
      (foreign-lambda* integer ((font _tmp)) "\nC_return(_tmp.baseSize);")
      (foreign-lambda*
        void
        ((font _tmp) (integer _value))
        "_tmp.baseSize = _value;")))
  (define font-glyph-count
    (getter-with-setter
      (foreign-lambda* integer ((font _tmp)) "\nC_return(_tmp.glyphCount);")
      (foreign-lambda*
        void
        ((font _tmp) (integer _value))
        "_tmp.glyphCount = _value;")))
  (define font-glyph-padding
    (getter-with-setter
      (foreign-lambda* integer ((font _tmp)) "\nC_return(_tmp.glyphPadding);")
      (foreign-lambda*
        void
        ((font _tmp) (integer _value))
        "_tmp.glyphPadding = _value;")))
  (define font-texture
    (getter-with-setter
      (foreign-lambda* texture-2d ((font _tmp)) "\nC_return(_tmp.texture);")
      (foreign-lambda*
        void
        ((font _tmp) (texture-2d _value))
        "_tmp.texture = _value;")))
  (define font-recs
    (getter-with-setter
      (foreign-lambda*
        (c-pointer (struct ("Rectangle")))
        ((font _tmp))
        "\nC_return(_tmp.recs);")
      (foreign-lambda*
        void
        ((font _tmp) ((c-pointer (struct ("Rectangle"))) _value))
        "_tmp.recs = _value;")))
  (define font-glyphs
    (getter-with-setter
      (foreign-lambda*
        (c-pointer (struct ("GlyphInfo")))
        ((font _tmp))
        "\nC_return(_tmp.glyphs);")
      (foreign-lambda*
        void
        ((font _tmp) ((c-pointer (struct ("GlyphInfo"))) _value))
        "_tmp.glyphs = _value;"))))
(begin
  (define-foreign-type gui-style-prop (struct ("GuiStyleProp")))
  (define make-gui-style-prop
    (foreign-lambda*
      gui-style-prop
      ((unsigned-short controlId)
       (unsigned-short propertyId)
       (integer propertyValue))
      "GuiStyleProp _tmp = { 0 };_tmp.controlId = controlId;_tmp.propertyId = propertyId;_tmp.propertyValue = propertyValue;\nC_return(_tmp);"))
  (define gui-style-prop-control-id
    (getter-with-setter
      (foreign-lambda*
        unsigned-short
        ((gui-style-prop _tmp))
        "\nC_return(_tmp.controlId);")
      (foreign-lambda*
        void
        ((gui-style-prop _tmp) (unsigned-short _value))
        "_tmp.controlId = _value;")))
  (define gui-style-prop-property-id
    (getter-with-setter
      (foreign-lambda*
        unsigned-short
        ((gui-style-prop _tmp))
        "\nC_return(_tmp.propertyId);")
      (foreign-lambda*
        void
        ((gui-style-prop _tmp) (unsigned-short _value))
        "_tmp.propertyId = _value;")))
  (define gui-style-prop-property-value
    (getter-with-setter
      (foreign-lambda*
        integer
        ((gui-style-prop _tmp))
        "\nC_return(_tmp.propertyValue);")
      (foreign-lambda*
        void
        ((gui-style-prop _tmp) (integer _value))
        "_tmp.propertyValue = _value;"))))
(begin
  (define-foreign-type gui-text-style (struct ("GuiTextStyle")))
  (define make-gui-text-style
    (foreign-lambda*
      gui-text-style
      ((unsigned-integer size)
       (integer charSpacing)
       (integer lineSpacing)
       (integer alignmentH)
       (integer alignmentV)
       (integer padding))
      "GuiTextStyle _tmp = { 0 };_tmp.size = size;_tmp.charSpacing = charSpacing;_tmp.lineSpacing = lineSpacing;_tmp.alignmentH = alignmentH;_tmp.alignmentV = alignmentV;_tmp.padding = padding;\nC_return(_tmp);"))
  (define gui-text-style-size
    (getter-with-setter
      (foreign-lambda*
        unsigned-integer
        ((gui-text-style _tmp))
        "\nC_return(_tmp.size);")
      (foreign-lambda*
        void
        ((gui-text-style _tmp) (unsigned-integer _value))
        "_tmp.size = _value;")))
  (define gui-text-style-char-spacing
    (getter-with-setter
      (foreign-lambda*
        integer
        ((gui-text-style _tmp))
        "\nC_return(_tmp.charSpacing);")
      (foreign-lambda*
        void
        ((gui-text-style _tmp) (integer _value))
        "_tmp.charSpacing = _value;")))
  (define gui-text-style-line-spacing
    (getter-with-setter
      (foreign-lambda*
        integer
        ((gui-text-style _tmp))
        "\nC_return(_tmp.lineSpacing);")
      (foreign-lambda*
        void
        ((gui-text-style _tmp) (integer _value))
        "_tmp.lineSpacing = _value;")))
  (define gui-text-style-h
    (getter-with-setter
      (foreign-lambda*
        integer
        ((gui-text-style _tmp))
        "\nC_return(_tmp.alignmentH);")
      (foreign-lambda*
        void
        ((gui-text-style _tmp) (integer _value))
        "_tmp.alignmentH = _value;")))
  (define gui-text-style-v
    (getter-with-setter
      (foreign-lambda*
        integer
        ((gui-text-style _tmp))
        "\nC_return(_tmp.alignmentV);")
      (foreign-lambda*
        void
        ((gui-text-style _tmp) (integer _value))
        "_tmp.alignmentV = _value;")))
  (define gui-text-style-padding
    (getter-with-setter
      (foreign-lambda*
        integer
        ((gui-text-style _tmp))
        "\nC_return(_tmp.padding);")
      (foreign-lambda*
        void
        ((gui-text-style _tmp) (integer _value))
        "_tmp.padding = _value;"))))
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
