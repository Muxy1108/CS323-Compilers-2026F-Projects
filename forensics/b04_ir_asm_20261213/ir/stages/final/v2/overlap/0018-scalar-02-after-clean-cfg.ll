entry:
  call i32 @read()
  call i32 @read()
  icmp slt i32 0, %v1
  br i1 %v7, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v12, %while.body.0 ]
  getelementptr [4097 x i32], ptr @spl.global.a, i32 0, i32 1
  call i32 @spl.fn.transform(ptr @spl.global.a, ptr %v8, i32 %v3)
  add i32 %merge1, 1
  icmp slt i32 %v12, %v1
  br i1 %v15, label %while.body.0, label %while.end.1
while.end.1:
  getelementptr [4097 x i32], ptr @spl.global.a, i32 0, i32 %v3
  load i32, ptr %v17
  call i32 @write(i32 %v18)
  sub i32 %v3, 1
  getelementptr [4097 x i32], ptr @spl.global.a, i32 0, i32 %v21
  load i32, ptr %v22
  call i32 @write(i32 %v23)
  sub i32 %v3, 1
  getelementptr [4097 x i32], ptr @spl.global.b, i32 0, i32 %v26
  load i32, ptr %v27
  call i32 @write(i32 %v28)
  ret i32 0
