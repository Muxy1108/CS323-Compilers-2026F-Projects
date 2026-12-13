entry:
  %v1 = alloca [2 x i32]
  %v2 = getelementptr [2 x i32], ptr %v1, i32 0, i32 0
  store i32 9, ptr %v2
  %v3 = getelementptr [2 x i32], ptr %v1, i32 0, i32 1
  store i32 3, ptr %v3
  %v8 = icmp slt i32 0, %arg0
  br i1 %v8, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v28, %while.body.0 ]
  %merge1 = phi i32 [ 0, %entry ], [ %v26, %while.body.0 ]
  %v10 = lshr i32 %merge0, 31
  %v11 = add i32 %merge0, %v10
  %v12 = and i32 %v11, -2
  %v13 = sub i32 %merge0, %v12
  %v14 = getelementptr [2 x i32], ptr %v1, i32 0, i32 %v13
  %v16 = lshr i32 %merge0, 31
  %v17 = add i32 %merge0, %v16
  %v18 = and i32 %v17, -2
  %v19 = sub i32 %merge0, %v18
  %v20 = getelementptr [2 x i32], ptr %v1, i32 0, i32 %v19
  %v21 = load i32, ptr %v20
  %v22 = add i32 %v21, 1
  store i32 %v22, ptr %v14
  %v24 = getelementptr [2 x i32], ptr %v1, i32 0, i32 0
  %v25 = load i32, ptr %v24
  %v26 = add i32 %merge1, %v25
  %v28 = add i32 %merge0, 1
  %v31 = icmp slt i32 %v28, %arg0
  br i1 %v31, label %while.body.0, label %while.end.1
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %v26, %while.body.0 ]
  ret i32 %merge3
