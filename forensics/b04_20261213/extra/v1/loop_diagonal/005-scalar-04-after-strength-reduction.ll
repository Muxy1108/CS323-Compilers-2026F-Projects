entry:
  call i32 @read()
  icmp slt i32 0, %v1
  getelementptr [4 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 0
  getelementptr [4 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 0
  getelementptr [4 x i32], ptr %v44, i32 %v1
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v20, %while.body.0 ]
  phi ptr [ %v44, %entry ], [ %v46, %while.body.0 ]
  phi ptr [ %v47, %entry ], [ %v49, %while.body.0 ]
  getelementptr [4 x i32], ptr %v45, i32 0, i32 %merge0
  add i32 %merge0, 10
  store i32 %v11, ptr %v9
  getelementptr [4 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 %merge0
  add i32 %merge0, 1
  getelementptr [4 x i32], ptr %v48, i32 0, i32 %v15
  add i32 %merge0, 20
  store i32 %v18, ptr %v16
  add i32 %merge0, 1
  icmp slt i32 %v20, %v1
  getelementptr [4 x i32], ptr %v45, i32 1
  getelementptr [4 x i32], ptr %v48, i32 1
  icmp ne ptr %v46, %v50
  br i1 %v51, label %while.body.0, label %while.end.1
while.end.1:
  getelementptr [4 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 0
  getelementptr [4 x i32], ptr %v24, i32 0, i32 0
  load i32, ptr %v25
  call i32 @write(i32 %v26)
  getelementptr [4 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 1
  getelementptr [4 x i32], ptr %v28, i32 0, i32 1
  load i32, ptr %v29
  call i32 @write(i32 %v30)
  getelementptr [4 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 2
  getelementptr [4 x i32], ptr %v32, i32 0, i32 2
  load i32, ptr %v33
  call i32 @write(i32 %v34)
  getelementptr [4 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 2
  getelementptr [4 x i32], ptr %v36, i32 0, i32 3
  load i32, ptr %v37
  call i32 @write(i32 %v38)
  getelementptr [4 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 1
  getelementptr [4 x i32], ptr %v40, i32 0, i32 2
  load i32, ptr %v41
  call i32 @write(i32 %v42)
  ret i32 0
