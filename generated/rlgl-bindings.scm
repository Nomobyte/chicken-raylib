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
  (define-foreign-type vertex-buffer (struct ("rlVertexBuffer")))
  (define make-vertex-buffer
    (foreign-lambda*
      vertex-buffer
      ((integer elementCount)
       (f32vector vertices)
       (f32vector texcoords)
       (f32vector normals)
       ((c-pointer unsigned-char) colors)
       (u32vector indices)
       (unsigned-integer vaoId)
       (u32vector vboId))
      "rlVertexBuffer _tmp = { 0 };_tmp.elementCount = elementCount;_tmp.vertices = vertices;_tmp.texcoords = texcoords;_tmp.normals = normals;_tmp.colors = colors;_tmp.indices = indices;_tmp.vaoId = vaoId;memcpy(_tmp.vboId, vboId, sizeof(_tmp.vboId));\nC_return(_tmp);"))
  (define vertex-buffer-element-count
    (getter-with-setter
      (foreign-lambda*
        integer
        ((vertex-buffer _tmp))
        "\nC_return(_tmp.elementCount);")
      (foreign-lambda*
        void
        ((vertex-buffer _tmp) (integer _value))
        "_tmp.elementCount = _value;")))
  (define vertex-buffer-vertices
    (getter-with-setter
      (foreign-lambda*
        (c-pointer float)
        ((vertex-buffer _tmp))
        "\nC_return(_tmp.vertices);")
      (foreign-lambda*
        void
        ((vertex-buffer _tmp) (f32vector _value))
        "_tmp.vertices = _value;")))
  (define vertex-buffer-texcoords
    (getter-with-setter
      (foreign-lambda*
        (c-pointer float)
        ((vertex-buffer _tmp))
        "\nC_return(_tmp.texcoords);")
      (foreign-lambda*
        void
        ((vertex-buffer _tmp) (f32vector _value))
        "_tmp.texcoords = _value;")))
  (define vertex-buffer-normals
    (getter-with-setter
      (foreign-lambda*
        (c-pointer float)
        ((vertex-buffer _tmp))
        "\nC_return(_tmp.normals);")
      (foreign-lambda*
        void
        ((vertex-buffer _tmp) (f32vector _value))
        "_tmp.normals = _value;")))
  (define vertex-buffer-colors
    (getter-with-setter
      (foreign-lambda*
        (c-pointer unsigned-char)
        ((vertex-buffer _tmp))
        "\nC_return(_tmp.colors);")
      (foreign-lambda*
        void
        ((vertex-buffer _tmp) ((c-pointer unsigned-char) _value))
        "_tmp.colors = _value;")))
  (define vertex-buffer-indices
    (getter-with-setter
      (foreign-lambda*
        (c-pointer unsigned-integer)
        ((vertex-buffer _tmp))
        "\nC_return(_tmp.indices);")
      (foreign-lambda*
        void
        ((vertex-buffer _tmp) (u32vector _value))
        "_tmp.indices = _value;")))
  (define vertex-buffer-vao-id
    (getter-with-setter
      (foreign-lambda*
        unsigned-integer
        ((vertex-buffer _tmp))
        "\nC_return(_tmp.vaoId);")
      (foreign-lambda*
        void
        ((vertex-buffer _tmp) (unsigned-integer _value))
        "_tmp.vaoId = _value;")))
  (define vertex-buffer-vbo-id
    (getter-with-setter
      (foreign-lambda*
        (c-pointer unsigned-integer)
        ((vertex-buffer _tmp))
        "\nC_return(_tmp.vboId);")
      (foreign-lambda*
        void
        ((vertex-buffer _tmp) (u32vector _value))
        "memcpy(_tmp.vboId, _value, sizeof(_tmp.vboId));"))))
(begin
  (define-foreign-type draw-call (struct ("rlDrawCall")))
  (define make-draw-call
    (foreign-lambda*
      draw-call
      ((integer mode)
       (integer vertexCount)
       (integer vertexAlignment)
       (unsigned-integer textureId))
      "rlDrawCall _tmp = { 0 };_tmp.mode = mode;_tmp.vertexCount = vertexCount;_tmp.vertexAlignment = vertexAlignment;_tmp.textureId = textureId;\nC_return(_tmp);"))
  (define draw-call-mode
    (getter-with-setter
      (foreign-lambda* integer ((draw-call _tmp)) "\nC_return(_tmp.mode);")
      (foreign-lambda*
        void
        ((draw-call _tmp) (integer _value))
        "_tmp.mode = _value;")))
  (define draw-call-vertex-count
    (getter-with-setter
      (foreign-lambda*
        integer
        ((draw-call _tmp))
        "\nC_return(_tmp.vertexCount);")
      (foreign-lambda*
        void
        ((draw-call _tmp) (integer _value))
        "_tmp.vertexCount = _value;")))
  (define draw-call-vertex-alignment
    (getter-with-setter
      (foreign-lambda*
        integer
        ((draw-call _tmp))
        "\nC_return(_tmp.vertexAlignment);")
      (foreign-lambda*
        void
        ((draw-call _tmp) (integer _value))
        "_tmp.vertexAlignment = _value;")))
  (define draw-call-texture-id
    (getter-with-setter
      (foreign-lambda*
        unsigned-integer
        ((draw-call _tmp))
        "\nC_return(_tmp.textureId);")
      (foreign-lambda*
        void
        ((draw-call _tmp) (unsigned-integer _value))
        "_tmp.textureId = _value;"))))
(begin
  (define-foreign-type render-batch (struct ("rlRenderBatch")))
  (define make-render-batch
    (foreign-lambda*
      render-batch
      ((integer bufferCount)
       (integer currentBuffer)
       ((c-pointer (struct ("VertexBuffer"))) vertexBuffer)
       ((c-pointer (struct ("DrawCall"))) draws)
       (integer drawCounter)
       (float currentDepth))
      "rlRenderBatch _tmp = { 0 };_tmp.bufferCount = bufferCount;_tmp.currentBuffer = currentBuffer;_tmp.vertexBuffer = vertexBuffer;_tmp.draws = draws;_tmp.drawCounter = drawCounter;_tmp.currentDepth = currentDepth;\nC_return(_tmp);"))
  (define render-batch-buffer-count
    (getter-with-setter
      (foreign-lambda*
        integer
        ((render-batch _tmp))
        "\nC_return(_tmp.bufferCount);")
      (foreign-lambda*
        void
        ((render-batch _tmp) (integer _value))
        "_tmp.bufferCount = _value;")))
  (define render-batch-current-buffer
    (getter-with-setter
      (foreign-lambda*
        integer
        ((render-batch _tmp))
        "\nC_return(_tmp.currentBuffer);")
      (foreign-lambda*
        void
        ((render-batch _tmp) (integer _value))
        "_tmp.currentBuffer = _value;")))
  (define render-batch-vertex-buffer
    (getter-with-setter
      (foreign-lambda*
        (c-pointer (struct ("VertexBuffer")))
        ((render-batch _tmp))
        "\nC_return(_tmp.vertexBuffer);")
      (foreign-lambda*
        void
        ((render-batch _tmp) ((c-pointer (struct ("VertexBuffer"))) _value))
        "_tmp.vertexBuffer = _value;")))
  (define render-batch-draws
    (getter-with-setter
      (foreign-lambda*
        (c-pointer (struct ("DrawCall")))
        ((render-batch _tmp))
        "\nC_return(_tmp.draws);")
      (foreign-lambda*
        void
        ((render-batch _tmp) ((c-pointer (struct ("DrawCall"))) _value))
        "_tmp.draws = _value;")))
  (define render-batch-draw-counter
    (getter-with-setter
      (foreign-lambda*
        integer
        ((render-batch _tmp))
        "\nC_return(_tmp.drawCounter);")
      (foreign-lambda*
        void
        ((render-batch _tmp) (integer _value))
        "_tmp.drawCounter = _value;")))
  (define render-batch-current-depth
    (getter-with-setter
      (foreign-lambda*
        float
        ((render-batch _tmp))
        "\nC_return(_tmp.currentDepth);")
      (foreign-lambda*
        void
        ((render-batch _tmp) (float _value))
        "_tmp.currentDepth = _value;"))))
(define matrix-mode (foreign-lambda void "rlMatrixMode" integer))
(define push-matrix (foreign-lambda void "rlPushMatrix"))
(define pop-matrix (foreign-lambda void "rlPopMatrix"))
(define load-identity (foreign-lambda void "rlLoadIdentity"))
(define translatef (foreign-lambda void "rlTranslatef" float float float))
(define rotatef (foreign-lambda void "rlRotatef" float float float float))
(define scalef (foreign-lambda void "rlScalef" float float float))
(define mult-matrixf (foreign-lambda void "rlMultMatrixf" f32vector))
(define frustum
  (foreign-lambda void "rlFrustum" double double double double double double))
(define ortho
  (foreign-lambda void "rlOrtho" double double double double double double))
(define viewport
  (foreign-lambda void "rlViewport" integer integer integer integer))
(define set-clip-planes (foreign-lambda void "rlSetClipPlanes" double double))
(define get-cull-distance-near (foreign-lambda double "rlGetCullDistanceNear"))
(define get-cull-distance-far (foreign-lambda double "rlGetCullDistanceFar"))
(define begin (foreign-lambda void "rlBegin" integer))
(define end (foreign-lambda void "rlEnd"))
(define vertex2i (foreign-lambda void "rlVertex2i" integer integer))
(define vertex2f (foreign-lambda void "rlVertex2f" float float))
(define vertex3f (foreign-lambda void "rlVertex3f" float float float))
(define tex-coord2f (foreign-lambda void "rlTexCoord2f" float float))
(define normal3f (foreign-lambda void "rlNormal3f" float float float))
(define color4ub
  (foreign-lambda
    void
    "rlColor4ub"
    unsigned-char
    unsigned-char
    unsigned-char
    unsigned-char))
(define color3f (foreign-lambda void "rlColor3f" float float float))
(define color4f (foreign-lambda void "rlColor4f" float float float float))
(define enable-vertex-array
  (foreign-lambda bool "rlEnableVertexArray" unsigned-integer))
(define disable-vertex-array (foreign-lambda void "rlDisableVertexArray"))
(define enable-vertex-buffer
  (foreign-lambda void "rlEnableVertexBuffer" unsigned-integer))
(define disable-vertex-buffer (foreign-lambda void "rlDisableVertexBuffer"))
(define enable-vertex-buffer-element
  (foreign-lambda void "rlEnableVertexBufferElement" unsigned-integer))
(define disable-vertex-buffer-element
  (foreign-lambda void "rlDisableVertexBufferElement"))
(define enable-vertex-attribute
  (foreign-lambda void "rlEnableVertexAttribute" unsigned-integer))
(define disable-vertex-attribute
  (foreign-lambda void "rlDisableVertexAttribute" unsigned-integer))
(define enable-state-pointer
  (foreign-lambda void "rlEnableStatePointer" integer (c-pointer void)))
(define disable-state-pointer
  (foreign-lambda void "rlDisableStatePointer" integer))
(define active-texture-slot
  (foreign-lambda void "rlActiveTextureSlot" integer))
(define enable-texture
  (foreign-lambda void "rlEnableTexture" unsigned-integer))
(define disable-texture (foreign-lambda void "rlDisableTexture"))
(define enable-texture-cubemap
  (foreign-lambda void "rlEnableTextureCubemap" unsigned-integer))
(define disable-texture-cubemap
  (foreign-lambda void "rlDisableTextureCubemap"))
(define texture-parameters
  (foreign-lambda void "rlTextureParameters" unsigned-integer integer integer))
(define cubemap-parameters
  (foreign-lambda void "rlCubemapParameters" unsigned-integer integer integer))
(define enable-shader (foreign-lambda void "rlEnableShader" unsigned-integer))
(define disable-shader (foreign-lambda void "rlDisableShader"))
(define enable-framebuffer
  (foreign-lambda void "rlEnableFramebuffer" unsigned-integer))
(define disable-framebuffer (foreign-lambda void "rlDisableFramebuffer"))
(define get-active-framebuffer
  (foreign-lambda unsigned-integer "rlGetActiveFramebuffer"))
(define active-draw-buffers
  (foreign-lambda void "rlActiveDrawBuffers" integer))
(define blit-framebuffer
  (foreign-lambda
    void
    "rlBlitFramebuffer"
    integer
    integer
    integer
    integer
    integer
    integer
    integer
    integer
    integer))
(define bind-framebuffer
  (foreign-lambda void "rlBindFramebuffer" unsigned-integer unsigned-integer))
(define enable-color-blend (foreign-lambda void "rlEnableColorBlend"))
(define disable-color-blend (foreign-lambda void "rlDisableColorBlend"))
(define enable-depth-test (foreign-lambda void "rlEnableDepthTest"))
(define disable-depth-test (foreign-lambda void "rlDisableDepthTest"))
(define enable-depth-mask (foreign-lambda void "rlEnableDepthMask"))
(define disable-depth-mask (foreign-lambda void "rlDisableDepthMask"))
(define enable-backface-culling
  (foreign-lambda void "rlEnableBackfaceCulling"))
(define disable-backface-culling
  (foreign-lambda void "rlDisableBackfaceCulling"))
(define color-mask (foreign-lambda void "rlColorMask" bool bool bool bool))
(define set-cull-face (foreign-lambda void "rlSetCullFace" integer))
(define enable-scissor-test (foreign-lambda void "rlEnableScissorTest"))
(define disable-scissor-test (foreign-lambda void "rlDisableScissorTest"))
(define scissor
  (foreign-lambda void "rlScissor" integer integer integer integer))
(define enable-point-mode (foreign-lambda void "rlEnablePointMode"))
(define disable-point-mode (foreign-lambda void "rlDisablePointMode"))
(define set-point-size (foreign-lambda void "rlSetPointSize" float))
(define get-point-size (foreign-lambda float "rlGetPointSize"))
(define enable-wire-mode (foreign-lambda void "rlEnableWireMode"))
(define disable-wire-mode (foreign-lambda void "rlDisableWireMode"))
(define set-line-width (foreign-lambda void "rlSetLineWidth" float))
(define get-line-width (foreign-lambda float "rlGetLineWidth"))
(define enable-smooth-lines (foreign-lambda void "rlEnableSmoothLines"))
(define disable-smooth-lines (foreign-lambda void "rlDisableSmoothLines"))
(define enable-stereo-render (foreign-lambda void "rlEnableStereoRender"))
(define disable-stereo-render (foreign-lambda void "rlDisableStereoRender"))
(define is-stereo-render-enabled
  (foreign-lambda bool "rlIsStereoRenderEnabled"))
(define clear-color
  (foreign-lambda
    void
    "rlClearColor"
    unsigned-char
    unsigned-char
    unsigned-char
    unsigned-char))
(define clear-screen-buffers (foreign-lambda void "rlClearScreenBuffers"))
(define check-errors (foreign-lambda void "rlCheckErrors"))
(define set-blend-mode (foreign-lambda void "rlSetBlendMode" integer))
(define set-blend-factors
  (foreign-lambda void "rlSetBlendFactors" integer integer integer))
(define set-blend-factors-separate
  (foreign-lambda
    void
    "rlSetBlendFactorsSeparate"
    integer
    integer
    integer
    integer
    integer
    integer))
(define init (foreign-lambda void "rlglInit" integer integer))
(define close (foreign-lambda void "rlglClose"))
(define load-extensions
  (foreign-lambda void "rlLoadExtensions" (c-pointer void)))
(define get-proc-address
  (foreign-lambda (c-pointer void) "rlGetProcAddress" c-string))
(define get-version (foreign-lambda integer "rlGetVersion"))
(define set-framebuffer-width
  (foreign-lambda void "rlSetFramebufferWidth" integer))
(define get-framebuffer-width (foreign-lambda integer "rlGetFramebufferWidth"))
(define set-framebuffer-height
  (foreign-lambda void "rlSetFramebufferHeight" integer))
(define get-framebuffer-height
  (foreign-lambda integer "rlGetFramebufferHeight"))
(define get-texture-id-default
  (foreign-lambda unsigned-integer "rlGetTextureIdDefault"))
(define get-shader-id-default
  (foreign-lambda unsigned-integer "rlGetShaderIdDefault"))
(define get-shader-locs-default
  (foreign-lambda (c-pointer integer) "rlGetShaderLocsDefault"))
(define load-render-batch
  (foreign-lambda render-batch "rlLoadRenderBatch" integer integer))
(define unload-render-batch
  (foreign-lambda void "rlUnloadRenderBatch" render-batch))
(define draw-render-batch
  (foreign-lambda
    void
    "rlDrawRenderBatch"
    (c-pointer (struct ("RenderBatch")))))
(define set-render-batch-active
  (foreign-lambda
    void
    "rlSetRenderBatchActive"
    (c-pointer (struct ("RenderBatch")))))
(define draw-render-batch-active
  (foreign-lambda void "rlDrawRenderBatchActive"))
(define check-render-batch-limit
  (foreign-lambda bool "rlCheckRenderBatchLimit" integer))
(define set-texture (foreign-lambda void "rlSetTexture" unsigned-integer))
(define load-vertex-array
  (foreign-lambda unsigned-integer "rlLoadVertexArray"))
(define load-vertex-buffer
  (foreign-lambda
    unsigned-integer
    "rlLoadVertexBuffer"
    (c-pointer void)
    integer
    bool))
(define load-vertex-buffer-element
  (foreign-lambda
    unsigned-integer
    "rlLoadVertexBufferElement"
    (c-pointer void)
    integer
    bool))
(define update-vertex-buffer
  (foreign-lambda
    void
    "rlUpdateVertexBuffer"
    unsigned-integer
    (c-pointer void)
    integer
    integer))
(define update-vertex-buffer-elements
  (foreign-lambda
    void
    "rlUpdateVertexBufferElements"
    unsigned-integer
    (c-pointer void)
    integer
    integer))
(define unload-vertex-array
  (foreign-lambda void "rlUnloadVertexArray" unsigned-integer))
(define unload-vertex-buffer
  (foreign-lambda void "rlUnloadVertexBuffer" unsigned-integer))
(define set-vertex-attribute
  (foreign-lambda
    void
    "rlSetVertexAttribute"
    unsigned-integer
    integer
    integer
    bool
    integer
    integer))
(define set-vertex-attribute-divisor
  (foreign-lambda void "rlSetVertexAttributeDivisor" unsigned-integer integer))
(define set-vertex-attribute-default
  (foreign-lambda
    void
    "rlSetVertexAttributeDefault"
    integer
    (c-pointer void)
    integer
    integer))
(define draw-vertex-array
  (foreign-lambda void "rlDrawVertexArray" integer integer))
(define draw-vertex-array-elements
  (foreign-lambda
    void
    "rlDrawVertexArrayElements"
    integer
    integer
    (c-pointer void)))
(define draw-vertex-array-instanced
  (foreign-lambda void "rlDrawVertexArrayInstanced" integer integer integer))
(define draw-vertex-array-elements-instanced
  (foreign-lambda
    void
    "rlDrawVertexArrayElementsInstanced"
    integer
    integer
    (c-pointer void)
    integer))
(define load-texture
  (foreign-lambda
    unsigned-integer
    "rlLoadTexture"
    (c-pointer void)
    integer
    integer
    integer
    integer))
(define load-texture-depth
  (foreign-lambda unsigned-integer "rlLoadTextureDepth" integer integer bool))
(define load-texture-cubemap
  (foreign-lambda
    unsigned-integer
    "rlLoadTextureCubemap"
    (c-pointer void)
    integer
    integer
    integer))
(define update-texture
  (foreign-lambda
    void
    "rlUpdateTexture"
    unsigned-integer
    integer
    integer
    integer
    integer
    integer
    (c-pointer void)))
(define get-gl-texture-formats
  (foreign-lambda
    void
    "rlGetGlTextureFormats"
    integer
    u32vector
    u32vector
    u32vector))
(define get-pixel-format-name
  (foreign-lambda c-string "rlGetPixelFormatName" unsigned-integer))
(define unload-texture
  (foreign-lambda void "rlUnloadTexture" unsigned-integer))
(define gen-texture-mipmaps
  (foreign-lambda
    void
    "rlGenTextureMipmaps"
    unsigned-integer
    integer
    integer
    integer
    s32vector))
(define read-texture-pixels
  (foreign-lambda
    (c-pointer void)
    "rlReadTexturePixels"
    unsigned-integer
    integer
    integer
    integer))
(define read-screen-pixels
  (foreign-lambda
    (c-pointer unsigned-char)
    "rlReadScreenPixels"
    integer
    integer))
(define load-framebuffer (foreign-lambda unsigned-integer "rlLoadFramebuffer"))
(define framebuffer-attach
  (foreign-lambda
    void
    "rlFramebufferAttach"
    unsigned-integer
    unsigned-integer
    integer
    integer
    integer))
(define framebuffer-complete
  (foreign-lambda bool "rlFramebufferComplete" unsigned-integer))
(define unload-framebuffer
  (foreign-lambda void "rlUnloadFramebuffer" unsigned-integer))
(define copy-framebuffer
  (foreign-lambda
    void
    "rlCopyFramebuffer"
    integer
    integer
    integer
    integer
    integer
    (c-pointer void)))
(define resize-framebuffer
  (foreign-lambda void "rlResizeFramebuffer" integer integer))
(define load-shader
  (foreign-lambda unsigned-integer "rlLoadShader" c-string integer))
(define load-shader-program
  (foreign-lambda unsigned-integer "rlLoadShaderProgram" c-string c-string))
(define load-shader-program-ex
  (foreign-lambda
    unsigned-integer
    "rlLoadShaderProgramEx"
    unsigned-integer
    unsigned-integer))
(define load-shader-program-compute
  (foreign-lambda
    unsigned-integer
    "rlLoadShaderProgramCompute"
    unsigned-integer))
(define unload-shader (foreign-lambda void "rlUnloadShader" unsigned-integer))
(define unload-shader-program
  (foreign-lambda void "rlUnloadShaderProgram" unsigned-integer))
(define get-location-uniform
  (foreign-lambda integer "rlGetLocationUniform" unsigned-integer c-string))
(define get-location-attrib
  (foreign-lambda integer "rlGetLocationAttrib" unsigned-integer c-string))
(define set-uniform
  (foreign-lambda
    void
    "rlSetUniform"
    integer
    (c-pointer void)
    integer
    integer))
(define set-uniform-matrix
  (foreign-lambda void "rlSetUniformMatrix" integer matrix))
(define set-uniform-matrices
  (foreign-lambda
    void
    "rlSetUniformMatrices"
    integer
    (c-pointer (struct ("Matrix")))
    integer))
(define set-uniform-sampler
  (foreign-lambda void "rlSetUniformSampler" integer unsigned-integer))
(define set-shader
  (foreign-lambda void "rlSetShader" unsigned-integer s32vector))
(define compute-shader-dispatch
  (foreign-lambda
    void
    "rlComputeShaderDispatch"
    unsigned-integer
    unsigned-integer
    unsigned-integer))
(define load-shader-buffer
  (foreign-lambda
    unsigned-integer
    "rlLoadShaderBuffer"
    unsigned-integer
    (c-pointer void)
    integer))
(define unload-shader-buffer
  (foreign-lambda void "rlUnloadShaderBuffer" unsigned-integer))
(define update-shader-buffer
  (foreign-lambda
    void
    "rlUpdateShaderBuffer"
    unsigned-integer
    (c-pointer void)
    unsigned-integer
    unsigned-integer))
(define bind-shader-buffer
  (foreign-lambda void "rlBindShaderBuffer" unsigned-integer unsigned-integer))
(define read-shader-buffer
  (foreign-lambda
    void
    "rlReadShaderBuffer"
    unsigned-integer
    (c-pointer void)
    unsigned-integer
    unsigned-integer))
(define copy-shader-buffer
  (foreign-lambda
    void
    "rlCopyShaderBuffer"
    unsigned-integer
    unsigned-integer
    unsigned-integer
    unsigned-integer
    unsigned-integer))
(define get-shader-buffer-size
  (foreign-lambda unsigned-integer "rlGetShaderBufferSize" unsigned-integer))
(define bind-image-texture
  (foreign-lambda
    void
    "rlBindImageTexture"
    unsigned-integer
    unsigned-integer
    integer
    bool))
(define get-matrix-modelview (foreign-lambda matrix "rlGetMatrixModelview"))
(define get-matrix-projection (foreign-lambda matrix "rlGetMatrixProjection"))
(define get-matrix-transform (foreign-lambda matrix "rlGetMatrixTransform"))
(define get-matrix-projection-stereo
  (foreign-lambda matrix "rlGetMatrixProjectionStereo" integer))
(define get-matrix-view-offset-stereo
  (foreign-lambda matrix "rlGetMatrixViewOffsetStereo" integer))
(define set-matrix-projection
  (foreign-lambda void "rlSetMatrixProjection" matrix))
(define set-matrix-modelview
  (foreign-lambda void "rlSetMatrixModelview" matrix))
(define set-matrix-projection-stereo
  (foreign-lambda void "rlSetMatrixProjectionStereo" matrix matrix))
(define set-matrix-view-offset-stereo
  (foreign-lambda void "rlSetMatrixViewOffsetStereo" matrix matrix))
(define load-draw-cube (foreign-lambda void "rlLoadDrawCube"))
(define load-draw-quad (foreign-lambda void "rlLoadDrawQuad"))
