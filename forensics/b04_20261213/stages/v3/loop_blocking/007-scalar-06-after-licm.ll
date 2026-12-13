entry:
  call i32 @read()
  icmp slt i32 0, %v1
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v54, %partial.38 ]
  add i32 %merge0, 1
  icmp slt i32 %v55, %v1
  br i1 %v56, label %partial.38, label %partial.39
while.end.1:
  getelementptr [1000000 x i32], ptr @spl.global.left, i32 0, i32 0
  load i32, ptr %v22
  call i32 @write(i32 %v23)
  getelementptr [1000000 x i32], ptr @spl.global.right, i32 0, i32 0
  load i32, ptr %v25
  call i32 @write(i32 %v26)
  sub i32 %v1, 1
  getelementptr [1000000 x i32], ptr @spl.global.left, i32 0, i32 %v29
  load i32, ptr %v30
  call i32 @write(i32 %v31)
  sub i32 %v1, 1
  getelementptr [1000000 x i32], ptr @spl.global.right, i32 0, i32 %v34
  load i32, ptr %v35
  call i32 @write(i32 %v36)
  ret i32 0
partial.38:
  getelementptr [1000000 x i32], ptr @spl.global.left, i32 0, i32 %merge0
  add i32 %merge0, 1
  store i32 %v42, ptr %v41
  getelementptr [1000000 x i32], ptr @spl.global.right, i32 0, i32 %merge0
  getelementptr [1000000 x i32], ptr @spl.global.left, i32 0, i32 %merge0
  load i32, ptr %v44
  add i32 %v45, %merge0
  store i32 %v46, ptr %v43
  add i32 %merge0, 1
  getelementptr [1000000 x i32], ptr @spl.global.left, i32 0, i32 %v47
  add i32 %v47, 1
  store i32 %v49, ptr %v48
  getelementptr [1000000 x i32], ptr @spl.global.right, i32 0, i32 %v47
  getelementptr [1000000 x i32], ptr @spl.global.left, i32 0, i32 %v47
  load i32, ptr %v51
  add i32 %v52, %v47
  store i32 %v53, ptr %v50
  add i32 %v47, 1
  br label %while.body.0
partial.39:
  icmp slt i32 %merge0, %v1
  br i1 %v57, label %partial.40, label %while.end.1
partial.40:
  getelementptr [1000000 x i32], ptr @spl.global.left, i32 0, i32 %merge0
  add i32 %merge0, 1
  store i32 %v59, ptr %v58
  getelementptr [1000000 x i32], ptr @spl.global.right, i32 0, i32 %merge0
  getelementptr [1000000 x i32], ptr @spl.global.left, i32 0, i32 %merge0
  load i32, ptr %v61
  add i32 %v62, %merge0
  store i32 %v63, ptr %v60
  add i32 %merge0, 1
  br label %while.end.1
