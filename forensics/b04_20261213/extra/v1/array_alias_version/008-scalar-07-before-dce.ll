entry:
  icmp slt i32 0, %arg2
  getelementptr [64 x i32], ptr %arg1, i32 0, i32 0
  getelementptr [64 x i32], ptr %arg0, i32 0, i32 0
  getelementptr i32, ptr %v16, i32 %arg2
  br i1 %v4, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v12, %while.body.0 ]
  phi ptr [ %v16, %entry ], [ %v18, %while.body.0 ]
  phi ptr [ %v19, %entry ], [ %v21, %while.body.0 ]
  getelementptr [64 x i32], ptr %arg0, i32 0, i32 %merge0
  load i32, ptr %v20
  mul i32 %v9, 2
  store i32 %v10, ptr %v17
  add i32 %merge0, 1
  icmp slt i32 %v12, %arg2
  getelementptr i32, ptr %v17, i32 1
  getelementptr i32, ptr %v20, i32 1
  icmp ne ptr %v18, %v22
  br i1 %v23, label %while.body.0, label %while.end.1
while.end.1:
  ret i32 0
