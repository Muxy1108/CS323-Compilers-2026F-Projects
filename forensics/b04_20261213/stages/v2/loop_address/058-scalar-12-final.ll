entry:
  %v7 = getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 1
  br label %while.body.0
while.body.0:
  %v17 = getelementptr [6 x i32], ptr %v7, i32 0, i32 0
  %v18 = load i32, ptr %v17
  %v19 = add i32 0, %v18
  %v21 = getelementptr [6 x i32], ptr %v7, i32 0, i32 2
  %v22 = load i32, ptr %v21
  %v23 = add i32 %v19, %v22
  %v25 = getelementptr [6 x i32], ptr %v7, i32 0, i32 4
  %v26 = load i32, ptr %v25
  %v27 = add i32 %v23, %v26
  br label %while.end.1
while.end.1:
  ret i32 %v27
