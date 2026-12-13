entry:
  alloca [64 x i32]
  alloca [64 x i32]
  call i32 @read()
  icmp slt i32 0, 64
  getelementptr [64 x i32], ptr %v0, i32 0, i32 0
  getelementptr i32, ptr %v37, i32 64
  getelementptr [64 x i32], ptr %v1, i32 0, i32 0
  br label %while.body.0
while.body.0:
  phi i32 [ 0, %entry ], [ %v14, %while.body.0 ]
  phi ptr [ %v37, %entry ], [ %v39, %while.body.0 ]
  phi ptr [ %v42, %entry ], [ %v44, %while.body.0 ]
  add i32 %merge0, 1
  store i32 %v10, ptr %v38
  store i32 0, ptr %v43
  add i32 %merge0, 1
  icmp slt i32 %v14, 64
  getelementptr i32, ptr %v38, i64 1
  icmp ne ptr %v39, %v40
  getelementptr i32, ptr %v43, i64 1
  br i1 %v41, label %while.body.0, label %while.end.1
while.end.1:
  call i32 @spl.fn.transform(ptr %v0, ptr %v1, i32 %v3)
  call i32 @spl.fn.transform(ptr %v0, ptr %v0, i32 %v3)
  getelementptr [64 x i32], ptr %v1, i32 0, i32 0
  load i32, ptr %v21
  call i32 @write(i32 %v22)
  sub i32 %v3, 1
  getelementptr [64 x i32], ptr %v1, i32 0, i32 %v25
  load i32, ptr %v26
  call i32 @write(i32 %v27)
  getelementptr [64 x i32], ptr %v0, i32 0, i32 0
  load i32, ptr %v29
  call i32 @write(i32 %v30)
  sub i32 %v3, 1
  getelementptr [64 x i32], ptr %v0, i32 0, i32 %v33
  load i32, ptr %v34
  call i32 @write(i32 %v35)
  ret i32 0
