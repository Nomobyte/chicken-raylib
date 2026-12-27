(begin (define CAMERA_PERSPECTIVE 0) (define CAMERA_ORTHOGRAPHIC 1))
(begin
  (define CAMERA_CUSTOM 0)
  (define CAMERA_FREE 1)
  (define CAMERA_ORBITAL 2)
  (define CAMERA_FIRST_PERSON 3)
  (define CAMERA_THIRD_PERSON 4))
(define-foreign-type camera camera-3d)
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
      (lambda (vec) (f32vector-ref vec 0))
      (lambda (vec x) (f32vector-set! vec 0 x))))
  (define vector2-y
    (getter-with-setter
      (lambda (vec) (f32vector-ref vec 1))
      (lambda (vec y) (f32vector-set! vec 1 y)))))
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
      (lambda (vec) (f32vector-ref vec 0))
      (lambda (vec x) (f32vector-set! vec 0 x))))
  (define vector3-y
    (getter-with-setter
      (lambda (vec) (f32vector-ref vec 1))
      (lambda (vec y) (f32vector-set! vec 1 y))))
  (define vector3-z
    (getter-with-setter
      (lambda (vec) (f32vector-ref vec 2))
      (lambda (vec z) (f32vector-set! vec 2 z)))))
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
  (define-foreign-type camera-3d (struct ("Camera3D")))
  (define make-camera-3d
    (foreign-lambda*
      camera-3d
      ((vector3 position)
       (vector3 target)
       (vector3 up)
       (float fovy)
       (integer projection))
      "Camera3D _tmpp = { 0 };\nCamera3D * _tmp = &_tmpp;\n_tmp->position = position;_tmp->target = target;_tmp->up = up;_tmp->fovy = fovy;_tmp->projection = projection;\nC_return(_tmpp);"))
  (define camera-3d-position
    (getter-with-setter
      (foreign-lambda* vector3 ((camera-3d _tmp)) "\nC_return(_tmp.position);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer camera-3d) _tmp) (vector3 _value))
           "_tmp->position = _value;")
         (make-locative s)
         v))))
  (define camera-3d-target
    (getter-with-setter
      (foreign-lambda* vector3 ((camera-3d _tmp)) "\nC_return(_tmp.target);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer camera-3d) _tmp) (vector3 _value))
           "_tmp->target = _value;")
         (make-locative s)
         v))))
  (define camera-3d-up
    (getter-with-setter
      (foreign-lambda* vector3 ((camera-3d _tmp)) "\nC_return(_tmp.up);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer camera-3d) _tmp) (vector3 _value))
           "_tmp->up = _value;")
         (make-locative s)
         v))))
  (define camera-3d-fovy
    (getter-with-setter
      (foreign-lambda* float ((camera-3d _tmp)) "\nC_return(_tmp.fovy);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer camera-3d) _tmp) (float _value))
           "_tmp->fovy = _value;")
         (make-locative s)
         v))))
  (define camera-3d-projection
    (getter-with-setter
      (foreign-lambda*
        integer
        ((camera-3d _tmp))
        "\nC_return(_tmp.projection);")
      (lambda (s v)
        ((foreign-lambda*
           void
           (((c-pointer camera-3d) _tmp) (integer _value))
           "_tmp->projection = _value;")
         (make-locative s)
         v)))))
(define get-camera-forward
  (foreign-lambda vector3 "GetCameraForward" (c-pointer (struct ("Camera")))))
(define get-camera-up
  (foreign-lambda vector3 "GetCameraUp" (c-pointer (struct ("Camera")))))
(define get-camera-right
  (foreign-lambda vector3 "GetCameraRight" (c-pointer (struct ("Camera")))))
(define camera-move-forward
  (foreign-lambda
    void
    "CameraMoveForward"
    (c-pointer (struct ("Camera")))
    float
    bool))
(define camera-move-up
  (foreign-lambda void "CameraMoveUp" (c-pointer (struct ("Camera"))) float))
(define camera-move-right
  (foreign-lambda
    void
    "CameraMoveRight"
    (c-pointer (struct ("Camera")))
    float
    bool))
(define camera-move-to-target
  (foreign-lambda
    void
    "CameraMoveToTarget"
    (c-pointer (struct ("Camera")))
    float))
(define camera-yaw
  (foreign-lambda void "CameraYaw" (c-pointer (struct ("Camera"))) float bool))
(define camera-pitch
  (foreign-lambda
    void
    "CameraPitch"
    (c-pointer (struct ("Camera")))
    float
    bool
    bool
    bool))
(define camera-roll
  (foreign-lambda void "CameraRoll" (c-pointer (struct ("Camera"))) float))
(define get-camera-view-matrix
  (foreign-lambda
    matrix
    "GetCameraViewMatrix"
    (c-pointer (struct ("Camera")))))
(define get-camera-projection-matrix
  (foreign-lambda
    matrix
    "GetCameraProjectionMatrix"
    (c-pointer (struct ("Camera")))
    float))
