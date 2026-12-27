(module raygui *
  (import scheme)
  (import chicken.foreign)
  (import chicken.base)
  (import chicken.locative)
  (import srfi-4)
  (foreign-declare "#define BUILD_LIBTYPE_SHARED")
  (foreign-declare "#define RAYGUI_IMPLEMENTATION")
  (foreign-declare "#include \"headers/raygui.h\"")

  (include "generated/raygui-bindings.scm")
  )
