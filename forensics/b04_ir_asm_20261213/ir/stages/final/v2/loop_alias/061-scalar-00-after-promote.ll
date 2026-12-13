entry:
  icmp slt i32 0, %arg0
  br i1 %v7, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 7, %entry ], [ %v18, %while.body.0 ]
  phi i32 [ 0, %entry ], [ %v14, %while.body.0 ]
  phi i32 [ 0, %entry ], [ %v11, %while.body.0 ]
  add i32 %merge0, %v18
  call i32 @spl.fn.observe(i32 1)
  add i32 %merge1, 1
  icmp slt i32 %v14, %arg0
  br i1 %v17, label %while.body.0, label %while.end.1
while.end.1:
  phi i32 [ 0, %entry ], [ %v11, %while.body.0 ]
  ret i32 %merge3
