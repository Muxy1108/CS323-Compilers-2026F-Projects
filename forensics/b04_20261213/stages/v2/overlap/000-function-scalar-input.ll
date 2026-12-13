entry:
  %v4 = icmp slt i32 0, %arg2
  br i1 %v4, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v13, %while.body.0 ]
  %v6 = getelementptr [4096 x i32], ptr %arg1, i32 0, i32 %merge0
  %v8 = getelementptr [4096 x i32], ptr %arg0, i32 0, i32 %merge0
  %v9 = load i32, ptr %v8
  %v10 = mul i32 %v9, 3
  %v11 = add i32 %v10, 1
  store i32 %v11, ptr %v6
  %v13 = add i32 %merge0, 1
  %v16 = icmp slt i32 %v13, %arg2
  br i1 %v16, label %while.body.0, label %while.end.1
while.end.1:
  ret i32 0
