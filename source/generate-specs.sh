"$RLPARSER_BIN" --input ../headers/raylib.h  --output ../specs/raylib_api.sexpr  --format SEXPR
"$RLPARSER_BIN" --input ../headers/raymath.h --output ../specs/raymath_api.sexpr --format SEXPR --define RMAPI
"$RLPARSER_BIN" --input ../headers/rlgl.h    --output ../specs/rlgl_api.sexpr    --format SEXPR --define RLAPI --truncate "(RLGL_IMPLEMENTATION)"
"$RLPARSER_BIN" --input ../headers/rcamera.h --output ../specs/rcamera_api.sexpr --format SEXPR --define RLAPI
"$RLPARSER_BIN" --input ../headers/raygui.h  --output ../specs/raygui_api.sexpr  --format SEXPR --define RAYGUIAPI --truncate "(RAYGUI_IMPLEMENTATION)"
