entry:
  call i32 @read()
  icmp slt i32 0, %v1
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v18, %while.body.0 ]
  getelementptr [1000000 x i32], ptr @spl.global.left, i32 0, i32 %merge0
  add i32 %merge0, 1
  store i32 %v9, ptr %v7
  getelementptr [1000000 x i32], ptr @spl.global.right, i32 0, i32 %merge0
  getelementptr [1000000 x i32], ptr @spl.global.left, i32 0, i32 %merge0
  load i32, ptr %v13
  add i32 %v14, %merge0
  store i32 %v16, ptr %v11
  add i32 %merge0, 1
  icmp slt i32 %v18, %v1
  br i1 %v21, label %while.body.0, label %while.end.1
while.end.1:
  getelementptr [1000000 x i32], ptr @spl.global.left, i32 0, i32 0
  load i32, ptr %v22
  call i32 @write(i32 %v23)
  getelementptr [1000000 x i32], ptr @spl.global.right, i32 0, i32 0
  load i32, ptr %v25
  call i32 @write(i32 %v26)
  sub i32 %v1, 1
  getelementptr [1000000 x i32], ptr @spl.global.left, i32 0, i32 %v29
  load i32, ptr %v30
  call i32 @write(i32 %v31)
  sub i32 %v1, 1
  getelementptr [1000000 x i32], ptr @spl.global.right, i32 0, i32 %v34
  load i32, ptr %v35
  call i32 @write(i32 %v36)
  ret i32 0
