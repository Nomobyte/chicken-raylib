(define-foreign-type quaternion vector4)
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
      (lambda (vector4) (f32vector-ref vector4 0))
      (lambda (vector4 x) (f32vector-set! vector4 0 x))))
  (define vector4-y
    (getter-with-setter
      (lambda (vector4) (f32vector-ref vector4 1))
      (lambda (vector4 y) (f32vector-set! vector4 1 y))))
  (define vector4-z
    (getter-with-setter
      (lambda (vector4) (f32vector-ref vector4 2))
      (lambda (vector4 z) (f32vector-set! vector4 2 z))))
  (define vector4-w
    (getter-with-setter
      (lambda (vector4) (f32vector-ref vector4 3))
      (lambda (vector4 w) (f32vector-set! vector4 3 w)))))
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
  (define-foreign-type |3| (struct ("float3")))
  (define make-3
    (foreign-lambda*
      |3|
      ((f32vector v))
      "float3 _tmp = { 0 };memcpy(_tmp.v, v, sizeof(_tmp.v));\nC_return(_tmp);"))
  (define |3-v|
    (getter-with-setter
      (foreign-lambda* (c-pointer float) ((|3| _tmp)) "\nC_return(_tmp.v);")
      (foreign-lambda*
        void
        ((|3| _tmp) (f32vector _value))
        "memcpy(_tmp.v, _value, sizeof(_tmp.v));"))))
(begin
  (define-foreign-type |16| (struct ("float16")))
  (define make-16
    (foreign-lambda*
      |16|
      ((f32vector v))
      "float16 _tmp = { 0 };memcpy(_tmp.v, v, sizeof(_tmp.v));\nC_return(_tmp);"))
  (define |16-v|
    (getter-with-setter
      (foreign-lambda* (c-pointer float) ((|16| _tmp)) "\nC_return(_tmp.v);")
      (foreign-lambda*
        void
        ((|16| _tmp) (f32vector _value))
        "memcpy(_tmp.v, _value, sizeof(_tmp.v));"))))
(define clamp (foreign-lambda float "Clamp" float float float))
(define lerp (foreign-lambda float "Lerp" float float float))
(define normalize (foreign-lambda float "Normalize" float float float))
(define remap (foreign-lambda float "Remap" float float float float float))
(define wrap (foreign-lambda float "Wrap" float float float))
(define float-equals (foreign-lambda integer "FloatEquals" float float))
(define vector2-zero (foreign-lambda vector2 "Vector2Zero"))
(define vector2-one (foreign-lambda vector2 "Vector2One"))
(define vector2-add (foreign-lambda vector2 "Vector2Add" vector2 vector2))
(define vector2-add-value
  (foreign-lambda vector2 "Vector2AddValue" vector2 float))
(define vector2-subtract
  (foreign-lambda vector2 "Vector2Subtract" vector2 vector2))
(define vector2-subtract-value
  (foreign-lambda vector2 "Vector2SubtractValue" vector2 float))
(define vector2-length (foreign-lambda float "Vector2Length" vector2))
(define vector2-length-sqr (foreign-lambda float "Vector2LengthSqr" vector2))
(define vector2-dot-product
  (foreign-lambda float "Vector2DotProduct" vector2 vector2))
(define vector2-cross-product
  (foreign-lambda float "Vector2CrossProduct" vector2 vector2))
(define vector2-distance
  (foreign-lambda float "Vector2Distance" vector2 vector2))
(define vector2-distance-sqr
  (foreign-lambda float "Vector2DistanceSqr" vector2 vector2))
(define vector2-angle (foreign-lambda float "Vector2Angle" vector2 vector2))
(define vector2-line-angle
  (foreign-lambda float "Vector2LineAngle" vector2 vector2))
(define vector2-scale (foreign-lambda vector2 "Vector2Scale" vector2 float))
(define vector2-multiply
  (foreign-lambda vector2 "Vector2Multiply" vector2 vector2))
(define vector2-negate (foreign-lambda vector2 "Vector2Negate" vector2))
(define vector2-divide
  (foreign-lambda vector2 "Vector2Divide" vector2 vector2))
(define vector2-normalize (foreign-lambda vector2 "Vector2Normalize" vector2))
(define vector2-transform
  (foreign-lambda vector2 "Vector2Transform" vector2 matrix))
(define vector2-lerp
  (foreign-lambda vector2 "Vector2Lerp" vector2 vector2 float))
(define vector2-reflect
  (foreign-lambda vector2 "Vector2Reflect" vector2 vector2))
(define vector2-min (foreign-lambda vector2 "Vector2Min" vector2 vector2))
(define vector2-max (foreign-lambda vector2 "Vector2Max" vector2 vector2))
(define vector2-rotate (foreign-lambda vector2 "Vector2Rotate" vector2 float))
(define vector2-move-towards
  (foreign-lambda vector2 "Vector2MoveTowards" vector2 vector2 float))
(define vector2-invert (foreign-lambda vector2 "Vector2Invert" vector2))
(define vector2-clamp
  (foreign-lambda vector2 "Vector2Clamp" vector2 vector2 vector2))
(define vector2-clamp-value
  (foreign-lambda vector2 "Vector2ClampValue" vector2 float float))
(define vector2-equals
  (foreign-lambda integer "Vector2Equals" vector2 vector2))
(define vector2-refract
  (foreign-lambda vector2 "Vector2Refract" vector2 vector2 float))
(define vector3-zero (foreign-lambda vector3 "Vector3Zero"))
(define vector3-one (foreign-lambda vector3 "Vector3One"))
(define vector3-add (foreign-lambda vector3 "Vector3Add" vector3 vector3))
(define vector3-add-value
  (foreign-lambda vector3 "Vector3AddValue" vector3 float))
(define vector3-subtract
  (foreign-lambda vector3 "Vector3Subtract" vector3 vector3))
(define vector3-subtract-value
  (foreign-lambda vector3 "Vector3SubtractValue" vector3 float))
(define vector3-scale (foreign-lambda vector3 "Vector3Scale" vector3 float))
(define vector3-multiply
  (foreign-lambda vector3 "Vector3Multiply" vector3 vector3))
(define vector3-cross-product
  (foreign-lambda vector3 "Vector3CrossProduct" vector3 vector3))
(define vector3-perpendicular
  (foreign-lambda vector3 "Vector3Perpendicular" vector3))
(define vector3-length (foreign-lambda float "Vector3Length" vector3))
(define vector3-length-sqr (foreign-lambda float "Vector3LengthSqr" vector3))
(define vector3-dot-product
  (foreign-lambda float "Vector3DotProduct" vector3 vector3))
(define vector3-distance
  (foreign-lambda float "Vector3Distance" vector3 vector3))
(define vector3-distance-sqr
  (foreign-lambda float "Vector3DistanceSqr" vector3 vector3))
(define vector3-angle (foreign-lambda float "Vector3Angle" vector3 vector3))
(define vector3-negate (foreign-lambda vector3 "Vector3Negate" vector3))
(define vector3-divide
  (foreign-lambda vector3 "Vector3Divide" vector3 vector3))
(define vector3-normalize (foreign-lambda vector3 "Vector3Normalize" vector3))
(define vector3-project
  (foreign-lambda vector3 "Vector3Project" vector3 vector3))
(define vector3-reject
  (foreign-lambda vector3 "Vector3Reject" vector3 vector3))
(define vector3-ortho-normalize
  (foreign-lambda
    void
    "Vector3OrthoNormalize"
    (c-pointer (struct ("Vector3")))
    (c-pointer (struct ("Vector3")))))
(define vector3-transform
  (foreign-lambda vector3 "Vector3Transform" vector3 matrix))
(define vector3-rotate-by-quaternion
  (foreign-lambda vector3 "Vector3RotateByQuaternion" vector3 quaternion))
(define vector3-rotate-by-axis-angle
  (foreign-lambda vector3 "Vector3RotateByAxisAngle" vector3 vector3 float))
(define vector3-move-towards
  (foreign-lambda vector3 "Vector3MoveTowards" vector3 vector3 float))
(define vector3-lerp
  (foreign-lambda vector3 "Vector3Lerp" vector3 vector3 float))
(define vector3-cubic-hermite
  (foreign-lambda
    vector3
    "Vector3CubicHermite"
    vector3
    vector3
    vector3
    vector3
    float))
(define vector3-reflect
  (foreign-lambda vector3 "Vector3Reflect" vector3 vector3))
(define vector3-min (foreign-lambda vector3 "Vector3Min" vector3 vector3))
(define vector3-max (foreign-lambda vector3 "Vector3Max" vector3 vector3))
(define vector3-barycenter
  (foreign-lambda vector3 "Vector3Barycenter" vector3 vector3 vector3 vector3))
(define vector3-unproject
  (foreign-lambda vector3 "Vector3Unproject" vector3 matrix matrix))
(define vector3-to-v
  (foreign-lambda "UNHANDLED TYPE: float3" "Vector3ToFloatV" vector3))
(define vector3-invert (foreign-lambda vector3 "Vector3Invert" vector3))
(define vector3-clamp
  (foreign-lambda vector3 "Vector3Clamp" vector3 vector3 vector3))
(define vector3-clamp-value
  (foreign-lambda vector3 "Vector3ClampValue" vector3 float float))
(define vector3-equals
  (foreign-lambda integer "Vector3Equals" vector3 vector3))
(define vector3-refract
  (foreign-lambda vector3 "Vector3Refract" vector3 vector3 float))
(define vector4-zero (foreign-lambda vector4 "Vector4Zero"))
(define vector4-one (foreign-lambda vector4 "Vector4One"))
(define vector4-add (foreign-lambda vector4 "Vector4Add" vector4 vector4))
(define vector4-add-value
  (foreign-lambda vector4 "Vector4AddValue" vector4 float))
(define vector4-subtract
  (foreign-lambda vector4 "Vector4Subtract" vector4 vector4))
(define vector4-subtract-value
  (foreign-lambda vector4 "Vector4SubtractValue" vector4 float))
(define vector4-length (foreign-lambda float "Vector4Length" vector4))
(define vector4-length-sqr (foreign-lambda float "Vector4LengthSqr" vector4))
(define vector4-dot-product
  (foreign-lambda float "Vector4DotProduct" vector4 vector4))
(define vector4-distance
  (foreign-lambda float "Vector4Distance" vector4 vector4))
(define vector4-distance-sqr
  (foreign-lambda float "Vector4DistanceSqr" vector4 vector4))
(define vector4-scale (foreign-lambda vector4 "Vector4Scale" vector4 float))
(define vector4-multiply
  (foreign-lambda vector4 "Vector4Multiply" vector4 vector4))
(define vector4-negate (foreign-lambda vector4 "Vector4Negate" vector4))
(define vector4-divide
  (foreign-lambda vector4 "Vector4Divide" vector4 vector4))
(define vector4-normalize (foreign-lambda vector4 "Vector4Normalize" vector4))
(define vector4-min (foreign-lambda vector4 "Vector4Min" vector4 vector4))
(define vector4-max (foreign-lambda vector4 "Vector4Max" vector4 vector4))
(define vector4-lerp
  (foreign-lambda vector4 "Vector4Lerp" vector4 vector4 float))
(define vector4-move-towards
  (foreign-lambda vector4 "Vector4MoveTowards" vector4 vector4 float))
(define vector4-invert (foreign-lambda vector4 "Vector4Invert" vector4))
(define vector4-equals
  (foreign-lambda integer "Vector4Equals" vector4 vector4))
(define matrix-determinant (foreign-lambda float "MatrixDeterminant" matrix))
(define matrix-trace (foreign-lambda float "MatrixTrace" matrix))
(define matrix-transpose (foreign-lambda matrix "MatrixTranspose" matrix))
(define matrix-invert (foreign-lambda matrix "MatrixInvert" matrix))
(define matrix-identity (foreign-lambda matrix "MatrixIdentity"))
(define matrix-add (foreign-lambda matrix "MatrixAdd" matrix matrix))
(define matrix-subtract (foreign-lambda matrix "MatrixSubtract" matrix matrix))
(define matrix-multiply (foreign-lambda matrix "MatrixMultiply" matrix matrix))
(define matrix-multiply-value
  (foreign-lambda matrix "MatrixMultiplyValue" matrix float))
(define matrix-translate
  (foreign-lambda matrix "MatrixTranslate" float float float))
(define matrix-rotate (foreign-lambda matrix "MatrixRotate" vector3 float))
(define matrix-x (foreign-lambda matrix "MatrixRotateX" float))
(define matrix-y (foreign-lambda matrix "MatrixRotateY" float))
(define matrix-z (foreign-lambda matrix "MatrixRotateZ" float))
(define matrix-rotate-xyz (foreign-lambda matrix "MatrixRotateXYZ" vector3))
(define matrix-rotate-zyx (foreign-lambda matrix "MatrixRotateZYX" vector3))
(define matrix-scale (foreign-lambda matrix "MatrixScale" float float float))
(define matrix-frustum
  (foreign-lambda
    matrix
    "MatrixFrustum"
    double
    double
    double
    double
    double
    double))
(define matrix-perspective
  (foreign-lambda matrix "MatrixPerspective" double double double double))
(define matrix-ortho
  (foreign-lambda
    matrix
    "MatrixOrtho"
    double
    double
    double
    double
    double
    double))
(define matrix-look-at
  (foreign-lambda matrix "MatrixLookAt" vector3 vector3 vector3))
(define matrix-to-v
  (foreign-lambda "UNHANDLED TYPE: float16" "MatrixToFloatV" matrix))
(define quaternion-add
  (foreign-lambda quaternion "QuaternionAdd" quaternion quaternion))
(define quaternion-add-value
  (foreign-lambda quaternion "QuaternionAddValue" quaternion float))
(define quaternion-subtract
  (foreign-lambda quaternion "QuaternionSubtract" quaternion quaternion))
(define quaternion-subtract-value
  (foreign-lambda quaternion "QuaternionSubtractValue" quaternion float))
(define quaternion-identity (foreign-lambda quaternion "QuaternionIdentity"))
(define quaternion-length (foreign-lambda float "QuaternionLength" quaternion))
(define quaternion-normalize
  (foreign-lambda quaternion "QuaternionNormalize" quaternion))
(define quaternion-invert
  (foreign-lambda quaternion "QuaternionInvert" quaternion))
(define quaternion-multiply
  (foreign-lambda quaternion "QuaternionMultiply" quaternion quaternion))
(define quaternion-scale
  (foreign-lambda quaternion "QuaternionScale" quaternion float))
(define quaternion-divide
  (foreign-lambda quaternion "QuaternionDivide" quaternion quaternion))
(define quaternion-lerp
  (foreign-lambda quaternion "QuaternionLerp" quaternion quaternion float))
(define quaternion-nlerp
  (foreign-lambda quaternion "QuaternionNlerp" quaternion quaternion float))
(define quaternion-slerp
  (foreign-lambda quaternion "QuaternionSlerp" quaternion quaternion float))
(define quaternion-cubic-hermite-spline
  (foreign-lambda
    quaternion
    "QuaternionCubicHermiteSpline"
    quaternion
    quaternion
    quaternion
    quaternion
    float))
(define quaternion-from-vector3-to-vector3
  (foreign-lambda quaternion "QuaternionFromVector3ToVector3" vector3 vector3))
(define quaternion-from-matrix
  (foreign-lambda quaternion "QuaternionFromMatrix" matrix))
(define quaternion-to-matrix
  (foreign-lambda matrix "QuaternionToMatrix" quaternion))
(define quaternion-from-axis-angle
  (foreign-lambda quaternion "QuaternionFromAxisAngle" vector3 float))
(define quaternion-to-axis-angle
  (foreign-lambda
    void
    "QuaternionToAxisAngle"
    quaternion
    (c-pointer (struct ("Vector3")))
    f32vector))
(define quaternion-from-euler
  (foreign-lambda quaternion "QuaternionFromEuler" float float float))
(define quaternion-to-euler
  (foreign-lambda vector3 "QuaternionToEuler" quaternion))
(define quaternion-transform
  (foreign-lambda quaternion "QuaternionTransform" quaternion matrix))
(define quaternion-equals
  (foreign-lambda integer "QuaternionEquals" quaternion quaternion))
(define matrix-compose
  (foreign-lambda matrix "MatrixCompose" vector3 quaternion vector3))
(define matrix-decompose
  (foreign-lambda
    void
    "MatrixDecompose"
    matrix
    (c-pointer (struct ("Vector3")))
    (c-pointer (struct ("Quaternion")))
    (c-pointer (struct ("Vector3")))))
