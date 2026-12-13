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
  call i32 @spl.fn.readonly.const.2(i32 2, i32 %v3)
  call i32 @write(i32 %v9)
  call i32 @spl.fn.independent(i32 %v3)
  call i32 @write(i32 %v12)
  call i32 @spl.fn.aliasing(i32 %v3)
  call i32 @write(i32 %v15)
  call i32 @spl.fn.call_barrier(i32 %v3)
  call i32 @write(i32 %v18)
  ret i32 0
