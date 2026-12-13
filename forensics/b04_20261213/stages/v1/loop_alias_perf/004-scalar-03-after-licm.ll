entry:
  call i32 @read()
  getelementptr [4 x [8 x i32]], ptr @spl.global.data, i32 0, i32 2
  getelementptr [8 x i32], ptr %v2, i32 0, i32 3
  store i32 5, ptr %v3
  icmp slt i32 0, %v1
  getelementptr [4 x [8 x i32]], ptr @spl.global.data, i32 0, i32 2
  getelementptr [8 x i32], ptr %v10, i32 0, i32 3
  load i32, ptr %v11
  br i1 %v8, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v15, %while.body.0 ]
  phi i32 [ 0, %entry ], [ %v13, %while.body.0 ]
  add i32 %merge0, %v12
  add i32 %merge1, 1
  icmp slt i32 %v15, %v1
  br i1 %v18, label %while.body.0, label %while.end.1
while.end.1:
  phi i32 [ 0, %entry ], [ %v13, %while.body.0 ]
  call i32 @write(i32 %merge3)
  ret i32 0
