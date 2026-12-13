entry:
  %v5 = icmp slt i32 0, %arg0
  %v21 = getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 2
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v28, %partial.18 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v31, %partial.18 ]
  %v33 = add i32 %merge1, 1
  %v34 = icmp slt i32 %v33, %arg0
  br i1 %v34, label %partial.18, label %partial.19
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %merge0, %partial.19 ], [ %v40, %partial.20 ]
  ret i32 %merge3
partial.18:
  %v23 = getelementptr [6 x i32], ptr %v21, i32 0, i32 %v33
  %v24 = load i32, ptr %v23
  %v25 = add i32 %merge0, %v24
  %v28 = add i32 %v33, 1
  %v29 = getelementptr [6 x i32], ptr %v21, i32 0, i32 %v28
  %v30 = load i32, ptr %v29
  %v31 = add i32 %v25, %v30
  br label %while.body.0
partial.19:
  %v35 = icmp slt i32 %merge1, %arg0
  br i1 %v35, label %partial.20, label %while.end.1
partial.20:
  %v38 = getelementptr [6 x i32], ptr %v21, i32 0, i32 %v33
  %v39 = load i32, ptr %v38
  %v40 = add i32 %merge0, %v39
  br label %while.end.1
