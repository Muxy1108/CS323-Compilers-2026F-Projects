entry:
  %v4 = icmp slt i32 0, %arg2
  %v16 = getelementptr [64 x i32], ptr %arg1, i32 0, i32 0
  %v19 = getelementptr [64 x i32], ptr %arg0, i32 0, i32 0
  %v22 = getelementptr i32, ptr %v16, i32 %arg2
  br i1 %v4, label %while.body.0, label %while.end.1
while.body.0:
  %v17 = phi ptr [ %v16, %entry ], [ %v18, %while.body.0 ]
  %v20 = phi ptr [ %v19, %entry ], [ %v21, %while.body.0 ]
  %v9 = load i32, ptr %v20
  %v10 = mul i32 %v9, 2
  store i32 %v10, ptr %v17
  %v18 = getelementptr i32, ptr %v17, i32 1
  %v21 = getelementptr i32, ptr %v20, i32 1
  %v23 = icmp ne ptr %v18, %v22
  br i1 %v23, label %while.body.0, label %while.end.1
while.end.1:
  ret i32 0
