(define make-vector2
  (foreign-lambda*
    (c-pointer (struct "Vector2"))
    ()
    "struct Vector2 *tmp_ =  (struct Vector2 *)C_malloc(sizeof(struct Vector2));\nreturn(tmp_);;\n"))
(define make-vector3
  (foreign-lambda*
    (c-pointer (struct "Vector3"))
    ()
    "struct Vector3 *tmp_ =  (struct Vector3 *)C_malloc(sizeof(struct Vector3));\nreturn(tmp_);;\n"))
(define make-vector4
  (foreign-lambda*
    (c-pointer (struct "Vector4"))
    ()
    "struct Vector4 *tmp_ =  (struct Vector4 *)C_malloc(sizeof(struct Vector4));\nreturn(tmp_);;\n"))
(define make-matrix
  (foreign-lambda*
    (c-pointer (struct "Matrix"))
    ()
    "struct Matrix *tmp_ =  (struct Matrix *)C_malloc(sizeof(struct Matrix));\nreturn(tmp_);;\n"))
(begin
  (define clamp
    (foreign-lambda*
      float
      ((float a0) (float a1) (float a2))
      "return(Clamp(a0 , a1 , a2));")))
(begin
  (define lerp
    (foreign-lambda*
      float
      ((float a0) (float a1) (float a2))
      "return(Lerp(a0 , a1 , a2));")))
(begin
  (define normalize
    (foreign-lambda*
      float
      ((float a0) (float a1) (float a2))
      "return(Normalize(a0 , a1 , a2));")))
(begin
  (define remap
    (foreign-lambda*
      float
      ((float a0) (float a1) (float a2) (float a3) (float a4))
      "return(Remap(a0 , a1 , a2 , a3 , a4));")))
(begin
  (define wrap
    (foreign-lambda*
      float
      ((float a0) (float a1) (float a2))
      "return(Wrap(a0 , a1 , a2));")))
(begin
  (define float-equals
    (foreign-lambda*
      integer
      ((float a0) (float a1))
      "return(FloatEquals(a0 , a1));")))
(begin
  (define vector2zero
    (lambda ()
      (let ((out (make-f32vector 2)))
        ((foreign-lambda*
           void
           ((f32vector out))
           "*((Vector2*)out) = Vector2Zero();\n")
         out)
        out))))
(begin
  (define vector2one
    (lambda ()
      (let ((out (make-f32vector 2)))
        ((foreign-lambda*
           void
           ((f32vector out))
           "*((Vector2*)out) = Vector2One();\n")
         out)
        out))))
(begin
  (define vector2add
    (lambda (a0 a1)
      (let ((out (make-f32vector 2)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1))
           "*((Vector2*)out) = Vector2Add(*((Vector2*)a0) , *((Vector2*)a1));\n")
         out
         a0
         a1)
        out))))
(begin
  (define vector2add-value
    (lambda (a0 a1)
      (let ((out (make-f32vector 2)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (float a1))
           "*((Vector2*)out) = Vector2AddValue(*((Vector2*)a0) , a1);\n")
         out
         a0
         a1)
        out))))
(begin
  (define vector2subtract
    (lambda (a0 a1)
      (let ((out (make-f32vector 2)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1))
           "*((Vector2*)out) = Vector2Subtract(*((Vector2*)a0) , *((Vector2*)a1));\n")
         out
         a0
         a1)
        out))))
(begin
  (define vector2subtract-value
    (lambda (a0 a1)
      (let ((out (make-f32vector 2)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (float a1))
           "*((Vector2*)out) = Vector2SubtractValue(*((Vector2*)a0) , a1);\n")
         out
         a0
         a1)
        out))))
(begin
  (define vector2length
    (foreign-lambda*
      float
      ((f32vector a0))
      "return(Vector2Length(*((Vector2*)a0)));")))
(begin
  (define vector2length-sqr
    (foreign-lambda*
      float
      ((f32vector a0))
      "return(Vector2LengthSqr(*((Vector2*)a0)));")))
(begin
  (define vector2dot-product
    (foreign-lambda*
      float
      ((f32vector a0) (f32vector a1))
      "return(Vector2DotProduct(*((Vector2*)a0) , *((Vector2*)a1)));")))
(begin
  (define vector2cross-product
    (foreign-lambda*
      float
      ((f32vector a0) (f32vector a1))
      "return(Vector2CrossProduct(*((Vector2*)a0) , *((Vector2*)a1)));")))
(begin
  (define vector2distance
    (foreign-lambda*
      float
      ((f32vector a0) (f32vector a1))
      "return(Vector2Distance(*((Vector2*)a0) , *((Vector2*)a1)));")))
(begin
  (define vector2distance-sqr
    (foreign-lambda*
      float
      ((f32vector a0) (f32vector a1))
      "return(Vector2DistanceSqr(*((Vector2*)a0) , *((Vector2*)a1)));")))
(begin
  (define vector2angle
    (foreign-lambda*
      float
      ((f32vector a0) (f32vector a1))
      "return(Vector2Angle(*((Vector2*)a0) , *((Vector2*)a1)));")))
(begin
  (define vector2line-angle
    (foreign-lambda*
      float
      ((f32vector a0) (f32vector a1))
      "return(Vector2LineAngle(*((Vector2*)a0) , *((Vector2*)a1)));")))
(begin
  (define vector2scale
    (lambda (a0 a1)
      (let ((out (make-f32vector 2)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (float a1))
           "*((Vector2*)out) = Vector2Scale(*((Vector2*)a0) , a1);\n")
         out
         a0
         a1)
        out))))
(begin
  (define vector2multiply
    (lambda (a0 a1)
      (let ((out (make-f32vector 2)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1))
           "*((Vector2*)out) = Vector2Multiply(*((Vector2*)a0) , *((Vector2*)a1));\n")
         out
         a0
         a1)
        out))))
(begin
  (define vector2negate
    (lambda (a0)
      (let ((out (make-f32vector 2)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0))
           "*((Vector2*)out) = Vector2Negate(*((Vector2*)a0));\n")
         out
         a0)
        out))))
(begin
  (define vector2divide
    (lambda (a0 a1)
      (let ((out (make-f32vector 2)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1))
           "*((Vector2*)out) = Vector2Divide(*((Vector2*)a0) , *((Vector2*)a1));\n")
         out
         a0
         a1)
        out))))
(begin
  (define vector2normalize
    (lambda (a0)
      (let ((out (make-f32vector 2)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0))
           "*((Vector2*)out) = Vector2Normalize(*((Vector2*)a0));\n")
         out
         a0)
        out))))
(begin
  (define vector2transform
    (lambda (a0 a1)
      (let ((out (make-f32vector 2)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1))
           "*((Vector2*)out) = Vector2Transform(*((Vector2*)a0) , *((Matrix*)a1));\n")
         out
         a0
         a1)
        out))))
(begin
  (define vector2lerp
    (lambda (a0 a1 a2)
      (let ((out (make-f32vector 2)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1) (float a2))
           "*((Vector2*)out) = Vector2Lerp(*((Vector2*)a0) , *((Vector2*)a1) , a2);\n")
         out
         a0
         a1
         a2)
        out))))
(begin
  (define vector2reflect
    (lambda (a0 a1)
      (let ((out (make-f32vector 2)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1))
           "*((Vector2*)out) = Vector2Reflect(*((Vector2*)a0) , *((Vector2*)a1));\n")
         out
         a0
         a1)
        out))))
(begin
  (define vector2min
    (lambda (a0 a1)
      (let ((out (make-f32vector 2)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1))
           "*((Vector2*)out) = Vector2Min(*((Vector2*)a0) , *((Vector2*)a1));\n")
         out
         a0
         a1)
        out))))
(begin
  (define vector2max
    (lambda (a0 a1)
      (let ((out (make-f32vector 2)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1))
           "*((Vector2*)out) = Vector2Max(*((Vector2*)a0) , *((Vector2*)a1));\n")
         out
         a0
         a1)
        out))))
(begin
  (define vector2rotate
    (lambda (a0 a1)
      (let ((out (make-f32vector 2)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (float a1))
           "*((Vector2*)out) = Vector2Rotate(*((Vector2*)a0) , a1);\n")
         out
         a0
         a1)
        out))))
(begin
  (define vector2move-towards
    (lambda (a0 a1 a2)
      (let ((out (make-f32vector 2)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1) (float a2))
           "*((Vector2*)out) = Vector2MoveTowards(*((Vector2*)a0) , *((Vector2*)a1) , a2);\n")
         out
         a0
         a1
         a2)
        out))))
(begin
  (define vector2invert
    (lambda (a0)
      (let ((out (make-f32vector 2)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0))
           "*((Vector2*)out) = Vector2Invert(*((Vector2*)a0));\n")
         out
         a0)
        out))))
(begin
  (define vector2clamp
    (lambda (a0 a1 a2)
      (let ((out (make-f32vector 2)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1) (f32vector a2))
           "*((Vector2*)out) = Vector2Clamp(*((Vector2*)a0) , *((Vector2*)a1) , *((Vector2*)a2));\n")
         out
         a0
         a1
         a2)
        out))))
(begin
  (define vector2clamp-value
    (lambda (a0 a1 a2)
      (let ((out (make-f32vector 2)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (float a1) (float a2))
           "*((Vector2*)out) = Vector2ClampValue(*((Vector2*)a0) , a1 , a2);\n")
         out
         a0
         a1
         a2)
        out))))
(begin
  (define vector2equals
    (foreign-lambda*
      integer
      ((f32vector a0) (f32vector a1))
      "return(Vector2Equals(*((Vector2*)a0) , *((Vector2*)a1)));")))
(begin
  (define vector2refract
    (lambda (a0 a1 a2)
      (let ((out (make-f32vector 2)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1) (float a2))
           "*((Vector2*)out) = Vector2Refract(*((Vector2*)a0) , *((Vector2*)a1) , a2);\n")
         out
         a0
         a1
         a2)
        out))))
(begin
  (define vector3zero
    (lambda ()
      (let ((out (make-f32vector 3)))
        ((foreign-lambda*
           void
           ((f32vector out))
           "*((Vector3*)out) = Vector3Zero();\n")
         out)
        out))))
(begin
  (define vector3one
    (lambda ()
      (let ((out (make-f32vector 3)))
        ((foreign-lambda*
           void
           ((f32vector out))
           "*((Vector3*)out) = Vector3One();\n")
         out)
        out))))
(begin
  (define vector3add
    (lambda (a0 a1)
      (let ((out (make-f32vector 3)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1))
           "*((Vector3*)out) = Vector3Add(*((Vector3*)a0) , *((Vector3*)a1));\n")
         out
         a0
         a1)
        out))))
(begin
  (define vector3add-value
    (lambda (a0 a1)
      (let ((out (make-f32vector 3)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (float a1))
           "*((Vector3*)out) = Vector3AddValue(*((Vector3*)a0) , a1);\n")
         out
         a0
         a1)
        out))))
(begin
  (define vector3subtract
    (lambda (a0 a1)
      (let ((out (make-f32vector 3)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1))
           "*((Vector3*)out) = Vector3Subtract(*((Vector3*)a0) , *((Vector3*)a1));\n")
         out
         a0
         a1)
        out))))
(begin
  (define vector3subtract-value
    (lambda (a0 a1)
      (let ((out (make-f32vector 3)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (float a1))
           "*((Vector3*)out) = Vector3SubtractValue(*((Vector3*)a0) , a1);\n")
         out
         a0
         a1)
        out))))
(begin
  (define vector3scale
    (lambda (a0 a1)
      (let ((out (make-f32vector 3)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (float a1))
           "*((Vector3*)out) = Vector3Scale(*((Vector3*)a0) , a1);\n")
         out
         a0
         a1)
        out))))
(begin
  (define vector3multiply
    (lambda (a0 a1)
      (let ((out (make-f32vector 3)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1))
           "*((Vector3*)out) = Vector3Multiply(*((Vector3*)a0) , *((Vector3*)a1));\n")
         out
         a0
         a1)
        out))))
(begin
  (define vector3cross-product
    (lambda (a0 a1)
      (let ((out (make-f32vector 3)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1))
           "*((Vector3*)out) = Vector3CrossProduct(*((Vector3*)a0) , *((Vector3*)a1));\n")
         out
         a0
         a1)
        out))))
(begin
  (define vector3perpendicular
    (lambda (a0)
      (let ((out (make-f32vector 3)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0))
           "*((Vector3*)out) = Vector3Perpendicular(*((Vector3*)a0));\n")
         out
         a0)
        out))))
(begin
  (define vector3length
    (foreign-lambda*
      float
      ((f32vector a0))
      "return(Vector3Length(*((Vector3*)a0)));")))
(begin
  (define vector3length-sqr
    (foreign-lambda*
      float
      ((f32vector a0))
      "return(Vector3LengthSqr(*((Vector3*)a0)));")))
(begin
  (define vector3dot-product
    (foreign-lambda*
      float
      ((f32vector a0) (f32vector a1))
      "return(Vector3DotProduct(*((Vector3*)a0) , *((Vector3*)a1)));")))
(begin
  (define vector3distance
    (foreign-lambda*
      float
      ((f32vector a0) (f32vector a1))
      "return(Vector3Distance(*((Vector3*)a0) , *((Vector3*)a1)));")))
(begin
  (define vector3distance-sqr
    (foreign-lambda*
      float
      ((f32vector a0) (f32vector a1))
      "return(Vector3DistanceSqr(*((Vector3*)a0) , *((Vector3*)a1)));")))
(begin
  (define vector3angle
    (foreign-lambda*
      float
      ((f32vector a0) (f32vector a1))
      "return(Vector3Angle(*((Vector3*)a0) , *((Vector3*)a1)));")))
(begin
  (define vector3negate
    (lambda (a0)
      (let ((out (make-f32vector 3)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0))
           "*((Vector3*)out) = Vector3Negate(*((Vector3*)a0));\n")
         out
         a0)
        out))))
(begin
  (define vector3divide
    (lambda (a0 a1)
      (let ((out (make-f32vector 3)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1))
           "*((Vector3*)out) = Vector3Divide(*((Vector3*)a0) , *((Vector3*)a1));\n")
         out
         a0
         a1)
        out))))
(begin
  (define vector3normalize
    (lambda (a0)
      (let ((out (make-f32vector 3)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0))
           "*((Vector3*)out) = Vector3Normalize(*((Vector3*)a0));\n")
         out
         a0)
        out))))
(begin
  (define vector3project
    (lambda (a0 a1)
      (let ((out (make-f32vector 3)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1))
           "*((Vector3*)out) = Vector3Project(*((Vector3*)a0) , *((Vector3*)a1));\n")
         out
         a0
         a1)
        out))))
(begin
  (define vector3reject
    (lambda (a0 a1)
      (let ((out (make-f32vector 3)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1))
           "*((Vector3*)out) = Vector3Reject(*((Vector3*)a0) , *((Vector3*)a1));\n")
         out
         a0
         a1)
        out))))
(begin
  (define vector3ortho-normalize
    (foreign-lambda*
      void
      (((c-pointer (struct "Vector3")) a0) ((c-pointer (struct "Vector3")) a1))
      "Vector3OrthoNormalize(a0 , a1);")))
(begin
  (define vector3transform
    (lambda (a0 a1)
      (let ((out (make-f32vector 3)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1))
           "*((Vector3*)out) = Vector3Transform(*((Vector3*)a0) , *((Matrix*)a1));\n")
         out
         a0
         a1)
        out))))
(begin
  (define vector3rotate-by-quaternion
    (lambda (a0 a1)
      (let ((out (make-f32vector 3)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1))
           "*((Vector3*)out) = Vector3RotateByQuaternion(*((Vector3*)a0) , *((Vector4*)a1));\n")
         out
         a0
         a1)
        out))))
(begin
  (define vector3rotate-by-axis-angle
    (lambda (a0 a1 a2)
      (let ((out (make-f32vector 3)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1) (float a2))
           "*((Vector3*)out) = Vector3RotateByAxisAngle(*((Vector3*)a0) , *((Vector3*)a1) , a2);\n")
         out
         a0
         a1
         a2)
        out))))
(begin
  (define vector3move-towards
    (lambda (a0 a1 a2)
      (let ((out (make-f32vector 3)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1) (float a2))
           "*((Vector3*)out) = Vector3MoveTowards(*((Vector3*)a0) , *((Vector3*)a1) , a2);\n")
         out
         a0
         a1
         a2)
        out))))
(begin
  (define vector3lerp
    (lambda (a0 a1 a2)
      (let ((out (make-f32vector 3)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1) (float a2))
           "*((Vector3*)out) = Vector3Lerp(*((Vector3*)a0) , *((Vector3*)a1) , a2);\n")
         out
         a0
         a1
         a2)
        out))))
(begin
  (define vector3cubic-hermite
    (lambda (a0 a1 a2 a3 a4)
      (let ((out (make-f32vector 3)))
        ((foreign-lambda*
           void
           ((f32vector out)
            (f32vector a0)
            (f32vector a1)
            (f32vector a2)
            (f32vector a3)
            (float a4))
           "*((Vector3*)out) = Vector3CubicHermite(*((Vector3*)a0) , *((Vector3*)a1) , *((Vector3*)a2) , *((Vector3*)a3) , a4);\n")
         out
         a0
         a1
         a2
         a3
         a4)
        out))))
(begin
  (define vector3reflect
    (lambda (a0 a1)
      (let ((out (make-f32vector 3)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1))
           "*((Vector3*)out) = Vector3Reflect(*((Vector3*)a0) , *((Vector3*)a1));\n")
         out
         a0
         a1)
        out))))
(begin
  (define vector3min
    (lambda (a0 a1)
      (let ((out (make-f32vector 3)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1))
           "*((Vector3*)out) = Vector3Min(*((Vector3*)a0) , *((Vector3*)a1));\n")
         out
         a0
         a1)
        out))))
(begin
  (define vector3max
    (lambda (a0 a1)
      (let ((out (make-f32vector 3)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1))
           "*((Vector3*)out) = Vector3Max(*((Vector3*)a0) , *((Vector3*)a1));\n")
         out
         a0
         a1)
        out))))
(begin
  (define vector3barycenter
    (lambda (a0 a1 a2 a3)
      (let ((out (make-f32vector 3)))
        ((foreign-lambda*
           void
           ((f32vector out)
            (f32vector a0)
            (f32vector a1)
            (f32vector a2)
            (f32vector a3))
           "*((Vector3*)out) = Vector3Barycenter(*((Vector3*)a0) , *((Vector3*)a1) , *((Vector3*)a2) , *((Vector3*)a3));\n")
         out
         a0
         a1
         a2
         a3)
        out))))
(begin
  (define vector3unproject
    (lambda (a0 a1 a2)
      (let ((out (make-f32vector 3)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1) (f32vector a2))
           "*((Vector3*)out) = Vector3Unproject(*((Vector3*)a0) , *((Matrix*)a1) , *((Matrix*)a2));\n")
         out
         a0
         a1
         a2)
        out))))
(begin
  (define vector3invert
    (lambda (a0)
      (let ((out (make-f32vector 3)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0))
           "*((Vector3*)out) = Vector3Invert(*((Vector3*)a0));\n")
         out
         a0)
        out))))
(begin
  (define vector3clamp
    (lambda (a0 a1 a2)
      (let ((out (make-f32vector 3)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1) (f32vector a2))
           "*((Vector3*)out) = Vector3Clamp(*((Vector3*)a0) , *((Vector3*)a1) , *((Vector3*)a2));\n")
         out
         a0
         a1
         a2)
        out))))
(begin
  (define vector3clamp-value
    (lambda (a0 a1 a2)
      (let ((out (make-f32vector 3)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (float a1) (float a2))
           "*((Vector3*)out) = Vector3ClampValue(*((Vector3*)a0) , a1 , a2);\n")
         out
         a0
         a1
         a2)
        out))))
(begin
  (define vector3equals
    (foreign-lambda*
      integer
      ((f32vector a0) (f32vector a1))
      "return(Vector3Equals(*((Vector3*)a0) , *((Vector3*)a1)));")))
(begin
  (define vector3refract
    (lambda (a0 a1 a2)
      (let ((out (make-f32vector 3)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1) (float a2))
           "*((Vector3*)out) = Vector3Refract(*((Vector3*)a0) , *((Vector3*)a1) , a2);\n")
         out
         a0
         a1
         a2)
        out))))
(begin
  (define vector4zero
    (lambda ()
      (let ((out (make-f32vector 4)))
        ((foreign-lambda*
           void
           ((f32vector out))
           "*((Vector4*)out) = Vector4Zero();\n")
         out)
        out))))
(begin
  (define vector4one
    (lambda ()
      (let ((out (make-f32vector 4)))
        ((foreign-lambda*
           void
           ((f32vector out))
           "*((Vector4*)out) = Vector4One();\n")
         out)
        out))))
(begin
  (define vector4add
    (lambda (a0 a1)
      (let ((out (make-f32vector 4)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1))
           "*((Vector4*)out) = Vector4Add(*((Vector4*)a0) , *((Vector4*)a1));\n")
         out
         a0
         a1)
        out))))
(begin
  (define vector4add-value
    (lambda (a0 a1)
      (let ((out (make-f32vector 4)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (float a1))
           "*((Vector4*)out) = Vector4AddValue(*((Vector4*)a0) , a1);\n")
         out
         a0
         a1)
        out))))
(begin
  (define vector4subtract
    (lambda (a0 a1)
      (let ((out (make-f32vector 4)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1))
           "*((Vector4*)out) = Vector4Subtract(*((Vector4*)a0) , *((Vector4*)a1));\n")
         out
         a0
         a1)
        out))))
(begin
  (define vector4subtract-value
    (lambda (a0 a1)
      (let ((out (make-f32vector 4)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (float a1))
           "*((Vector4*)out) = Vector4SubtractValue(*((Vector4*)a0) , a1);\n")
         out
         a0
         a1)
        out))))
(begin
  (define vector4length
    (foreign-lambda*
      float
      ((f32vector a0))
      "return(Vector4Length(*((Vector4*)a0)));")))
(begin
  (define vector4length-sqr
    (foreign-lambda*
      float
      ((f32vector a0))
      "return(Vector4LengthSqr(*((Vector4*)a0)));")))
(begin
  (define vector4dot-product
    (foreign-lambda*
      float
      ((f32vector a0) (f32vector a1))
      "return(Vector4DotProduct(*((Vector4*)a0) , *((Vector4*)a1)));")))
(begin
  (define vector4distance
    (foreign-lambda*
      float
      ((f32vector a0) (f32vector a1))
      "return(Vector4Distance(*((Vector4*)a0) , *((Vector4*)a1)));")))
(begin
  (define vector4distance-sqr
    (foreign-lambda*
      float
      ((f32vector a0) (f32vector a1))
      "return(Vector4DistanceSqr(*((Vector4*)a0) , *((Vector4*)a1)));")))
(begin
  (define vector4scale
    (lambda (a0 a1)
      (let ((out (make-f32vector 4)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (float a1))
           "*((Vector4*)out) = Vector4Scale(*((Vector4*)a0) , a1);\n")
         out
         a0
         a1)
        out))))
(begin
  (define vector4multiply
    (lambda (a0 a1)
      (let ((out (make-f32vector 4)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1))
           "*((Vector4*)out) = Vector4Multiply(*((Vector4*)a0) , *((Vector4*)a1));\n")
         out
         a0
         a1)
        out))))
(begin
  (define vector4negate
    (lambda (a0)
      (let ((out (make-f32vector 4)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0))
           "*((Vector4*)out) = Vector4Negate(*((Vector4*)a0));\n")
         out
         a0)
        out))))
(begin
  (define vector4divide
    (lambda (a0 a1)
      (let ((out (make-f32vector 4)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1))
           "*((Vector4*)out) = Vector4Divide(*((Vector4*)a0) , *((Vector4*)a1));\n")
         out
         a0
         a1)
        out))))
(begin
  (define vector4normalize
    (lambda (a0)
      (let ((out (make-f32vector 4)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0))
           "*((Vector4*)out) = Vector4Normalize(*((Vector4*)a0));\n")
         out
         a0)
        out))))
(begin
  (define vector4min
    (lambda (a0 a1)
      (let ((out (make-f32vector 4)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1))
           "*((Vector4*)out) = Vector4Min(*((Vector4*)a0) , *((Vector4*)a1));\n")
         out
         a0
         a1)
        out))))
(begin
  (define vector4max
    (lambda (a0 a1)
      (let ((out (make-f32vector 4)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1))
           "*((Vector4*)out) = Vector4Max(*((Vector4*)a0) , *((Vector4*)a1));\n")
         out
         a0
         a1)
        out))))
(begin
  (define vector4lerp
    (lambda (a0 a1 a2)
      (let ((out (make-f32vector 4)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1) (float a2))
           "*((Vector4*)out) = Vector4Lerp(*((Vector4*)a0) , *((Vector4*)a1) , a2);\n")
         out
         a0
         a1
         a2)
        out))))
(begin
  (define vector4move-towards
    (lambda (a0 a1 a2)
      (let ((out (make-f32vector 4)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1) (float a2))
           "*((Vector4*)out) = Vector4MoveTowards(*((Vector4*)a0) , *((Vector4*)a1) , a2);\n")
         out
         a0
         a1
         a2)
        out))))
(begin
  (define vector4invert
    (lambda (a0)
      (let ((out (make-f32vector 4)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0))
           "*((Vector4*)out) = Vector4Invert(*((Vector4*)a0));\n")
         out
         a0)
        out))))
(begin
  (define vector4equals
    (foreign-lambda*
      integer
      ((f32vector a0) (f32vector a1))
      "return(Vector4Equals(*((Vector4*)a0) , *((Vector4*)a1)));")))
(begin
  (define matrix-determinant
    (foreign-lambda*
      float
      ((f32vector a0))
      "return(MatrixDeterminant(*((Matrix*)a0)));")))
(begin
  (define matrix-trace
    (foreign-lambda*
      float
      ((f32vector a0))
      "return(MatrixTrace(*((Matrix*)a0)));")))
(begin
  (define matrix-transpose
    (lambda (a0)
      (let ((out (make-f32vector 16)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0))
           "*((Matrix*)out) = MatrixTranspose(*((Matrix*)a0));\n")
         out
         a0)
        out))))
(begin
  (define matrix-invert
    (lambda (a0)
      (let ((out (make-f32vector 16)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0))
           "*((Matrix*)out) = MatrixInvert(*((Matrix*)a0));\n")
         out
         a0)
        out))))
(begin
  (define matrix-identity
    (lambda ()
      (let ((out (make-f32vector 16)))
        ((foreign-lambda*
           void
           ((f32vector out))
           "*((Matrix*)out) = MatrixIdentity();\n")
         out)
        out))))
(begin
  (define matrix-add
    (lambda (a0 a1)
      (let ((out (make-f32vector 16)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1))
           "*((Matrix*)out) = MatrixAdd(*((Matrix*)a0) , *((Matrix*)a1));\n")
         out
         a0
         a1)
        out))))
(begin
  (define matrix-subtract
    (lambda (a0 a1)
      (let ((out (make-f32vector 16)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1))
           "*((Matrix*)out) = MatrixSubtract(*((Matrix*)a0) , *((Matrix*)a1));\n")
         out
         a0
         a1)
        out))))
(begin
  (define matrix-multiply
    (lambda (a0 a1)
      (let ((out (make-f32vector 16)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1))
           "*((Matrix*)out) = MatrixMultiply(*((Matrix*)a0) , *((Matrix*)a1));\n")
         out
         a0
         a1)
        out))))
(begin
  (define matrix-multiply-value
    (lambda (a0 a1)
      (let ((out (make-f32vector 16)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (float a1))
           "*((Matrix*)out) = MatrixMultiplyValue(*((Matrix*)a0) , a1);\n")
         out
         a0
         a1)
        out))))
(begin
  (define matrix-translate
    (lambda (a0 a1 a2)
      (let ((out (make-f32vector 16)))
        ((foreign-lambda*
           void
           ((f32vector out) (float a0) (float a1) (float a2))
           "*((Matrix*)out) = MatrixTranslate(a0 , a1 , a2);\n")
         out
         a0
         a1
         a2)
        out))))
(begin
  (define matrix-rotate
    (lambda (a0 a1)
      (let ((out (make-f32vector 16)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (float a1))
           "*((Matrix*)out) = MatrixRotate(*((Vector3*)a0) , a1);\n")
         out
         a0
         a1)
        out))))
(begin
  (define matrix-rotate-x
    (lambda (a0)
      (let ((out (make-f32vector 16)))
        ((foreign-lambda*
           void
           ((f32vector out) (float a0))
           "*((Matrix*)out) = MatrixRotateX(a0);\n")
         out
         a0)
        out))))
(begin
  (define matrix-rotate-y
    (lambda (a0)
      (let ((out (make-f32vector 16)))
        ((foreign-lambda*
           void
           ((f32vector out) (float a0))
           "*((Matrix*)out) = MatrixRotateY(a0);\n")
         out
         a0)
        out))))
(begin
  (define matrix-rotate-z
    (lambda (a0)
      (let ((out (make-f32vector 16)))
        ((foreign-lambda*
           void
           ((f32vector out) (float a0))
           "*((Matrix*)out) = MatrixRotateZ(a0);\n")
         out
         a0)
        out))))
(begin
  (define matrix-rotate-xyz
    (lambda (a0)
      (let ((out (make-f32vector 16)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0))
           "*((Matrix*)out) = MatrixRotateXYZ(*((Vector3*)a0));\n")
         out
         a0)
        out))))
(begin
  (define matrix-rotate-zyx
    (lambda (a0)
      (let ((out (make-f32vector 16)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0))
           "*((Matrix*)out) = MatrixRotateZYX(*((Vector3*)a0));\n")
         out
         a0)
        out))))
(begin
  (define matrix-scale
    (lambda (a0 a1 a2)
      (let ((out (make-f32vector 16)))
        ((foreign-lambda*
           void
           ((f32vector out) (float a0) (float a1) (float a2))
           "*((Matrix*)out) = MatrixScale(a0 , a1 , a2);\n")
         out
         a0
         a1
         a2)
        out))))
(begin
  (define matrix-frustum
    (lambda (a0 a1 a2 a3 a4 a5)
      (let ((out (make-f32vector 16)))
        ((foreign-lambda*
           void
           ((f32vector out)
            (double a0)
            (double a1)
            (double a2)
            (double a3)
            (double a4)
            (double a5))
           "*((Matrix*)out) = MatrixFrustum(a0 , a1 , a2 , a3 , a4 , a5);\n")
         out
         a0
         a1
         a2
         a3
         a4
         a5)
        out))))
(begin
  (define matrix-perspective
    (lambda (a0 a1 a2 a3)
      (let ((out (make-f32vector 16)))
        ((foreign-lambda*
           void
           ((f32vector out) (double a0) (double a1) (double a2) (double a3))
           "*((Matrix*)out) = MatrixPerspective(a0 , a1 , a2 , a3);\n")
         out
         a0
         a1
         a2
         a3)
        out))))
(begin
  (define matrix-ortho
    (lambda (a0 a1 a2 a3 a4 a5)
      (let ((out (make-f32vector 16)))
        ((foreign-lambda*
           void
           ((f32vector out)
            (double a0)
            (double a1)
            (double a2)
            (double a3)
            (double a4)
            (double a5))
           "*((Matrix*)out) = MatrixOrtho(a0 , a1 , a2 , a3 , a4 , a5);\n")
         out
         a0
         a1
         a2
         a3
         a4
         a5)
        out))))
(begin
  (define matrix-look-at
    (lambda (a0 a1 a2)
      (let ((out (make-f32vector 16)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1) (f32vector a2))
           "*((Matrix*)out) = MatrixLookAt(*((Vector3*)a0) , *((Vector3*)a1) , *((Vector3*)a2));\n")
         out
         a0
         a1
         a2)
        out))))
(begin
  (define quaternion-add
    (lambda (a0 a1)
      (let ((out (make-f32vector 4)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1))
           "*((Vector4*)out) = QuaternionAdd(*((Vector4*)a0) , *((Vector4*)a1));\n")
         out
         a0
         a1)
        out))))
(begin
  (define quaternion-add-value
    (lambda (a0 a1)
      (let ((out (make-f32vector 4)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (float a1))
           "*((Vector4*)out) = QuaternionAddValue(*((Vector4*)a0) , a1);\n")
         out
         a0
         a1)
        out))))
(begin
  (define quaternion-subtract
    (lambda (a0 a1)
      (let ((out (make-f32vector 4)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1))
           "*((Vector4*)out) = QuaternionSubtract(*((Vector4*)a0) , *((Vector4*)a1));\n")
         out
         a0
         a1)
        out))))
(begin
  (define quaternion-subtract-value
    (lambda (a0 a1)
      (let ((out (make-f32vector 4)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (float a1))
           "*((Vector4*)out) = QuaternionSubtractValue(*((Vector4*)a0) , a1);\n")
         out
         a0
         a1)
        out))))
(begin
  (define quaternion-identity
    (lambda ()
      (let ((out (make-f32vector 4)))
        ((foreign-lambda*
           void
           ((f32vector out))
           "*((Vector4*)out) = QuaternionIdentity();\n")
         out)
        out))))
(begin
  (define quaternion-length
    (foreign-lambda*
      float
      ((f32vector a0))
      "return(QuaternionLength(*((Vector4*)a0)));")))
(begin
  (define quaternion-normalize
    (lambda (a0)
      (let ((out (make-f32vector 4)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0))
           "*((Vector4*)out) = QuaternionNormalize(*((Vector4*)a0));\n")
         out
         a0)
        out))))
(begin
  (define quaternion-invert
    (lambda (a0)
      (let ((out (make-f32vector 4)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0))
           "*((Vector4*)out) = QuaternionInvert(*((Vector4*)a0));\n")
         out
         a0)
        out))))
(begin
  (define quaternion-multiply
    (lambda (a0 a1)
      (let ((out (make-f32vector 4)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1))
           "*((Vector4*)out) = QuaternionMultiply(*((Vector4*)a0) , *((Vector4*)a1));\n")
         out
         a0
         a1)
        out))))
(begin
  (define quaternion-scale
    (lambda (a0 a1)
      (let ((out (make-f32vector 4)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (float a1))
           "*((Vector4*)out) = QuaternionScale(*((Vector4*)a0) , a1);\n")
         out
         a0
         a1)
        out))))
(begin
  (define quaternion-divide
    (lambda (a0 a1)
      (let ((out (make-f32vector 4)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1))
           "*((Vector4*)out) = QuaternionDivide(*((Vector4*)a0) , *((Vector4*)a1));\n")
         out
         a0
         a1)
        out))))
(begin
  (define quaternion-lerp
    (lambda (a0 a1 a2)
      (let ((out (make-f32vector 4)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1) (float a2))
           "*((Vector4*)out) = QuaternionLerp(*((Vector4*)a0) , *((Vector4*)a1) , a2);\n")
         out
         a0
         a1
         a2)
        out))))
(begin
  (define quaternion-nlerp
    (lambda (a0 a1 a2)
      (let ((out (make-f32vector 4)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1) (float a2))
           "*((Vector4*)out) = QuaternionNlerp(*((Vector4*)a0) , *((Vector4*)a1) , a2);\n")
         out
         a0
         a1
         a2)
        out))))
(begin
  (define quaternion-slerp
    (lambda (a0 a1 a2)
      (let ((out (make-f32vector 4)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1) (float a2))
           "*((Vector4*)out) = QuaternionSlerp(*((Vector4*)a0) , *((Vector4*)a1) , a2);\n")
         out
         a0
         a1
         a2)
        out))))
(begin
  (define quaternion-cubic-hermite-spline
    (lambda (a0 a1 a2 a3 a4)
      (let ((out (make-f32vector 4)))
        ((foreign-lambda*
           void
           ((f32vector out)
            (f32vector a0)
            (f32vector a1)
            (f32vector a2)
            (f32vector a3)
            (float a4))
           "*((Vector4*)out) = QuaternionCubicHermiteSpline(*((Vector4*)a0) , *((Vector4*)a1) , *((Vector4*)a2) , *((Vector4*)a3) , a4);\n")
         out
         a0
         a1
         a2
         a3
         a4)
        out))))
(begin
  (define quaternion-from-vector3to-vector3
    (lambda (a0 a1)
      (let ((out (make-f32vector 4)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1))
           "*((Vector4*)out) = QuaternionFromVector3ToVector3(*((Vector3*)a0) , *((Vector3*)a1));\n")
         out
         a0
         a1)
        out))))
(begin
  (define quaternion-from-matrix
    (lambda (a0)
      (let ((out (make-f32vector 4)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0))
           "*((Vector4*)out) = QuaternionFromMatrix(*((Matrix*)a0));\n")
         out
         a0)
        out))))
(begin
  (define quaternion-to-matrix
    (lambda (a0)
      (let ((out (make-f32vector 16)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0))
           "*((Matrix*)out) = QuaternionToMatrix(*((Vector4*)a0));\n")
         out
         a0)
        out))))
(begin
  (define quaternion-from-axis-angle
    (lambda (a0 a1)
      (let ((out (make-f32vector 4)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (float a1))
           "*((Vector4*)out) = QuaternionFromAxisAngle(*((Vector3*)a0) , a1);\n")
         out
         a0
         a1)
        out))))
(begin
  (define quaternion-to-axis-angle
    (foreign-lambda*
      void
      ((f32vector a0) ((c-pointer (struct "Vector3")) a1) (f32vector a2))
      "QuaternionToAxisAngle(*((Vector4*)a0) , a1 , a2);")))
(begin
  (define quaternion-from-euler
    (lambda (a0 a1 a2)
      (let ((out (make-f32vector 4)))
        ((foreign-lambda*
           void
           ((f32vector out) (float a0) (float a1) (float a2))
           "*((Vector4*)out) = QuaternionFromEuler(a0 , a1 , a2);\n")
         out
         a0
         a1
         a2)
        out))))
(begin
  (define quaternion-to-euler
    (lambda (a0)
      (let ((out (make-f32vector 3)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0))
           "*((Vector3*)out) = QuaternionToEuler(*((Vector4*)a0));\n")
         out
         a0)
        out))))
(begin
  (define quaternion-transform
    (lambda (a0 a1)
      (let ((out (make-f32vector 4)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1))
           "*((Vector4*)out) = QuaternionTransform(*((Vector4*)a0) , *((Matrix*)a1));\n")
         out
         a0
         a1)
        out))))
(begin
  (define quaternion-equals
    (foreign-lambda*
      integer
      ((f32vector a0) (f32vector a1))
      "return(QuaternionEquals(*((Vector4*)a0) , *((Vector4*)a1)));")))
(begin
  (define matrix-compose
    (lambda (a0 a1 a2)
      (let ((out (make-f32vector 16)))
        ((foreign-lambda*
           void
           ((f32vector out) (f32vector a0) (f32vector a1) (f32vector a2))
           "*((Matrix*)out) = MatrixCompose(*((Vector3*)a0) , *((Vector4*)a1) , *((Vector3*)a2));\n")
         out
         a0
         a1
         a2)
        out))))
(begin
  (define matrix-decompose
    (foreign-lambda*
      void
      ((f32vector a0)
       ((c-pointer (struct "Vector3")) a1)
       ((c-pointer (struct "Vector4")) a2)
       ((c-pointer (struct "Vector3")) a3))
      "MatrixDecompose(*((Matrix*)a0) , a1 , a2 , a3);")))
