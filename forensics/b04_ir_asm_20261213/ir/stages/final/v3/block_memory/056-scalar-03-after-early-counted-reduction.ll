entry:
  call i32 @read()
  getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 0
  store i32 5, ptr %v4
  icmp slt i32 0, %v1
  getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 1
  br i1 %v7, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v29, %while.body.0 ]
  phi i32 [ 0, %entry ], [ %v27, %while.body.0 ]
  add i32 %merge0, 2
  store i32 %v13, ptr %v11
  add i32 %merge1, 5
  add i32 %v19, 5
  add i32 %v21, %v13
  add i32 %v24, %v13
  add i32 %merge0, 1
  icmp slt i32 %v29, %v1
  br i1 %v32, label %while.body.0, label %while.end.1
while.end.1:
  phi i32 [ 0, %entry ], [ %v27, %while.body.0 ]
  load i32, ptr %v4
  getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 0
  load i32, ptr %v47
  getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 0
  add i32 %v48, 7
  store i32 %v50, ptr %v49
  load i32, ptr %v47
  call i32 @write(i32 %merge3)
  call i32 @write(i32 %v35)
  call i32 @write(i32 %v51)
  load i32, ptr %v4
  call i32 @write(i32 %v45)
  ret i32 0
