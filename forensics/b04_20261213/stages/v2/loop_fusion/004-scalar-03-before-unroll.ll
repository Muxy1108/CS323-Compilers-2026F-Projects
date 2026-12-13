entry:
  call i32 @read()
  icmp slt i32 0, %v1
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v11, %while.body.0 ]
  getelementptr [1000000 x i32], ptr @spl.global.left, i32 0, i32 %merge0
  add i32 %merge0, 1
  store i32 %v9, ptr %v7
  add i32 %merge0, 1
  icmp slt i32 %v11, %v1
  br i1 %v14, label %while.body.0, label %while.end.1
while.end.1:
  icmp slt i32 0, %v1
  br i1 %v17, label %while.body.2, label %while.end.3
while.body.2:
  phi i32 [ 0, %while.end.1 ], [ %v23, %while.body.2 ]
  getelementptr [1000000 x i32], ptr @spl.global.right, i32 0, i32 %merge3
  add i32 %merge3, 2
  store i32 %v21, ptr %v19
  add i32 %merge3, 1
  icmp slt i32 %v23, %v1
  br i1 %v26, label %while.body.2, label %while.end.3
while.end.3:
  getelementptr [1000000 x i32], ptr @spl.global.left, i32 0, i32 0
  load i32, ptr %v27
  call i32 @write(i32 %v28)
  getelementptr [1000000 x i32], ptr @spl.global.right, i32 0, i32 0
  load i32, ptr %v30
  call i32 @write(i32 %v31)
  sub i32 %v1, 1
  getelementptr [1000000 x i32], ptr @spl.global.left, i32 0, i32 %v34
  load i32, ptr %v35
  call i32 @write(i32 %v36)
  sub i32 %v1, 1
  getelementptr [1000000 x i32], ptr @spl.global.right, i32 0, i32 %v39
  load i32, ptr %v40
  call i32 @write(i32 %v41)
  ret i32 0
