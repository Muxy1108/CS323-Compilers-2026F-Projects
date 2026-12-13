entry:
  call i32 @read()
  icmp slt i32 0, %v1
  br i1 %v6, label %while.body.0, label %while.end.3
while.body.0:
  phi i32 [ 0, %entry ], [ %v35, %while.body.0 ]
  phi i32 [ 0, %entry ], [ %v34, %while.body.0 ]
  phi i32 [ 0, %entry ], [ %v38, %while.body.0 ]
  mul i32 %merge1, 3
  add i32 %merge0, %v33
  add i32 %merge1, 1
  icmp slt i32 %v35, %v1
  mul i32 %merge1, 5
  add i32 %merge4, %v37
  add i32 %merge1, 1
  br i1 %v36, label %while.body.0, label %while.end.3
while.end.3:
  phi i32 [ 0, %entry ], [ %v34, %while.body.0 ]
  phi i32 [ 0, %entry ], [ %v38, %while.body.0 ]
  add i32 %v40, %merge8
  call i32 @write(i32 %v31)
  ret i32 0
