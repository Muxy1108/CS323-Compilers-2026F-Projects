entry:
  getelementptr [4 x [8 x i32]], ptr @spl.global.data, i32 0, i32 2
  getelementptr [8 x i32], ptr %v0, i32 0, i32 3
  store i32 5, ptr %v1
  call i32 @read()
  call i32 @read()
  getelementptr [4 x [8 x i32]], ptr @spl.global.data, i32 0, i32 2
  getelementptr [8 x i32], ptr %v20, i32 0, i32 3
  load i32, ptr %v21
  call i32 @write(i32 0)
  icmp slt i32 0, %v3
  getelementptr [4 x [8 x i32]], ptr @spl.global.data, i32 0, i32 2
  getelementptr [8 x i32], ptr %v24, i32 0, i32 3
  load i32, ptr %v25
  br i1 %v23, label %inline.31, label %inline.32
inline.31:
  sub i32 %v3, 0
  mul i32 %v27, %v26
  add i32 0, %v28
  br label %inline.32
inline.32:
  phi i32 [ 0, %entry ], [ %v29, %inline.31 ]
  br label %inline.33
inline.33:
  phi i32 [ %v30, %inline.32 ]
  call i32 @write(i32 %v9)
  call i32 @spl.fn.independent(i32 %v3)
  call i32 @write(i32 %v12)
  call i32 @spl.fn.aliasing(i32 %v3)
  call i32 @write(i32 %v15)
  call i32 @spl.fn.call_barrier(i32 %v3)
  call i32 @write(i32 %v18)
  ret i32 0
