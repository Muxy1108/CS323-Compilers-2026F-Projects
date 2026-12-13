entry:
  call i32 @read()
  icmp slt i32 0, %v1
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v37, %while.end.5 ]
  phi i32 [ 0, %entry ], [ %merge15, %while.end.5 ]
  icmp slt i32 0, 6
  br i1 %v9, label %while.body.2, label %while.end.3
while.body.2:
  phi i32 [ 0, %while.body.0 ], [ %v19, %while.body.2 ]
  getelementptr [8 x [8 x i32]], ptr @spl.global.matrix, i32 0, i32 %merge0
  add i32 %merge0, 1
  getelementptr [8 x i32], ptr %v11, i32 0, i32 %v13
  add i32 %merge11, %merge0
  store i32 %v17, ptr %v14
  add i32 %merge0, 2
  icmp slt i32 %v19, 6
  br i1 %v21, label %while.body.2, label %while.end.3
while.end.3:
  icmp sge i32 4, 0
  br i1 %v23, label %while.body.4, label %while.end.5
while.body.4:
  phi i32 [ %merge16, %while.end.3 ], [ %v31, %while.body.4 ]
  phi i32 [ 4, %while.end.3 ], [ %v33, %while.body.4 ]
  getelementptr [8 x [8 x i32]], ptr @spl.global.matrix, i32 0, i32 %merge3
  add i32 %merge3, 1
  getelementptr [8 x i32], ptr %v26, i32 0, i32 %v28
  load i32, ptr %v29
  add i32 %merge2, %v30
  sub i32 %merge3, 2
  icmp sge i32 %v33, 0
  br i1 %v35, label %while.body.4, label %while.end.5
while.end.5:
  phi i32 [ %merge16, %while.end.3 ], [ %v31, %while.body.4 ]
  add i32 %merge11, 1
  icmp slt i32 %v37, %v1
  br i1 %v40, label %while.body.0, label %while.end.1
while.end.1:
  phi i32 [ 0, %entry ], [ %merge15, %while.end.5 ]
  call i32 @write(i32 %merge6)
  ret i32 0
