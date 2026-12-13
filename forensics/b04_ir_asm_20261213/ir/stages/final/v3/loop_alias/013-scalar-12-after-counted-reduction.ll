entry:
  icmp slt i32 0, %arg1
  getelementptr [4 x [8 x i32]], ptr @spl.global.data, i32 0, i32 %arg0
  getelementptr [8 x i32], ptr %v9, i32 0, i32 3
  load i32, ptr %v10
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  sub i32 %arg1, 0
  mul i32 %v18, %v11
  add i32 0, %v19
  add i32 %arg1, 0
  br label %while.end.1
while.end.1:
  phi i32 [ 0, %entry ], [ %v12, %while.body.0 ]
  ret i32 %merge4
