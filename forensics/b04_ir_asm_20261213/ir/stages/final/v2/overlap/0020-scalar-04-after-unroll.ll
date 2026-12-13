entry:
  call i32 @read()
  call i32 @read()
  icmp slt i32 0, %v1
  br i1 %v7, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v38, %partial.30 ]
  add i32 %merge1, 1
  icmp slt i32 %v39, %v1
  br i1 %v40, label %partial.30, label %partial.31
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
partial.30:
  getelementptr [4097 x i32], ptr @spl.global.a, i32 0, i32 1
  call i32 @spl.fn.transform(ptr @spl.global.a, ptr %v33, i32 %v3)
  add i32 %merge1, 1
  getelementptr [4097 x i32], ptr @spl.global.a, i32 0, i32 1
  call i32 @spl.fn.transform(ptr @spl.global.a, ptr %v36, i32 %v3)
  add i32 %v35, 1
  br label %while.body.0
partial.31:
  icmp slt i32 %merge1, %v1
  br i1 %v41, label %partial.32, label %while.end.1
partial.32:
  getelementptr [4097 x i32], ptr @spl.global.a, i32 0, i32 1
  call i32 @spl.fn.transform(ptr @spl.global.a, ptr %v42, i32 %v3)
  add i32 %merge1, 1
  br label %while.end.1
