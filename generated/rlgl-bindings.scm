(begin
  (define RL_OPENGL_SOFTWARE 0)
  (define RL_OPENGL_11 1)
  (define RL_OPENGL_21 2)
  (define RL_OPENGL_33 3)
  (define RL_OPENGL_43 4)
  (define RL_OPENGL_ES_20 5)
  (define RL_OPENGL_ES_30 6))
(begin
  (define RL_LOG_ALL 0)
  (define RL_LOG_TRACE 1)
  (define RL_LOG_DEBUG 2)
  (define RL_LOG_INFO 3)
  (define RL_LOG_WARNING 4)
  (define RL_LOG_ERROR 5)
  (define RL_LOG_FATAL 6)
  (define RL_LOG_NONE 7))
(begin
  (define RL_PIXELFORMAT_UNCOMPRESSED_GRAYSCALE 1)
  (define RL_PIXELFORMAT_UNCOMPRESSED_GRAY_ALPHA 2)
  (define RL_PIXELFORMAT_UNCOMPRESSED_R5G6B5 3)
  (define RL_PIXELFORMAT_UNCOMPRESSED_R8G8B8 4)
  (define RL_PIXELFORMAT_UNCOMPRESSED_R5G5B5A1 5)
  (define RL_PIXELFORMAT_UNCOMPRESSED_R4G4B4A4 6)
  (define RL_PIXELFORMAT_UNCOMPRESSED_R8G8B8A8 7)
  (define RL_PIXELFORMAT_UNCOMPRESSED_R32 8)
  (define RL_PIXELFORMAT_UNCOMPRESSED_R32G32B32 9)
  (define RL_PIXELFORMAT_UNCOMPRESSED_R32G32B32A32 10)
  (define RL_PIXELFORMAT_UNCOMPRESSED_R16 11)
  (define RL_PIXELFORMAT_UNCOMPRESSED_R16G16B16 12)
  (define RL_PIXELFORMAT_UNCOMPRESSED_R16G16B16A16 13)
  (define RL_PIXELFORMAT_COMPRESSED_DXT1_RGB 14)
  (define RL_PIXELFORMAT_COMPRESSED_DXT1_RGBA 15)
  (define RL_PIXELFORMAT_COMPRESSED_DXT3_RGBA 16)
  (define RL_PIXELFORMAT_COMPRESSED_DXT5_RGBA 17)
  (define RL_PIXELFORMAT_COMPRESSED_ETC1_RGB 18)
  (define RL_PIXELFORMAT_COMPRESSED_ETC2_RGB 19)
  (define RL_PIXELFORMAT_COMPRESSED_ETC2_EAC_RGBA 20)
  (define RL_PIXELFORMAT_COMPRESSED_PVRT_RGB 21)
  (define RL_PIXELFORMAT_COMPRESSED_PVRT_RGBA 22)
  (define RL_PIXELFORMAT_COMPRESSED_ASTC_4x4_RGBA 23)
  (define RL_PIXELFORMAT_COMPRESSED_ASTC_8x8_RGBA 24))
(begin
  (define RL_TEXTURE_FILTER_POINT 0)
  (define RL_TEXTURE_FILTER_BILINEAR 1)
  (define RL_TEXTURE_FILTER_TRILINEAR 2)
  (define RL_TEXTURE_FILTER_ANISOTROPIC_4X 3)
  (define RL_TEXTURE_FILTER_ANISOTROPIC_8X 4)
  (define RL_TEXTURE_FILTER_ANISOTROPIC_16X 5))
(begin
  (define RL_BLEND_ALPHA 0)
  (define RL_BLEND_ADDITIVE 1)
  (define RL_BLEND_MULTIPLIED 2)
  (define RL_BLEND_ADD_COLORS 3)
  (define RL_BLEND_SUBTRACT_COLORS 4)
  (define RL_BLEND_ALPHA_PREMULTIPLY 5)
  (define RL_BLEND_CUSTOM 6)
  (define RL_BLEND_CUSTOM_SEPARATE 7))
(begin
  (define RL_SHADER_LOC_VERTEX_POSITION 0)
  (define RL_SHADER_LOC_VERTEX_TEXCOORD01 1)
  (define RL_SHADER_LOC_VERTEX_TEXCOORD02 2)
  (define RL_SHADER_LOC_VERTEX_NORMAL 3)
  (define RL_SHADER_LOC_VERTEX_TANGENT 4)
  (define RL_SHADER_LOC_VERTEX_COLOR 5)
  (define RL_SHADER_LOC_MATRIX_MVP 6)
  (define RL_SHADER_LOC_MATRIX_VIEW 7)
  (define RL_SHADER_LOC_MATRIX_PROJECTION 8)
  (define RL_SHADER_LOC_MATRIX_MODEL 9)
  (define RL_SHADER_LOC_MATRIX_NORMAL 10)
  (define RL_SHADER_LOC_VECTOR_VIEW 11)
  (define RL_SHADER_LOC_COLOR_DIFFUSE 12)
  (define RL_SHADER_LOC_COLOR_SPECULAR 13)
  (define RL_SHADER_LOC_COLOR_AMBIENT 14)
  (define RL_SHADER_LOC_MAP_ALBEDO 15)
  (define RL_SHADER_LOC_MAP_METALNESS 16)
  (define RL_SHADER_LOC_MAP_NORMAL 17)
  (define RL_SHADER_LOC_MAP_ROUGHNESS 18)
  (define RL_SHADER_LOC_MAP_OCCLUSION 19)
  (define RL_SHADER_LOC_MAP_EMISSION 20)
  (define RL_SHADER_LOC_MAP_HEIGHT 21)
  (define RL_SHADER_LOC_MAP_CUBEMAP 22)
  (define RL_SHADER_LOC_MAP_IRRADIANCE 23)
  (define RL_SHADER_LOC_MAP_PREFILTER 24)
  (define RL_SHADER_LOC_MAP_BRDF 25))
(begin
  (define RL_SHADER_UNIFORM_FLOAT 0)
  (define RL_SHADER_UNIFORM_VEC2 1)
  (define RL_SHADER_UNIFORM_VEC3 2)
  (define RL_SHADER_UNIFORM_VEC4 3)
  (define RL_SHADER_UNIFORM_INT 4)
  (define RL_SHADER_UNIFORM_IVEC2 5)
  (define RL_SHADER_UNIFORM_IVEC3 6)
  (define RL_SHADER_UNIFORM_IVEC4 7)
  (define RL_SHADER_UNIFORM_UINT 8)
  (define RL_SHADER_UNIFORM_UIVEC2 9)
  (define RL_SHADER_UNIFORM_UIVEC3 10)
  (define RL_SHADER_UNIFORM_UIVEC4 11)
  (define RL_SHADER_UNIFORM_SAMPLER2D 12))
(begin
  (define RL_SHADER_ATTRIB_FLOAT 0)
  (define RL_SHADER_ATTRIB_VEC2 1)
  (define RL_SHADER_ATTRIB_VEC3 2)
  (define RL_SHADER_ATTRIB_VEC4 3))
(begin
  (define RL_ATTACHMENT_COLOR_CHANNEL0 0)
  (define RL_ATTACHMENT_COLOR_CHANNEL1 1)
  (define RL_ATTACHMENT_COLOR_CHANNEL2 2)
  (define RL_ATTACHMENT_COLOR_CHANNEL3 3)
  (define RL_ATTACHMENT_COLOR_CHANNEL4 4)
  (define RL_ATTACHMENT_COLOR_CHANNEL5 5)
  (define RL_ATTACHMENT_COLOR_CHANNEL6 6)
  (define RL_ATTACHMENT_COLOR_CHANNEL7 7)
  (define RL_ATTACHMENT_DEPTH 100)
  (define RL_ATTACHMENT_STENCIL 200))
(begin
  (define RL_ATTACHMENT_CUBEMAP_POSITIVE_X 0)
  (define RL_ATTACHMENT_CUBEMAP_NEGATIVE_X 1)
  (define RL_ATTACHMENT_CUBEMAP_POSITIVE_Y 2)
  (define RL_ATTACHMENT_CUBEMAP_NEGATIVE_Y 3)
  (define RL_ATTACHMENT_CUBEMAP_POSITIVE_Z 4)
  (define RL_ATTACHMENT_CUBEMAP_NEGATIVE_Z 5)
  (define RL_ATTACHMENT_TEXTURE2D 100)
  (define RL_ATTACHMENT_RENDERBUFFER 200))
(begin (define RL_CULL_FACE_FRONT 0) (define RL_CULL_FACE_BACK 1))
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
  (define-foreign-type rl-vertex-buffer (struct ("rlVertexBuffer")))
  (define make-rl-vertex-buffer
    (foreign-lambda*
      rl-vertex-buffer
      ((integer elementCount)
       (f32vector vertices)
       (f32vector texcoords)
       (f32vector normals)
       ((c-pointer unsigned-char) colors)
       (u32vector indices)
       (unsigned-integer vaoId)
       (u32vector vboId))
      "rlVertexBuffer _tmpp = { 0 };\nrlVertexBuffer * _tmp = &_tmpp;\n_tmp->elementCount = elementCount;_tmp->vertices = vertices;_tmp->texcoords = texcoords;_tmp->normals = normals;_tmp->colors = colors;_tmp->indices = indices;_tmp->vaoId = vaoId;memcpy(_tmp->vboId, vboId, sizeof(_tmp->vboId));\nC_return(_tmpp);"))
  (define rl-vertex-buffer-element-count
    (getter-with-setter
      (foreign-lambda*
        integer
        ((rl-vertex-buffer _tmp))
        "\nC_return(_tmp.elementCount);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer rl-vertex-buffer) _tmp) (integer _value))
           "_tmp->elementCount = _value;")
         (make-locative s)
         v))))
  (define rl-vertex-buffer-vertices
    (getter-with-setter
      (foreign-lambda*
        (c-pointer float)
        ((rl-vertex-buffer _tmp))
        "\nC_return(_tmp.vertices);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer rl-vertex-buffer) _tmp) (f32vector _value))
           "_tmp->vertices = _value;")
         (make-locative s)
         v))))
  (define rl-vertex-buffer-texcoords
    (getter-with-setter
      (foreign-lambda*
        (c-pointer float)
        ((rl-vertex-buffer _tmp))
        "\nC_return(_tmp.texcoords);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer rl-vertex-buffer) _tmp) (f32vector _value))
           "_tmp->texcoords = _value;")
         (make-locative s)
         v))))
  (define rl-vertex-buffer-normals
    (getter-with-setter
      (foreign-lambda*
        (c-pointer float)
        ((rl-vertex-buffer _tmp))
        "\nC_return(_tmp.normals);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer rl-vertex-buffer) _tmp) (f32vector _value))
           "_tmp->normals = _value;")
         (make-locative s)
         v))))
  (define rl-vertex-buffer-colors
    (getter-with-setter
      (foreign-lambda*
        (c-pointer unsigned-char)
        ((rl-vertex-buffer _tmp))
        "\nC_return(_tmp.colors);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer rl-vertex-buffer) _tmp)
            ((c-pointer unsigned-char) _value))
           "_tmp->colors = _value;")
         (make-locative s)
         v))))
  (define rl-vertex-buffer-indices
    (getter-with-setter
      (foreign-lambda*
        (c-pointer unsigned-integer)
        ((rl-vertex-buffer _tmp))
        "\nC_return(_tmp.indices);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer rl-vertex-buffer) _tmp) (u32vector _value))
           "_tmp->indices = _value;")
         (make-locative s)
         v))))
  (define rl-vertex-buffer-vao-id
    (getter-with-setter
      (foreign-lambda*
        unsigned-integer
        ((rl-vertex-buffer _tmp))
        "\nC_return(_tmp.vaoId);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer rl-vertex-buffer) _tmp) (unsigned-integer _value))
           "_tmp->vaoId = _value;")
         (make-locative s)
         v))))
  (define rl-vertex-buffer-vbo-id
    (getter-with-setter
      (foreign-lambda*
        (c-pointer unsigned-integer)
        ((rl-vertex-buffer _tmp))
        "\nC_return(_tmp.vboId);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer rl-vertex-buffer) _tmp) (u32vector _value))
           "memcpy(_tmp->vboId, _value, sizeof(_tmp->vboId));")
         (make-locative s)
         v)))))
(begin
  (define-foreign-type rl-draw-call (struct ("rlDrawCall")))
  (define make-rl-draw-call
    (foreign-lambda*
      rl-draw-call
      ((integer mode)
       (integer vertexCount)
       (integer vertexAlignment)
       (unsigned-integer textureId))
      "rlDrawCall _tmpp = { 0 };\nrlDrawCall * _tmp = &_tmpp;\n_tmp->mode = mode;_tmp->vertexCount = vertexCount;_tmp->vertexAlignment = vertexAlignment;_tmp->textureId = textureId;\nC_return(_tmpp);"))
  (define rl-draw-call-mode
    (getter-with-setter
      (foreign-lambda* integer ((rl-draw-call _tmp)) "\nC_return(_tmp.mode);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer rl-draw-call) _tmp) (integer _value))
           "_tmp->mode = _value;")
         (make-locative s)
         v))))
  (define rl-draw-call-vertex-count
    (getter-with-setter
      (foreign-lambda*
        integer
        ((rl-draw-call _tmp))
        "\nC_return(_tmp.vertexCount);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer rl-draw-call) _tmp) (integer _value))
           "_tmp->vertexCount = _value;")
         (make-locative s)
         v))))
  (define rl-draw-call-vertex-alignment
    (getter-with-setter
      (foreign-lambda*
        integer
        ((rl-draw-call _tmp))
        "\nC_return(_tmp.vertexAlignment);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer rl-draw-call) _tmp) (integer _value))
           "_tmp->vertexAlignment = _value;")
         (make-locative s)
         v))))
  (define rl-draw-call-texture-id
    (getter-with-setter
      (foreign-lambda*
        unsigned-integer
        ((rl-draw-call _tmp))
        "\nC_return(_tmp.textureId);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer rl-draw-call) _tmp) (unsigned-integer _value))
           "_tmp->textureId = _value;")
         (make-locative s)
         v)))))
(begin
  (define-foreign-type rl-render-batch (struct ("rlRenderBatch")))
  (define make-rl-render-batch
    (foreign-lambda*
      rl-render-batch
      ((integer bufferCount)
       (integer currentBuffer)
       ((c-pointer (struct ("rlVertexBuffer"))) vertexBuffer)
       ((c-pointer (struct ("rlDrawCall"))) draws)
       (integer drawCounter)
       (float currentDepth))
      "rlRenderBatch _tmpp = { 0 };\nrlRenderBatch * _tmp = &_tmpp;\n_tmp->bufferCount = bufferCount;_tmp->currentBuffer = currentBuffer;_tmp->vertexBuffer = vertexBuffer;_tmp->draws = draws;_tmp->drawCounter = drawCounter;_tmp->currentDepth = currentDepth;\nC_return(_tmpp);"))
  (define rl-render-batch-buffer-count
    (getter-with-setter
      (foreign-lambda*
        integer
        ((rl-render-batch _tmp))
        "\nC_return(_tmp.bufferCount);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer rl-render-batch) _tmp) (integer _value))
           "_tmp->bufferCount = _value;")
         (make-locative s)
         v))))
  (define rl-render-batch-current-buffer
    (getter-with-setter
      (foreign-lambda*
        integer
        ((rl-render-batch _tmp))
        "\nC_return(_tmp.currentBuffer);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer rl-render-batch) _tmp) (integer _value))
           "_tmp->currentBuffer = _value;")
         (make-locative s)
         v))))
  (define rl-render-batch-vertex-buffer
    (getter-with-setter
      (foreign-lambda*
        (c-pointer (struct ("rlVertexBuffer")))
        ((rl-render-batch _tmp))
        "\nC_return(_tmp.vertexBuffer);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer rl-render-batch) _tmp)
            ((c-pointer (struct ("rlVertexBuffer"))) _value))
           "_tmp->vertexBuffer = _value;")
         (make-locative s)
         v))))
  (define rl-render-batch-draws
    (getter-with-setter
      (foreign-lambda*
        (c-pointer (struct ("rlDrawCall")))
        ((rl-render-batch _tmp))
        "\nC_return(_tmp.draws);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer rl-render-batch) _tmp)
            ((c-pointer (struct ("rlDrawCall"))) _value))
           "_tmp->draws = _value;")
         (make-locative s)
         v))))
  (define rl-render-batch-draw-counter
    (getter-with-setter
      (foreign-lambda*
        integer
        ((rl-render-batch _tmp))
        "\nC_return(_tmp.drawCounter);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer rl-render-batch) _tmp) (integer _value))
           "_tmp->drawCounter = _value;")
         (make-locative s)
         v))))
  (define rl-render-batch-current-depth
    (getter-with-setter
      (foreign-lambda*
        float
        ((rl-render-batch _tmp))
        "\nC_return(_tmp.currentDepth);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer rl-render-batch) _tmp) (float _value))
           "_tmp->currentDepth = _value;")
         (make-locative s)
         v)))))
(define rl-matrix-mode (foreign-lambda void "rlMatrixMode" integer))
(define rl-push-matrix (foreign-lambda void "rlPushMatrix"))
(define rl-pop-matrix (foreign-lambda void "rlPopMatrix"))
(define rl-load-identity (foreign-lambda void "rlLoadIdentity"))
(define rl-translatef (foreign-lambda void "rlTranslatef" float float float))
(define rl-rotatef (foreign-lambda void "rlRotatef" float float float float))
(define rl-scalef (foreign-lambda void "rlScalef" float float float))
(define rl-mult-matrixf (foreign-lambda void "rlMultMatrixf" f32vector))
(define rl-frustum
  (foreign-lambda void "rlFrustum" double double double double double double))
(define rl-ortho
  (foreign-lambda void "rlOrtho" double double double double double double))
(define rl-viewport
  (foreign-lambda void "rlViewport" integer integer integer integer))
(define rl-set-clip-planes
  (foreign-lambda void "rlSetClipPlanes" double double))
(define rl-get-cull-distance-near
  (foreign-lambda double "rlGetCullDistanceNear"))
(define rl-get-cull-distance-far
  (foreign-lambda double "rlGetCullDistanceFar"))
(define rl-begin (foreign-lambda void "rlBegin" integer))
(define rl-end (foreign-lambda void "rlEnd"))
(define rl-vertex2i (foreign-lambda void "rlVertex2i" integer integer))
(define rl-vertex2f (foreign-lambda void "rlVertex2f" float float))
(define rl-vertex3f (foreign-lambda void "rlVertex3f" float float float))
(define rl-tex-coord2f (foreign-lambda void "rlTexCoord2f" float float))
(define rl-normal3f (foreign-lambda void "rlNormal3f" float float float))
(define rl-color4ub
  (foreign-lambda
    void
    "rlColor4ub"
    unsigned-char
    unsigned-char
    unsigned-char
    unsigned-char))
(define rl-color3f (foreign-lambda void "rlColor3f" float float float))
(define rl-color4f (foreign-lambda void "rlColor4f" float float float float))
(define rl-enable-vertex-array
  (foreign-lambda bool "rlEnableVertexArray" unsigned-integer))
(define rl-disable-vertex-array (foreign-lambda void "rlDisableVertexArray"))
(define rl-enable-vertex-buffer
  (foreign-lambda void "rlEnableVertexBuffer" unsigned-integer))
(define rl-disable-vertex-buffer (foreign-lambda void "rlDisableVertexBuffer"))
(define rl-enable-vertex-buffer-element
  (foreign-lambda void "rlEnableVertexBufferElement" unsigned-integer))
(define rl-disable-vertex-buffer-element
  (foreign-lambda void "rlDisableVertexBufferElement"))
(define rl-enable-vertex-attribute
  (foreign-lambda void "rlEnableVertexAttribute" unsigned-integer))
(define rl-disable-vertex-attribute
  (foreign-lambda void "rlDisableVertexAttribute" unsigned-integer))
(define rl-enable-state-pointer
  (foreign-lambda void "rlEnableStatePointer" integer (c-pointer void)))
(define rl-disable-state-pointer
  (foreign-lambda void "rlDisableStatePointer" integer))
(define rl-active-texture-slot
  (foreign-lambda void "rlActiveTextureSlot" integer))
(define rl-enable-texture
  (foreign-lambda void "rlEnableTexture" unsigned-integer))
(define rl-disable-texture (foreign-lambda void "rlDisableTexture"))
(define rl-enable-texture-cubemap
  (foreign-lambda void "rlEnableTextureCubemap" unsigned-integer))
(define rl-disable-texture-cubemap
  (foreign-lambda void "rlDisableTextureCubemap"))
(define rl-texture-parameters
  (foreign-lambda void "rlTextureParameters" unsigned-integer integer integer))
(define rl-cubemap-parameters
  (foreign-lambda void "rlCubemapParameters" unsigned-integer integer integer))
(define rl-enable-shader
  (foreign-lambda void "rlEnableShader" unsigned-integer))
(define rl-disable-shader (foreign-lambda void "rlDisableShader"))
(define rl-enable-framebuffer
  (foreign-lambda void "rlEnableFramebuffer" unsigned-integer))
(define rl-disable-framebuffer (foreign-lambda void "rlDisableFramebuffer"))
(define rl-get-active-framebuffer
  (foreign-lambda unsigned-integer "rlGetActiveFramebuffer"))
(define rl-active-draw-buffers
  (foreign-lambda void "rlActiveDrawBuffers" integer))
(define rl-blit-framebuffer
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
(define rl-bind-framebuffer
  (foreign-lambda void "rlBindFramebuffer" unsigned-integer unsigned-integer))
(define rl-enable-color-blend (foreign-lambda void "rlEnableColorBlend"))
(define rl-disable-color-blend (foreign-lambda void "rlDisableColorBlend"))
(define rl-enable-depth-test (foreign-lambda void "rlEnableDepthTest"))
(define rl-disable-depth-test (foreign-lambda void "rlDisableDepthTest"))
(define rl-enable-depth-mask (foreign-lambda void "rlEnableDepthMask"))
(define rl-disable-depth-mask (foreign-lambda void "rlDisableDepthMask"))
(define rl-enable-backface-culling
  (foreign-lambda void "rlEnableBackfaceCulling"))
(define rl-disable-backface-culling
  (foreign-lambda void "rlDisableBackfaceCulling"))
(define rl-color-mask (foreign-lambda void "rlColorMask" bool bool bool bool))
(define rl-set-cull-face (foreign-lambda void "rlSetCullFace" integer))
(define rl-enable-scissor-test (foreign-lambda void "rlEnableScissorTest"))
(define rl-disable-scissor-test (foreign-lambda void "rlDisableScissorTest"))
(define rl-scissor
  (foreign-lambda void "rlScissor" integer integer integer integer))
(define rl-enable-point-mode (foreign-lambda void "rlEnablePointMode"))
(define rl-disable-point-mode (foreign-lambda void "rlDisablePointMode"))
(define rl-set-point-size (foreign-lambda void "rlSetPointSize" float))
(define rl-get-point-size (foreign-lambda float "rlGetPointSize"))
(define rl-enable-wire-mode (foreign-lambda void "rlEnableWireMode"))
(define rl-disable-wire-mode (foreign-lambda void "rlDisableWireMode"))
(define rl-set-line-width (foreign-lambda void "rlSetLineWidth" float))
(define rl-get-line-width (foreign-lambda float "rlGetLineWidth"))
(define rl-enable-smooth-lines (foreign-lambda void "rlEnableSmoothLines"))
(define rl-disable-smooth-lines (foreign-lambda void "rlDisableSmoothLines"))
(define rl-enable-stereo-render (foreign-lambda void "rlEnableStereoRender"))
(define rl-disable-stereo-render (foreign-lambda void "rlDisableStereoRender"))
(define rl-is-stereo-render-enabled
  (foreign-lambda bool "rlIsStereoRenderEnabled"))
(define rl-clear-color
  (foreign-lambda
    void
    "rlClearColor"
    unsigned-char
    unsigned-char
    unsigned-char
    unsigned-char))
(define rl-clear-screen-buffers (foreign-lambda void "rlClearScreenBuffers"))
(define rl-check-errors (foreign-lambda void "rlCheckErrors"))
(define rl-set-blend-mode (foreign-lambda void "rlSetBlendMode" integer))
(define rl-set-blend-factors
  (foreign-lambda void "rlSetBlendFactors" integer integer integer))
(define rl-set-blend-factors-separate
  (foreign-lambda
    void
    "rlSetBlendFactorsSeparate"
    integer
    integer
    integer
    integer
    integer
    integer))
(define rlgl-init (foreign-lambda void "rlglInit" integer integer))
(define rlgl-close (foreign-lambda void "rlglClose"))
(define rl-load-extensions
  (foreign-lambda void "rlLoadExtensions" (c-pointer void)))
(define rl-get-proc-address
  (foreign-lambda (c-pointer void) "rlGetProcAddress" c-string))
(define rl-get-version (foreign-lambda integer "rlGetVersion"))
(define rl-set-framebuffer-width
  (foreign-lambda void "rlSetFramebufferWidth" integer))
(define rl-get-framebuffer-width
  (foreign-lambda integer "rlGetFramebufferWidth"))
(define rl-set-framebuffer-height
  (foreign-lambda void "rlSetFramebufferHeight" integer))
(define rl-get-framebuffer-height
  (foreign-lambda integer "rlGetFramebufferHeight"))
(define rl-get-texture-id-default
  (foreign-lambda unsigned-integer "rlGetTextureIdDefault"))
(define rl-get-shader-id-default
  (foreign-lambda unsigned-integer "rlGetShaderIdDefault"))
(define rl-get-shader-locs-default
  (foreign-lambda (c-pointer integer) "rlGetShaderLocsDefault"))
(define rl-load-render-batch
  (foreign-lambda rl-render-batch "rlLoadRenderBatch" integer integer))
(define rl-unload-render-batch
  (foreign-lambda void "rlUnloadRenderBatch" rl-render-batch))
(define rl-draw-render-batch
  (foreign-lambda
    void
    "rlDrawRenderBatch"
    (c-pointer (struct ("rlRenderBatch")))))
(define rl-set-render-batch-active
  (foreign-lambda
    void
    "rlSetRenderBatchActive"
    (c-pointer (struct ("rlRenderBatch")))))
(define rl-draw-render-batch-active
  (foreign-lambda void "rlDrawRenderBatchActive"))
(define rl-check-render-batch-limit
  (foreign-lambda bool "rlCheckRenderBatchLimit" integer))
(define rl-set-texture (foreign-lambda void "rlSetTexture" unsigned-integer))
(define rl-load-vertex-array
  (foreign-lambda unsigned-integer "rlLoadVertexArray"))
(define rl-load-vertex-buffer
  (foreign-lambda
    unsigned-integer
    "rlLoadVertexBuffer"
    (c-pointer void)
    integer
    bool))
(define rl-load-vertex-buffer-element
  (foreign-lambda
    unsigned-integer
    "rlLoadVertexBufferElement"
    (c-pointer void)
    integer
    bool))
(define rl-update-vertex-buffer
  (foreign-lambda
    void
    "rlUpdateVertexBuffer"
    unsigned-integer
    (c-pointer void)
    integer
    integer))
(define rl-update-vertex-buffer-elements
  (foreign-lambda
    void
    "rlUpdateVertexBufferElements"
    unsigned-integer
    (c-pointer void)
    integer
    integer))
(define rl-unload-vertex-array
  (foreign-lambda void "rlUnloadVertexArray" unsigned-integer))
(define rl-unload-vertex-buffer
  (foreign-lambda void "rlUnloadVertexBuffer" unsigned-integer))
(define rl-set-vertex-attribute
  (foreign-lambda
    void
    "rlSetVertexAttribute"
    unsigned-integer
    integer
    integer
    bool
    integer
    integer))
(define rl-set-vertex-attribute-divisor
  (foreign-lambda void "rlSetVertexAttributeDivisor" unsigned-integer integer))
(define rl-set-vertex-attribute-default
  (foreign-lambda
    void
    "rlSetVertexAttributeDefault"
    integer
    (c-pointer void)
    integer
    integer))
(define rl-draw-vertex-array
  (foreign-lambda void "rlDrawVertexArray" integer integer))
(define rl-draw-vertex-array-elements
  (foreign-lambda
    void
    "rlDrawVertexArrayElements"
    integer
    integer
    (c-pointer void)))
(define rl-draw-vertex-array-instanced
  (foreign-lambda void "rlDrawVertexArrayInstanced" integer integer integer))
(define rl-draw-vertex-array-elements-instanced
  (foreign-lambda
    void
    "rlDrawVertexArrayElementsInstanced"
    integer
    integer
    (c-pointer void)
    integer))
(define rl-load-texture
  (foreign-lambda
    unsigned-integer
    "rlLoadTexture"
    (c-pointer void)
    integer
    integer
    integer
    integer))
(define rl-load-texture-depth
  (foreign-lambda unsigned-integer "rlLoadTextureDepth" integer integer bool))
(define rl-load-texture-cubemap
  (foreign-lambda
    unsigned-integer
    "rlLoadTextureCubemap"
    (c-pointer void)
    integer
    integer
    integer))
(define rl-update-texture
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
(define rl-get-gl-texture-formats
  (foreign-lambda
    void
    "rlGetGlTextureFormats"
    integer
    u32vector
    u32vector
    u32vector))
(define rl-get-pixel-format-name
  (foreign-lambda c-string "rlGetPixelFormatName" unsigned-integer))
(define rl-unload-texture
  (foreign-lambda void "rlUnloadTexture" unsigned-integer))
(define rl-gen-texture-mipmaps
  (foreign-lambda
    void
    "rlGenTextureMipmaps"
    unsigned-integer
    integer
    integer
    integer
    s32vector))
(define rl-read-texture-pixels
  (foreign-lambda
    (c-pointer void)
    "rlReadTexturePixels"
    unsigned-integer
    integer
    integer
    integer))
(define rl-read-screen-pixels
  (foreign-lambda
    (c-pointer unsigned-char)
    "rlReadScreenPixels"
    integer
    integer))
(define rl-load-framebuffer
  (foreign-lambda unsigned-integer "rlLoadFramebuffer"))
(define rl-framebuffer-attach
  (foreign-lambda
    void
    "rlFramebufferAttach"
    unsigned-integer
    unsigned-integer
    integer
    integer
    integer))
(define rl-framebuffer-complete
  (foreign-lambda bool "rlFramebufferComplete" unsigned-integer))
(define rl-unload-framebuffer
  (foreign-lambda void "rlUnloadFramebuffer" unsigned-integer))
(define rl-copy-framebuffer
  (foreign-lambda
    void
    "rlCopyFramebuffer"
    integer
    integer
    integer
    integer
    integer
    (c-pointer void)))
(define rl-resize-framebuffer
  (foreign-lambda void "rlResizeFramebuffer" integer integer))
(define rl-load-shader
  (foreign-lambda unsigned-integer "rlLoadShader" c-string integer))
(define rl-load-shader-program
  (foreign-lambda unsigned-integer "rlLoadShaderProgram" c-string c-string))
(define rl-load-shader-program-ex
  (foreign-lambda
    unsigned-integer
    "rlLoadShaderProgramEx"
    unsigned-integer
    unsigned-integer))
(define rl-load-shader-program-compute
  (foreign-lambda
    unsigned-integer
    "rlLoadShaderProgramCompute"
    unsigned-integer))
(define rl-unload-shader
  (foreign-lambda void "rlUnloadShader" unsigned-integer))
(define rl-unload-shader-program
  (foreign-lambda void "rlUnloadShaderProgram" unsigned-integer))
(define rl-get-location-uniform
  (foreign-lambda integer "rlGetLocationUniform" unsigned-integer c-string))
(define rl-get-location-attrib
  (foreign-lambda integer "rlGetLocationAttrib" unsigned-integer c-string))
(define rl-set-uniform
  (foreign-lambda
    void
    "rlSetUniform"
    integer
    (c-pointer void)
    integer
    integer))
(define rl-set-uniform-matrix
  (foreign-lambda void "rlSetUniformMatrix" integer matrix))
(define rl-set-uniform-matrices
  (foreign-lambda
    void
    "rlSetUniformMatrices"
    integer
    (c-pointer (struct ("Matrix")))
    integer))
(define rl-set-uniform-sampler
  (foreign-lambda void "rlSetUniformSampler" integer unsigned-integer))
(define rl-set-shader
  (foreign-lambda void "rlSetShader" unsigned-integer s32vector))
(define rl-compute-shader-dispatch
  (foreign-lambda
    void
    "rlComputeShaderDispatch"
    unsigned-integer
    unsigned-integer
    unsigned-integer))
(define rl-load-shader-buffer
  (foreign-lambda
    unsigned-integer
    "rlLoadShaderBuffer"
    unsigned-integer
    (c-pointer void)
    integer))
(define rl-unload-shader-buffer
  (foreign-lambda void "rlUnloadShaderBuffer" unsigned-integer))
(define rl-update-shader-buffer
  (foreign-lambda
    void
    "rlUpdateShaderBuffer"
    unsigned-integer
    (c-pointer void)
    unsigned-integer
    unsigned-integer))
(define rl-bind-shader-buffer
  (foreign-lambda void "rlBindShaderBuffer" unsigned-integer unsigned-integer))
(define rl-read-shader-buffer
  (foreign-lambda
    void
    "rlReadShaderBuffer"
    unsigned-integer
    (c-pointer void)
    unsigned-integer
    unsigned-integer))
(define rl-copy-shader-buffer
  (foreign-lambda
    void
    "rlCopyShaderBuffer"
    unsigned-integer
    unsigned-integer
    unsigned-integer
    unsigned-integer
    unsigned-integer))
(define rl-get-shader-buffer-size
  (foreign-lambda unsigned-integer "rlGetShaderBufferSize" unsigned-integer))
(define rl-bind-image-texture
  (foreign-lambda
    void
    "rlBindImageTexture"
    unsigned-integer
    unsigned-integer
    integer
    bool))
(define rl-get-matrix-modelview (foreign-lambda matrix "rlGetMatrixModelview"))
(define rl-get-matrix-projection
  (foreign-lambda matrix "rlGetMatrixProjection"))
(define rl-get-matrix-transform (foreign-lambda matrix "rlGetMatrixTransform"))
(define rl-get-matrix-projection-stereo
  (foreign-lambda matrix "rlGetMatrixProjectionStereo" integer))
(define rl-get-matrix-view-offset-stereo
  (foreign-lambda matrix "rlGetMatrixViewOffsetStereo" integer))
(define rl-set-matrix-projection
  (foreign-lambda void "rlSetMatrixProjection" matrix))
(define rl-set-matrix-modelview
  (foreign-lambda void "rlSetMatrixModelview" matrix))
(define rl-set-matrix-projection-stereo
  (foreign-lambda void "rlSetMatrixProjectionStereo" matrix matrix))
(define rl-set-matrix-view-offset-stereo
  (foreign-lambda void "rlSetMatrixViewOffsetStereo" matrix matrix))
(define rl-load-draw-cube (foreign-lambda void "rlLoadDrawCube"))
(define rl-load-draw-quad (foreign-lambda void "rlLoadDrawQuad"))
