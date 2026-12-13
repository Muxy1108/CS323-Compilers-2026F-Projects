entry:
  %v6 = icmp slt i32 0, %arg1
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  %merge2 = phi i32 [ 0, %entry ], [ %v14, %while.body.0 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v12, %while.body.0 ]
  %v9 = getelementptr [4 x [8 x i32]], ptr @spl.global.data, i32 0, i32 %arg0
  %v10 = getelementptr [8 x i32], ptr %v9, i32 0, i32 3
  %v11 = load i32, ptr %v10
  %v12 = add i32 %merge0, %v11
  %v14 = add i32 %merge2, 1
  %v17 = icmp slt i32 %v14, %arg1
  br i1 %v17, label %while.body.0, label %while.end.1
while.end.1:
  %merge4 = phi i32 [ 0, %entry ], [ %v12, %while.body.0 ]
  ret i32 %merge4
