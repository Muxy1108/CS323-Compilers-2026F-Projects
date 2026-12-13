entry:
  icmp slt i32 0, %arg1
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v30, %partial.18 ]
  phi i32 [ 0, %entry ], [ %v29, %partial.18 ]
  add i32 %merge2, 1
  icmp slt i32 %v31, %arg1
  br i1 %v32, label %partial.18, label %partial.19
while.end.1:
  phi i32 [ 0, %entry ], [ %merge0, %partial.19 ], [ %v37, %partial.20 ]
  ret i32 %merge4
partial.18:
  getelementptr [4 x [8 x i32]], ptr @spl.global.data, i32 0, i32 %arg0
  getelementptr [8 x i32], ptr %v21, i32 0, i32 3
  load i32, ptr %v22
  add i32 %merge0, %v23
  add i32 %merge2, 1
  getelementptr [4 x [8 x i32]], ptr @spl.global.data, i32 0, i32 %arg0
  getelementptr [8 x i32], ptr %v26, i32 0, i32 3
  load i32, ptr %v27
  add i32 %v24, %v28
  add i32 %v25, 1
  br label %while.body.0
partial.19:
  icmp slt i32 %merge2, %arg1
  br i1 %v33, label %partial.20, label %while.end.1
partial.20:
  getelementptr [4 x [8 x i32]], ptr @spl.global.data, i32 0, i32 %arg0
  getelementptr [8 x i32], ptr %v34, i32 0, i32 3
  load i32, ptr %v35
  add i32 %merge0, %v36
  add i32 %merge2, 1
  br label %while.end.1
