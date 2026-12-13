entry:
  icmp slt i32 0, 6
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 1
  br label %while.body.0
while.body.0:
  getelementptr [6 x i32], ptr %v7, i32 0, i32 0
  load i32, ptr %v17
  add i32 0, %v18
  icmp slt i32 2, 6
  getelementptr [6 x i32], ptr %v7, i32 0, i32 2
  load i32, ptr %v21
  add i32 %v19, %v22
  icmp slt i32 4, 6
  getelementptr [6 x i32], ptr %v7, i32 0, i32 4
  load i32, ptr %v25
  add i32 %v23, %v26
  icmp slt i32 6, 6
  br label %while.end.1
while.end.1:
  ret i32 %v27
