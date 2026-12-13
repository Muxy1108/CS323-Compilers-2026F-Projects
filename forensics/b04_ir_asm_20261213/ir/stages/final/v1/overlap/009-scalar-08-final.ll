entry:
  %v4 = icmp slt i32 0, %arg2
  %v17 = getelementptr [4096 x i32], ptr %arg1, i32 0, i32 0
  %v20 = getelementptr [4096 x i32], ptr %arg0, i32 0, i32 0
  %v23 = getelementptr i32, ptr %v17, i32 %arg2
  br i1 %v4, label %while.body.0, label %while.end.1
while.body.0:
  %v18 = phi ptr [ %v17, %entry ], [ %v19, %while.body.0 ]
  %v21 = phi ptr [ %v20, %entry ], [ %v22, %while.body.0 ]
  %v9 = load i32, ptr %v21
  %v10 = mul i32 %v9, 3
  %v11 = add i32 %v10, 1
  store i32 %v11, ptr %v18
  %v19 = getelementptr i32, ptr %v18, i32 1
  %v22 = getelementptr i32, ptr %v21, i32 1
  %v24 = icmp ne ptr %v19, %v23
  br i1 %v24, label %while.body.0, label %while.end.1
while.end.1:
  ret i32 0
