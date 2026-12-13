entry:
  %v6 = icmp slt i32 0, %arg1
  %v21 = getelementptr [4 x [8 x i32]], ptr @spl.global.data, i32 0, i32 %arg0
  %v22 = getelementptr [8 x i32], ptr %v21, i32 0, i32 3
  %v23 = load i32, ptr %v22
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  %merge2 = phi i32 [ 0, %entry ], [ %v30, %partial.18 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v29, %partial.18 ]
  %v31 = add i32 %merge2, 1
  %v32 = icmp slt i32 %v31, %arg1
  br i1 %v32, label %partial.18, label %partial.19
while.end.1:
  %merge4 = phi i32 [ 0, %entry ], [ %merge0, %partial.19 ], [ %v37, %partial.20 ]
  ret i32 %merge4
partial.18:
  %v24 = add i32 %merge0, %v23
  %v29 = add i32 %v24, %v23
  %v30 = add i32 %v31, 1
  br label %while.body.0
partial.19:
  %v33 = icmp slt i32 %merge2, %arg1
  br i1 %v33, label %partial.20, label %while.end.1
partial.20:
  %v36 = load i32, ptr %v22
  %v37 = add i32 %merge0, %v36
  br label %while.end.1
