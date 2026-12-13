entry:
  call i32 @read()
  icmp slt i32 0, %v1
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v34, %while.body.0 ]
  phi i32 [ 0, %entry ], [ %v32, %while.body.0 ]
  lshr i32 %merge0, 31
  add i32 %merge0, %v9
  and i32 %v10, -2
  sub i32 %merge0, %v11
  getelementptr [2 x i32], ptr @spl.global.data, i32 0, i32 %v12
  store i32 %merge0, ptr %v14
  getelementptr [2 x i32], ptr @spl.global.data, i32 0, i32 %v12
  add i32 %merge0, 10
  store i32 %v19, ptr %v17
  getelementptr [2 x i32], ptr @spl.global.data, i32 0, i32 %v12
  load i32, ptr %v22
  getelementptr [2 x i32], ptr @spl.global.data, i32 0, i32 %v12
  load i32, ptr %v26
  add i32 %merge1, %v23
  add i32 %v30, %v27
  add i32 %merge0, 1
  icmp slt i32 %v34, %v1
  br i1 %v37, label %while.body.0, label %while.end.1
while.end.1:
  phi i32 [ 0, %entry ], [ %v32, %while.body.0 ]
  call i32 @write(i32 %merge3)
  getelementptr [2 x i32], ptr @spl.global.data, i32 0, i32 0
  load i32, ptr %v40
  call i32 @write(i32 %v41)
  getelementptr [2 x i32], ptr @spl.global.data, i32 0, i32 1
  load i32, ptr %v43
  call i32 @write(i32 %v44)
  ret i32 0
