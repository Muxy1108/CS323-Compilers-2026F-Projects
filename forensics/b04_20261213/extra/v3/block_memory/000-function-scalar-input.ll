entry:
  %v1 = getelementptr [4 x i32], ptr %arg0, i32 0, i32 0
  %v2 = load i32, ptr %v1
  %v3 = getelementptr [4 x i32], ptr %arg1, i32 0, i32 0
  %v5 = add i32 %v2, 7
  store i32 %v5, ptr %v3
  %v6 = getelementptr [4 x i32], ptr %arg0, i32 0, i32 0
  %v7 = load i32, ptr %v6
  ret i32 %v7
