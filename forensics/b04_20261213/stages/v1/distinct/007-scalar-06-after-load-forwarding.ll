entry:
  icmp slt i32 0, %arg2
  getelementptr [4096 x i32], ptr %arg1, i32 0, i32 0
  getelementptr [4096 x i32], ptr %arg0, i32 0, i32 0
  getelementptr i32, ptr %v17, i32 %arg2
  br i1 %v4, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v13, %while.body.0 ]
  phi ptr [ %v17, %entry ], [ %v19, %while.body.0 ]
  phi ptr [ %v20, %entry ], [ %v22, %while.body.0 ]
  getelementptr [4096 x i32], ptr %arg0, i32 0, i32 %merge0
  load i32, ptr %v21
  mul i32 %v9, 3
  add i32 %v10, 1
  store i32 %v11, ptr %v18
  add i32 %merge0, 1
  icmp slt i32 %v13, %arg2
  getelementptr i32, ptr %v18, i32 1
  getelementptr i32, ptr %v21, i32 1
  icmp ne ptr %v19, %v23
  br i1 %v24, label %while.body.0, label %while.end.1
while.end.1:
  ret i32 0
