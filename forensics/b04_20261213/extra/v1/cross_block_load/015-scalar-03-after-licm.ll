entry:
  alloca i32
  call i32 @read()
  store i32 0, ptr %v2
  icmp slt i32 0, %v1
  getelementptr [3 x i32], ptr @spl.global.data, i32 0, i32 0
  getelementptr [3 x i32], ptr @spl.global.data, i32 0, i32 0
  getelementptr [3 x i32], ptr @spl.global.data, i32 0, i32 0
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v28, %if.end.3 ]
  load i32, ptr %v2
  add i32 %v8, 3
  store i32 %v9, ptr %v7
  load i32, ptr %v11
  lshr i32 %v8, 31
  add i32 %v8, %v14
  and i32 %v15, -2
  sub i32 %v8, %v16
  icmp ne i32 %v17, 0
  br i1 %v18, label %if.then.2, label %if.else.4
if.then.2:
  getelementptr [3 x i32], ptr @spl.global.data, i32 0, i32 1
  load i32, ptr %v2
  store i32 %v20, ptr %v19
  br label %if.end.3
if.else.4:
  getelementptr [3 x i32], ptr @spl.global.data, i32 0, i32 2
  load i32, ptr %v2
  store i32 %v22, ptr %v21
  br label %if.end.3
if.end.3:
  add i32 %merge13, %v12
  load i32, ptr %v26
  add i32 %v25, %v27
  load i32, ptr %v2
  add i32 %v29, 1
  store i32 %v30, ptr %v2
  icmp slt i32 %v30, %v1
  br i1 %v33, label %while.body.0, label %while.end.1
while.end.1:
  phi i32 [ 0, %entry ], [ %v28, %if.end.3 ]
  call i32 @write(i32 %merge7)
  call i32 @spl.fn.choose(i32 1)
  call i32 @write(i32 %v36)
  call i32 @spl.fn.choose(i32 0)
  call i32 @write(i32 %v38)
  ret i32 0
