(module rlgl *
  (import scheme)
  (import chicken.foreign)
  (import chicken.base)
  (import srfi-4)
  (foreign-declare "#define BUILD_LIBTYPE_SHARED")
  (foreign-declare "#include <rlgl.h>")

  (define rl-vertex-buffer-vbo-id
    (foreign-lambda* (c-pointer unsigned-int)
      (((c-pointer (struct "rlVertexBuffer")) s))
      "return(s->vboId);"))

  (include "generated/rlgl-constants.scm")
  (include "generated/rlgl-general.scm")
  )
