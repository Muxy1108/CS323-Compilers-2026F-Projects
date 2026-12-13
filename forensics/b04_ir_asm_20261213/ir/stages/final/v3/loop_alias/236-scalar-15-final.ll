entry:
  %v7 = icmp slt i32 0, %arg0
  br i1 %v7, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v26, %partial.18 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v24, %partial.18 ]
  %v27 = add i32 %merge1, 1
  %v28 = icmp slt i32 %v27, %arg0
  br i1 %v28, label %partial.18, label %partial.19
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %merge0, %partial.19 ], [ %v30, %partial.20 ]
  ret i32 %merge3
partial.18:
  %v21 = add i32 %merge0, 7
  %v32 = call i32 @write(i32 1)
  %v24 = add i32 %v21, 7
  %v33 = call i32 @write(i32 1)
  %v26 = add i32 %v27, 1
  br label %while.body.0
partial.19:
  %v29 = icmp slt i32 %merge1, %arg0
  br i1 %v29, label %partial.20, label %while.end.1
partial.20:
  %v30 = add i32 %merge0, 7
  %v34 = call i32 @write(i32 1)
  br label %while.end.1
