entry:
  call i32 @read()
  call i32 @read()
  icmp slt i32 0, %v1
  br i1 %v8, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v39, %while.end.3 ]
  phi i32 [ 0, %entry ], [ %merge14, %while.end.3 ]
  lshr i32 %merge0, 31
  add i32 %merge0, %v11
  and i32 %v12, -2
  sub i32 %merge0, %v13
  icmp slt i32 0, 4
  br i1 %v17, label %while.body.2, label %while.end.3
while.body.2:
  phi i32 [ %merge13, %while.body.0 ], [ %v33, %while.body.2 ]
  phi i32 [ 0, %while.body.0 ], [ %v35, %while.body.2 ]
  getelementptr [2 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 %v14
  getelementptr [4 x i32], ptr %v19, i32 0, i32 %merge2
  add i32 %v3, %merge0
  add i32 %v24, %merge2
  store i32 %v26, ptr %v21
  getelementptr [2 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 %v14
  getelementptr [4 x i32], ptr %v29, i32 0, i32 %merge2
  load i32, ptr %v31
  add i32 %merge5, %v32
  add i32 %merge2, 1
  icmp slt i32 %v35, 4
  br i1 %v37, label %while.body.2, label %while.end.3
while.end.3:
  phi i32 [ %merge13, %while.body.0 ], [ %v33, %while.body.2 ]
  add i32 %merge0, 1
  icmp slt i32 %v39, %v1
  br i1 %v42, label %while.body.0, label %while.end.1
while.end.1:
  phi i32 [ 0, %entry ], [ %merge14, %while.end.3 ]
  call i32 @write(i32 %merge8)
  getelementptr [2 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 0
  getelementptr [4 x i32], ptr %v45, i32 0, i32 0
  load i32, ptr %v46
  call i32 @write(i32 %v47)
  getelementptr [2 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 1
  getelementptr [4 x i32], ptr %v49, i32 0, i32 3
  load i32, ptr %v50
  call i32 @write(i32 %v51)
  ret i32 0
