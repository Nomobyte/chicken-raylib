(module raymath *
  (import scheme)
  (import chicken.foreign)
  (import chicken.locative)
  (import chicken.base)
  (import srfi-4)
  (foreign-declare "#define BUILD_LIBTYPE_SHARED")
  (foreign-declare "#include <raymath.h>")

  (include "generated/raymath-bindings.scm")
  )
