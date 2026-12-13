entry:
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 1
  br label %while.body.0
while.body.0:
  getelementptr [6 x i32], ptr %v7, i32 0, i32 0
  load i32, ptr %v17
  add i32 0, %v18
  getelementptr [6 x i32], ptr %v7, i32 0, i32 2
  load i32, ptr %v21
  add i32 %v19, %v22
  getelementptr [6 x i32], ptr %v7, i32 0, i32 4
  load i32, ptr %v25
  add i32 %v23, %v26
  br label %while.end.1
while.end.1:
  ret i32 %v27
