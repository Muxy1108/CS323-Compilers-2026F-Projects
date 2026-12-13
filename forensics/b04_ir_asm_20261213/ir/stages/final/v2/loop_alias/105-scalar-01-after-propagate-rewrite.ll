entry:
  icmp slt i32 0, 0
  getelementptr [4 x [8 x i32]], ptr @spl.global.data, i32 0, i32 2
  getelementptr [8 x i32], ptr %v21, i32 0, i32 3
  load i32, ptr %v22
  br label %while.end.1
while.end.1:
  phi i32 [ 0, %entry ]
  ret i32 0
