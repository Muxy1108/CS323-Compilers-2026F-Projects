entry:
  %v5 = icmp slt i32 0, %arg0
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v14, %while.body.0 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v12, %while.body.0 ]
  %v7 = getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 2
  %v9 = add i32 %merge1, 1
  %v10 = getelementptr [6 x i32], ptr %v7, i32 0, i32 %v9
  %v11 = load i32, ptr %v10
  %v12 = add i32 %merge0, %v11
  %v14 = add i32 %merge1, 1
  %v17 = icmp slt i32 %v14, %arg0
  br i1 %v17, label %while.body.0, label %while.end.1
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %v12, %while.body.0 ]
  ret i32 %merge3
