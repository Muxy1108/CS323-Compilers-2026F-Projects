entry:
  %v1 = alloca [2 x i32]
  %v2 = alloca [2 x i32]
  %v3 = getelementptr [2 x i32], ptr %v1, i32 0, i32 0
  store i32 7, ptr %v3
  %v4 = getelementptr [2 x i32], ptr %v2, i32 0, i32 0
  %v5 = call i32 @read()
  store i32 %v5, ptr %v4
  %v10 = icmp slt i32 0, %arg0
  br i1 %v10, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v20, %while.body.0 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v18, %while.body.0 ]
  %v11 = getelementptr [2 x i32], ptr %v2, i32 0, i32 0
  %v12 = getelementptr [2 x i32], ptr %v2, i32 0, i32 0
  %v13 = load i32, ptr %v12
  %v14 = add i32 %v13, 1
  store i32 %v14, ptr %v11
  %v16 = getelementptr [2 x i32], ptr %v1, i32 0, i32 0
  %v17 = load i32, ptr %v16
  %v18 = add i32 %merge0, %v17
  %v20 = add i32 %merge1, 1
  %v23 = icmp slt i32 %v20, %arg0
  br i1 %v23, label %while.body.0, label %while.end.1
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %v18, %while.body.0 ]
  %v25 = getelementptr [2 x i32], ptr %v2, i32 0, i32 0
  %v26 = load i32, ptr %v25
  %v27 = add i32 %merge3, %v26
  ret i32 %v27
