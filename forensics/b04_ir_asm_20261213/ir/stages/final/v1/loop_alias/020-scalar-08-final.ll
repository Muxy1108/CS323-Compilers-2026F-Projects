entry:
  %v5 = call i32 @read()
  %v10 = icmp slt i32 0, %arg0
  br i1 %v10, label %while.body.0, label %while.end.1
while.body.0:
  %v29 = phi i32 [ %v5, %entry ], [ %v14, %while.body.0 ]
  %merge1 = phi i32 [ 0, %entry ], [ %v20, %while.body.0 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v18, %while.body.0 ]
  %v14 = add i32 %v29, 1
  %v18 = add i32 %merge0, 7
  %v20 = add i32 %merge1, 1
  %v23 = icmp slt i32 %v20, %arg0
  br i1 %v23, label %while.body.0, label %while.end.1
while.end.1:
  %v30 = phi i32 [ %v5, %entry ], [ %v14, %while.body.0 ]
  %merge3 = phi i32 [ 0, %entry ], [ %v18, %while.body.0 ]
  %v27 = add i32 %merge3, %v30
  ret i32 %v27
