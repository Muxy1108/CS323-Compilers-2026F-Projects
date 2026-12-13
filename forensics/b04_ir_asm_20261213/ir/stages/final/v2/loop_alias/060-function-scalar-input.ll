entry:
  %v1 = alloca [2 x i32]
  %v2 = getelementptr [2 x i32], ptr %v1, i32 0, i32 0
  store i32 7, ptr %v2
  %v7 = icmp slt i32 0, %arg0
  br i1 %v7, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v14, %while.body.0 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v11, %while.body.0 ]
  %v9 = getelementptr [2 x i32], ptr %v1, i32 0, i32 0
  %v10 = load i32, ptr %v9
  %v11 = add i32 %merge0, %v10
  %v12 = call i32 @spl.fn.observe(i32 1)
  %v14 = add i32 %merge1, 1
  %v17 = icmp slt i32 %v14, %arg0
  br i1 %v17, label %while.body.0, label %while.end.1
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %v11, %while.body.0 ]
  ret i32 %merge3
