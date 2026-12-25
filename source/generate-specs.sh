"$RLPARSER_BIN" --input ../headers/raylib.h  --output ../specs/raylib_api.sexpr  -f SEXPR
"$RLPARSER_BIN" --input ../headers/raymath.h --output ../specs/raymath_api.sexpr -f SEXPR -d RMAPI
"$RLPARSER_BIN" --input ../headers/rlgl.h    --output ../specs/rlgl_api.sexpr    -f SEXPR -d RLAPI
"$RLPARSER_BIN" --input ../headers/rcamera.h --output ../specs/rcamera_api.sexpr -f SEXPR -d RLAPI
"$RLPARSER_BIN" --input ../headers/raygui.h  --output ../specs/raygui_api.sexpr  -f SEXPR -d RAYGUIAPI
