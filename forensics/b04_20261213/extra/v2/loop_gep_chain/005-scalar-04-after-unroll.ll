entry:
  call i32 @read()
  icmp slt i32 0, %v1
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v37, %while.end.5 ]
  phi i32 [ 0, %entry ], [ %v74, %while.end.5 ]
  icmp slt i32 0, 6
  br label %while.body.2
while.body.2:
  getelementptr [8 x [8 x i32]], ptr @spl.global.matrix, i32 0, i32 0
  add i32 0, 1
  getelementptr [8 x i32], ptr %v43, i32 0, i32 %v44
  add i32 %merge11, 0
  store i32 %v46, ptr %v45
  icmp slt i32 2, 6
  getelementptr [8 x [8 x i32]], ptr @spl.global.matrix, i32 0, i32 2
  add i32 2, 1
  getelementptr [8 x i32], ptr %v48, i32 0, i32 %v49
  add i32 %merge11, 2
  store i32 %v51, ptr %v50
  icmp slt i32 4, 6
  getelementptr [8 x [8 x i32]], ptr @spl.global.matrix, i32 0, i32 4
  add i32 4, 1
  getelementptr [8 x i32], ptr %v53, i32 0, i32 %v54
  add i32 %merge11, 4
  store i32 %v56, ptr %v55
  icmp slt i32 6, 6
  br label %while.end.3
while.end.3:
  icmp sge i32 4, 0
  br label %while.body.4
while.body.4:
  getelementptr [8 x [8 x i32]], ptr @spl.global.matrix, i32 0, i32 4
  add i32 4, 1
  getelementptr [8 x i32], ptr %v58, i32 0, i32 %v59
  load i32, ptr %v60
  add i32 %merge16, %v61
  icmp sge i32 2, 0
  getelementptr [8 x [8 x i32]], ptr @spl.global.matrix, i32 0, i32 2
  add i32 2, 1
  getelementptr [8 x i32], ptr %v64, i32 0, i32 %v65
  load i32, ptr %v66
  add i32 %v62, %v67
  icmp sge i32 0, 0
  getelementptr [8 x [8 x i32]], ptr @spl.global.matrix, i32 0, i32 0
  add i32 0, 1
  getelementptr [8 x i32], ptr %v70, i32 0, i32 %v71
  load i32, ptr %v72
  add i32 %v68, %v73
  icmp sge i32 -2, 0
  br label %while.end.5
while.end.5:
  add i32 %merge11, 1
  icmp slt i32 %v37, %v1
  br i1 %v40, label %while.body.0, label %while.end.1
while.end.1:
  phi i32 [ 0, %entry ], [ %v74, %while.end.5 ]
  call i32 @write(i32 %merge6)
  ret i32 0
