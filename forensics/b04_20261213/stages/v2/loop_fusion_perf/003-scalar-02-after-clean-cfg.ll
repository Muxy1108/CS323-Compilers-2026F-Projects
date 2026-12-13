entry:
  call i32 @read()
  icmp slt i32 0, %v1
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v12, %while.body.0 ]
  phi i32 [ 0, %entry ], [ %v10, %while.body.0 ]
  mul i32 %merge1, 3
  add i32 %merge0, %v9
  add i32 %merge1, 1
  icmp slt i32 %v12, %v1
  br i1 %v15, label %while.body.0, label %while.end.1
while.end.1:
  phi i32 [ 0, %entry ], [ %v10, %while.body.0 ]
  icmp slt i32 0, %v1
  br i1 %v19, label %while.body.2, label %while.end.3
while.body.2:
  phi i32 [ 0, %while.end.1 ], [ %v25, %while.body.2 ]
  phi i32 [ 0, %while.end.1 ], [ %v23, %while.body.2 ]
  mul i32 %merge5, 5
  add i32 %merge4, %v22
  add i32 %merge5, 1
  icmp slt i32 %v25, %v1
  br i1 %v28, label %while.body.2, label %while.end.3
while.end.3:
  phi i32 [ 0, %while.end.1 ], [ %v23, %while.body.2 ]
  add i32 %merge9, %merge8
  call i32 @write(i32 %v31)
  ret i32 0
