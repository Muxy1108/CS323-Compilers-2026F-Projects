entry:
  call i32 @read()
  call i32 @read()
  icmp slt i32 0, %v1
  icmp slt i32 0, 4
  br i1 %v8, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v39, %while.end.3 ]
  phi i32 [ 0, %entry ], [ %v33, %while.end.3 ]
  lshr i32 %merge0, 31
  add i32 %merge0, %v11
  and i32 %v12, -2
  sub i32 %merge0, %v13
  getelementptr [2 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 %v14
  add i32 %v3, %merge0
  getelementptr [2 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 %v14
  getelementptr [4 x i32], ptr %v19, i32 0, i32 0
  getelementptr [4 x i32], ptr %v29, i32 0, i32 0
  getelementptr i32, ptr %v53, i32 4
  br label %while.body.2
while.body.2:
  phi i32 [ %merge13, %while.body.0 ], [ %v33, %while.body.2 ]
  phi i32 [ 0, %while.body.0 ], [ %v35, %while.body.2 ]
  phi ptr [ %v53, %while.body.0 ], [ %v55, %while.body.2 ]
  phi ptr [ %v56, %while.body.0 ], [ %v58, %while.body.2 ]
  add i32 %v24, %merge2
  store i32 %v26, ptr %v54
  getelementptr [4 x i32], ptr %v29, i32 0, i32 %merge2
  load i32, ptr %v57
  add i32 %merge5, %v32
  add i32 %merge2, 1
  icmp slt i32 %v35, 4
  getelementptr i32, ptr %v54, i32 1
  getelementptr i32, ptr %v57, i32 1
  icmp ne ptr %v55, %v59
  br i1 %v60, label %while.body.2, label %while.end.3
while.end.3:
  add i32 %merge0, 1
  icmp slt i32 %v39, %v1
  br i1 %v42, label %while.body.0, label %while.end.1
while.end.1:
  phi i32 [ 0, %entry ], [ %v33, %while.end.3 ]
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
