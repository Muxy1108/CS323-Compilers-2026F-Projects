entry:
  alloca [2 x i32]
  getelementptr [2 x i32], ptr %v1, i32 0, i32 0
  store i32 9, ptr %v2
  getelementptr [2 x i32], ptr %v1, i32 0, i32 1
  store i32 3, ptr %v3
  icmp slt i32 0, %arg0
  getelementptr [2 x i32], ptr %v1, i32 0, i32 0
  br i1 %v8, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v28, %while.body.0 ]
  phi i32 [ 0, %entry ], [ %v26, %while.body.0 ]
  lshr i32 %merge0, 31
  add i32 %merge0, %v10
  and i32 %v11, -2
  sub i32 %merge0, %v12
  getelementptr [2 x i32], ptr %v1, i32 0, i32 %v13
  lshr i32 %merge0, 31
  add i32 %merge0, %v16
  and i32 %v17, -2
  sub i32 %merge0, %v18
  getelementptr [2 x i32], ptr %v1, i32 0, i32 %v19
  load i32, ptr %v20
  add i32 %v21, 1
  store i32 %v22, ptr %v14
  load i32, ptr %v24
  add i32 %merge1, %v25
  add i32 %merge0, 1
  icmp slt i32 %v28, %arg0
  br i1 %v31, label %while.body.0, label %while.end.1
while.end.1:
  phi i32 [ 0, %entry ], [ %v26, %while.body.0 ]
  ret i32 %merge3
