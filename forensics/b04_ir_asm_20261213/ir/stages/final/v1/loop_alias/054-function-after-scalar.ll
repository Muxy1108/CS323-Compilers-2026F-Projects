entry:
  %v7 = icmp slt i32 0, %arg0
  br i1 %v7, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v14, %while.body.0 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v11, %while.body.0 ]
  %v11 = add i32 %merge0, 7
  %v12 = call i32 @spl.fn.observe(i32 1)
  %v14 = add i32 %merge1, 1
  %v17 = icmp slt i32 %v14, %arg0
  br i1 %v17, label %while.body.0, label %while.end.1
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %v11, %while.body.0 ]
  ret i32 %merge3
