entry:
  %v7 = getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 2
  %v18 = getelementptr [6 x i32], ptr %v7, i32 0, i32 1
  %v21 = getelementptr i32, ptr %v18, i32 3
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v12, %while.body.0 ]
  %v19 = phi ptr [ %v18, %entry ], [ %v20, %while.body.0 ]
  %v11 = load i32, ptr %v19
  %v12 = add i32 %merge0, %v11
  %v20 = getelementptr i32, ptr %v19, i64 1
  %v22 = icmp ne ptr %v20, %v21
  br i1 %v22, label %while.body.0, label %while.end.1
while.end.1:
  ret i32 %v12
