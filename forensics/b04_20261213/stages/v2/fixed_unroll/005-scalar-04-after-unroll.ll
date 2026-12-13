entry:
  call i32 @read()
  call i32 @read()
  icmp slt i32 0, %v1
  br i1 %v8, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v39, %while.end.3 ]
  phi i32 [ 0, %entry ], [ %v87, %while.end.3 ]
  lshr i32 %merge0, 31
  add i32 %merge0, %v11
  and i32 %v12, -2
  sub i32 %merge0, %v13
  icmp slt i32 0, 4
  br label %while.body.2
while.body.2:
  getelementptr [2 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 %v14
  getelementptr [4 x i32], ptr %v53, i32 0, i32 0
  add i32 %v3, %merge0
  add i32 %v55, 0
  store i32 %v56, ptr %v54
  getelementptr [2 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 %v14
  getelementptr [4 x i32], ptr %v57, i32 0, i32 0
  load i32, ptr %v58
  add i32 %merge13, %v59
  icmp slt i32 1, 4
  getelementptr [2 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 %v14
  getelementptr [4 x i32], ptr %v62, i32 0, i32 1
  add i32 %v3, %merge0
  add i32 %v64, 1
  store i32 %v65, ptr %v63
  getelementptr [2 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 %v14
  getelementptr [4 x i32], ptr %v66, i32 0, i32 1
  load i32, ptr %v67
  add i32 %v60, %v68
  icmp slt i32 2, 4
  getelementptr [2 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 %v14
  getelementptr [4 x i32], ptr %v71, i32 0, i32 2
  add i32 %v3, %merge0
  add i32 %v73, 2
  store i32 %v74, ptr %v72
  getelementptr [2 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 %v14
  getelementptr [4 x i32], ptr %v75, i32 0, i32 2
  load i32, ptr %v76
  add i32 %v69, %v77
  icmp slt i32 3, 4
  getelementptr [2 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 %v14
  getelementptr [4 x i32], ptr %v80, i32 0, i32 3
  add i32 %v3, %merge0
  add i32 %v82, 3
  store i32 %v83, ptr %v81
  getelementptr [2 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 %v14
  getelementptr [4 x i32], ptr %v84, i32 0, i32 3
  load i32, ptr %v85
  add i32 %v78, %v86
  icmp slt i32 4, 4
  br label %while.end.3
while.end.3:
  add i32 %merge0, 1
  icmp slt i32 %v39, %v1
  br i1 %v42, label %while.body.0, label %while.end.1
while.end.1:
  phi i32 [ 0, %entry ], [ %v87, %while.end.3 ]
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
