entry:
  %v5 = call i32 @read()
  %v10 = icmp slt i32 0, %arg0
  br i1 %v10, label %while.body.0, label %while.end.1
while.body.0:
  %v29 = phi i32 [ %v5, %entry ], [ %v37, %partial.31 ]
  %merge1 = phi i32 [ 0, %entry ], [ %v39, %partial.31 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v38, %partial.31 ]
  %v40 = add i32 %merge1, 1
  %v41 = icmp slt i32 %v40, %arg0
  br i1 %v41, label %partial.31, label %partial.32
while.end.1:
  %v30 = phi i32 [ %v5, %entry ], [ %v29, %partial.32 ], [ %v43, %partial.33 ]
  %merge3 = phi i32 [ 0, %entry ], [ %merge0, %partial.32 ], [ %v44, %partial.33 ]
  %v27 = add i32 %merge3, %v30
  ret i32 %v27
partial.31:
  %v34 = add i32 %v29, 1
  %v35 = add i32 %merge0, 7
  %v37 = add i32 %v34, 1
  %v38 = add i32 %v35, 7
  %v39 = add i32 %v40, 1
  br label %while.body.0
partial.32:
  %v42 = icmp slt i32 %merge1, %arg0
  br i1 %v42, label %partial.33, label %while.end.1
partial.33:
  %v43 = add i32 %v29, 1
  %v44 = add i32 %merge0, 7
  br label %while.end.1
