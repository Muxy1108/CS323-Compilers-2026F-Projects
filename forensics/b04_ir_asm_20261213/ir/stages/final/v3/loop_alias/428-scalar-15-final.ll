entry:
  %v9 = getelementptr [4 x [8 x i32]], ptr @spl.global.data, i32 0, i32 2
  %v10 = getelementptr [8 x i32], ptr %v9, i32 0, i32 3
  %v11 = load i32, ptr %v10
  ret i32 0
