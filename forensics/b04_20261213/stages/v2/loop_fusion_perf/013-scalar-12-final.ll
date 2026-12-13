entry:
  %v1 = call i32 @read()
  %v6 = icmp slt i32 0, %v1
  br i1 %v6, label %while.body.0, label %while.end.3
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v35, %while.body.0 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v34, %while.body.0 ]
  %merge4 = phi i32 [ 0, %entry ], [ %v38, %while.body.0 ]
  %v33 = mul i32 %merge1, 3
  %v34 = add i32 %merge0, %v33
  %v35 = add i32 %merge1, 1
  %v36 = icmp slt i32 %v35, %v1
  %v37 = mul i32 %merge1, 5
  %v38 = add i32 %merge4, %v37
  br i1 %v36, label %while.body.0, label %while.end.3
while.end.3:
  %v40 = phi i32 [ 0, %entry ], [ %v34, %while.body.0 ]
  %merge8 = phi i32 [ 0, %entry ], [ %v38, %while.body.0 ]
  %v31 = add i32 %v40, %merge8
  %v32 = call i32 @write(i32 %v31)
  ret i32 0
