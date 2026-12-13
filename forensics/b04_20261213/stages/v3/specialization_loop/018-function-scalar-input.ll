entry:
  %v1 = call i32 @read()
  %v6 = icmp slt i32 0, %v1
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v12, %while.body.0 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v10, %while.body.0 ]
  %v9 = call i32 @spl.fn.pick(i32 %merge1, i32 1)
  %v10 = add i32 %merge0, %v9
  %v12 = add i32 %merge1, 1
  %v15 = icmp slt i32 %v12, %v1
  br i1 %v15, label %while.body.0, label %while.end.1
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %v10, %while.body.0 ]
  %v17 = call i32 @write(i32 %merge3)
  ret i32 0
