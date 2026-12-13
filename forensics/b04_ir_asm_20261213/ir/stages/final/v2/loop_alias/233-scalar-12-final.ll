entry:
  %v21 = getelementptr [4 x [8 x i32]], ptr @spl.global.data, i32 0, i32 2
  %v22 = getelementptr [8 x i32], ptr %v21, i32 0, i32 3
  %v23 = load i32, ptr %v22
  ret i32 0
