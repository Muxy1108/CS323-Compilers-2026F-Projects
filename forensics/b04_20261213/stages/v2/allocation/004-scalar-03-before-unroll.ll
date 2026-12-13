entry:
  call i32 @read()
  icmp slt i32 0, %v3
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v35, %while.body.0 ]
  phi i32 [ 0, %entry ], [ %v33, %while.body.0 ]
  call ptr @llvm.stacksave.p0()
  alloca [1024 x i32]
  ashr i32 %merge0, 31
  and i32 %v15, 1023
  add i32 %merge0, %v16
  and i32 %v17, -1024
  sub i32 %merge0, %v18
  getelementptr [1024 x i32], ptr %v8, i32 0, i32 %v19
  add i32 %merge0, %merge1
  store i32 %v25, ptr %v20
  ashr i32 %merge0, 31
  and i32 %v27, 1023
  add i32 %merge0, %v28
  and i32 %v29, -1024
  sub i32 %merge0, %v30
  getelementptr [1024 x i32], ptr %v8, i32 0, i32 %v31
  load i32, ptr %v32
  add i32 %merge0, 1
  call void @llvm.stackrestore.p0(ptr %v7)
  icmp slt i32 %v35, %v3
  br i1 %v38, label %while.body.0, label %while.end.1
while.end.1:
  phi i32 [ 0, %entry ], [ %v33, %while.body.0 ]
  call i32 @write(i32 %merge3)
  ret i32 0
