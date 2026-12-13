entry:
  %v0 = getelementptr [4 x [8 x i32]], ptr @spl.global.data, i32 0, i32 2
  %v1 = getelementptr [8 x i32], ptr %v0, i32 0, i32 3
  store i32 5, ptr %v1
  %v3 = call i32 @read()
  %v5 = call i32 @read()
  %v22 = load i32, ptr %v1
  %v7 = call i32 @write(i32 0)
  %v23 = icmp slt i32 0, %v3
  %v26 = load i32, ptr %v1
  br i1 %v23, label %inline.31, label %inline.32
inline.31:
  %v27 = sub i32 %v3, 0
  %v28 = mul i32 %v27, %v26
  %v29 = add i32 0, %v28
  br label %inline.32
inline.32:
  %v30 = phi i32 [ 0, %entry ], [ %v29, %inline.31 ]
  %v10 = call i32 @write(i32 %v30)
  %v12 = call i32 @spl.fn.independent(i32 %v3)
  %v13 = call i32 @write(i32 %v12)
  %v15 = call i32 @spl.fn.aliasing(i32 %v3)
  %v16 = call i32 @write(i32 %v15)
  %v18 = call i32 @spl.fn.call_barrier(i32 %v3)
  %v19 = call i32 @write(i32 %v18)
  ret i32 0
