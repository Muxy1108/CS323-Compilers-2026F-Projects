entry:
  icmp slt i32 0, %arg0
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 2
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v28, %partial.18 ]
  phi i32 [ 0, %entry ], [ %v31, %partial.18 ]
  add i32 %merge1, 1
  icmp slt i32 %v33, %arg0
  br i1 %v34, label %partial.18, label %partial.19
while.end.1:
  phi i32 [ 0, %entry ], [ %merge0, %partial.19 ], [ %v40, %partial.20 ]
  ret i32 %merge3
partial.18:
  getelementptr [6 x i32], ptr %v21, i32 0, i32 %v33
  load i32, ptr %v23
  add i32 %merge0, %v24
  add i32 %v33, 1
  getelementptr [6 x i32], ptr %v21, i32 0, i32 %v28
  load i32, ptr %v29
  add i32 %v25, %v30
  br label %while.body.0
partial.19:
  icmp slt i32 %merge1, %arg0
  br i1 %v35, label %partial.20, label %while.end.1
partial.20:
  getelementptr [6 x i32], ptr %v21, i32 0, i32 %v33
  load i32, ptr %v38
  add i32 %merge0, %v39
  br label %while.end.1
