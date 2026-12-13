entry:
  %v0 = getelementptr [4 x [8 x i32]], ptr @spl.global.data, i32 0, i32 2
  %v1 = getelementptr [8 x i32], ptr %v0, i32 0, i32 3
  store i32 5, ptr %v1
  %v3 = call i32 @read()
  %v5 = call i32 @read()
  %v6 = call i32 @spl.fn.readonly(i32 2, i32 0)
  %v7 = call i32 @write(i32 %v6)
  %v9 = call i32 @spl.fn.readonly(i32 2, i32 %v3)
  %v10 = call i32 @write(i32 %v9)
  %v12 = call i32 @spl.fn.independent(i32 %v3)
  %v13 = call i32 @write(i32 %v12)
  %v15 = call i32 @spl.fn.aliasing(i32 %v3)
  %v16 = call i32 @write(i32 %v15)
  %v18 = call i32 @spl.fn.call_barrier(i32 %v3)
  %v19 = call i32 @write(i32 %v18)
  ret i32 0
