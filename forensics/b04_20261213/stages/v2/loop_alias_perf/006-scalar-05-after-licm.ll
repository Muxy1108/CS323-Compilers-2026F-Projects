entry:
  call i32 @read()
  getelementptr [4 x [8 x i32]], ptr @spl.global.data, i32 0, i32 2
  getelementptr [8 x i32], ptr %v2, i32 0, i32 3
  store i32 5, ptr %v3
  icmp slt i32 0, %v1
  getelementptr [4 x [8 x i32]], ptr @spl.global.data, i32 0, i32 2
  getelementptr [4 x [8 x i32]], ptr @spl.global.data, i32 0, i32 2
  getelementptr [8 x i32], ptr %v24, i32 0, i32 3
  getelementptr [8 x i32], ptr %v29, i32 0, i32 3
  load i32, ptr %v25
  load i32, ptr %v30
  br i1 %v8, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v33, %partial.21 ]
  phi i32 [ 0, %entry ], [ %v32, %partial.21 ]
  add i32 %merge1, 1
  icmp slt i32 %v34, %v1
  br i1 %v35, label %partial.21, label %partial.22
while.end.1:
  phi i32 [ 0, %entry ], [ %merge0, %partial.22 ], [ %v40, %partial.23 ]
  call i32 @write(i32 %merge3)
  ret i32 0
partial.21:
  add i32 %merge0, %v26
  add i32 %merge1, 1
  add i32 %v27, %v31
  add i32 %v28, 1
  br label %while.body.0
partial.22:
  icmp slt i32 %merge1, %v1
  br i1 %v36, label %partial.23, label %while.end.1
partial.23:
  getelementptr [4 x [8 x i32]], ptr @spl.global.data, i32 0, i32 2
  getelementptr [8 x i32], ptr %v37, i32 0, i32 3
  load i32, ptr %v38
  add i32 %merge0, %v39
  add i32 %merge1, 1
  br label %while.end.1
