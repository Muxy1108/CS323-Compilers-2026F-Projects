entry:
  %v5 = icmp slt i32 0, %arg0
  %v7 = getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 2
  %v18 = add i32 0, 1
  %v19 = getelementptr [6 x i32], ptr %v7, i32 0, i32 %v18
  %v22 = getelementptr i32, ptr %v19, i32 %arg0
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v12, %while.body.0 ]
  %v20 = phi ptr [ %v19, %entry ], [ %v21, %while.body.0 ]
  %v11 = load i32, ptr %v20
  %v12 = add i32 %merge0, %v11
  %v21 = getelementptr i32, ptr %v20, i32 1
  %v23 = icmp ne ptr %v21, %v22
  br i1 %v23, label %while.body.0, label %while.end.1
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %v12, %while.body.0 ]
  ret i32 %merge3
