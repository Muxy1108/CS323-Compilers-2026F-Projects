entry:
  call i32 @read()
  call i32 @read()
  icmp slt i32 0, %v1
  br i1 %v7, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v35, %partial.29 ]
  add i32 %merge1, 1
  icmp slt i32 %v36, %v1
  br i1 %v37, label %partial.29, label %partial.30
while.end.1:
  getelementptr [4097 x i32], ptr @spl.global.a, i32 0, i32 %v3
  load i32, ptr %v16
  call i32 @write(i32 %v17)
  sub i32 %v3, 1
  getelementptr [4097 x i32], ptr @spl.global.a, i32 0, i32 %v20
  load i32, ptr %v21
  call i32 @write(i32 %v22)
  sub i32 %v3, 1
  getelementptr [4097 x i32], ptr @spl.global.b, i32 0, i32 %v25
  load i32, ptr %v26
  call i32 @write(i32 %v27)
  ret i32 0
partial.29:
  call i32 @spl.fn.transform(ptr @spl.global.a, ptr @spl.global.b, i32 %v3)
  add i32 %merge1, 1
  call i32 @spl.fn.transform(ptr @spl.global.a, ptr @spl.global.b, i32 %v3)
  add i32 %v33, 1
  br label %while.body.0
partial.30:
  icmp slt i32 %merge1, %v1
  br i1 %v38, label %partial.31, label %while.end.1
partial.31:
  call i32 @spl.fn.transform(ptr @spl.global.a, ptr @spl.global.b, i32 %v3)
  add i32 %merge1, 1
  br label %while.end.1
