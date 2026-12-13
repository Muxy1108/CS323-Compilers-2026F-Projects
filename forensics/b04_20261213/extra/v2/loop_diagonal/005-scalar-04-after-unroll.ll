entry:
  call i32 @read()
  icmp slt i32 0, %v1
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v62, %partial.44 ]
  add i32 %merge0, 1
  icmp slt i32 %v63, %v1
  br i1 %v64, label %partial.44, label %partial.45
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
partial.44:
  getelementptr [4 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 %merge0
  getelementptr [4 x i32], ptr %v47, i32 0, i32 %merge0
  add i32 %merge0, 10
  store i32 %v49, ptr %v48
  getelementptr [4 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 %merge0
  add i32 %merge0, 1
  getelementptr [4 x i32], ptr %v50, i32 0, i32 %v51
  add i32 %merge0, 20
  store i32 %v53, ptr %v52
  add i32 %merge0, 1
  getelementptr [4 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 %v54
  getelementptr [4 x i32], ptr %v55, i32 0, i32 %v54
  add i32 %v54, 10
  store i32 %v57, ptr %v56
  getelementptr [4 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 %v54
  add i32 %v54, 1
  getelementptr [4 x i32], ptr %v58, i32 0, i32 %v59
  add i32 %v54, 20
  store i32 %v61, ptr %v60
  add i32 %v54, 1
  br label %while.body.0
partial.45:
  icmp slt i32 %merge0, %v1
  br i1 %v65, label %partial.46, label %while.end.1
partial.46:
  getelementptr [4 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 %merge0
  getelementptr [4 x i32], ptr %v66, i32 0, i32 %merge0
  add i32 %merge0, 10
  store i32 %v68, ptr %v67
  getelementptr [4 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 %merge0
  add i32 %merge0, 1
  getelementptr [4 x i32], ptr %v69, i32 0, i32 %v70
  add i32 %merge0, 20
  store i32 %v72, ptr %v71
  add i32 %merge0, 1
  br label %while.end.1
