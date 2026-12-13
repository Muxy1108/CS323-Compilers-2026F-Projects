entry:
  %v4 = icmp slt i32 0, %arg2
  br i1 %v4, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v12, %while.body.0 ]
  %v6 = getelementptr [64 x i32], ptr %arg1, i32 0, i32 %merge0
  %v8 = getelementptr [64 x i32], ptr %arg0, i32 0, i32 %merge0
  %v9 = load i32, ptr %v8
  %v10 = mul i32 %v9, 2
  store i32 %v10, ptr %v6
  %v12 = add i32 %merge0, 1
  %v15 = icmp slt i32 %v12, %arg2
  br i1 %v15, label %while.body.0, label %while.end.1
while.end.1:
  ret i32 0
