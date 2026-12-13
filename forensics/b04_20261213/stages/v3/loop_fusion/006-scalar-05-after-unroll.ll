entry:
  call i32 @read()
  icmp slt i32 0, %v1
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v51, %partial.43 ]
  add i32 %merge0, 1
  icmp slt i32 %v52, %v1
  br i1 %v53, label %partial.43, label %partial.44
while.end.1:
  icmp slt i32 0, %v1
  br i1 %v17, label %while.body.2, label %while.end.3
while.body.2:
  phi i32 [ 0, %while.end.1 ], [ %v66, %partial.58 ]
  add i32 %merge3, 1
  icmp slt i32 %v67, %v1
  br i1 %v68, label %partial.58, label %partial.59
while.end.3:
  getelementptr [1000000 x i32], ptr @spl.global.left, i32 0, i32 0
  load i32, ptr %v27
  call i32 @write(i32 %v28)
  getelementptr [1000000 x i32], ptr @spl.global.right, i32 0, i32 0
  load i32, ptr %v30
  call i32 @write(i32 %v31)
  sub i32 %v1, 1
  getelementptr [1000000 x i32], ptr @spl.global.left, i32 0, i32 %v34
  load i32, ptr %v35
  call i32 @write(i32 %v36)
  sub i32 %v1, 1
  getelementptr [1000000 x i32], ptr @spl.global.right, i32 0, i32 %v39
  load i32, ptr %v40
  call i32 @write(i32 %v41)
  ret i32 0
partial.43:
  getelementptr [1000000 x i32], ptr @spl.global.left, i32 0, i32 %merge0
  add i32 %merge0, 1
  store i32 %v47, ptr %v46
  add i32 %merge0, 1
  getelementptr [1000000 x i32], ptr @spl.global.left, i32 0, i32 %v48
  add i32 %v48, 1
  store i32 %v50, ptr %v49
  add i32 %v48, 1
  br label %while.body.0
partial.44:
  icmp slt i32 %merge0, %v1
  br i1 %v54, label %partial.45, label %while.end.1
partial.45:
  getelementptr [1000000 x i32], ptr @spl.global.left, i32 0, i32 %merge0
  add i32 %merge0, 1
  store i32 %v56, ptr %v55
  add i32 %merge0, 1
  br label %while.end.1
partial.58:
  getelementptr [1000000 x i32], ptr @spl.global.right, i32 0, i32 %merge3
  add i32 %merge3, 2
  store i32 %v62, ptr %v61
  add i32 %merge3, 1
  getelementptr [1000000 x i32], ptr @spl.global.right, i32 0, i32 %v63
  add i32 %v63, 2
  store i32 %v65, ptr %v64
  add i32 %v63, 1
  br label %while.body.2
partial.59:
  icmp slt i32 %merge3, %v1
  br i1 %v69, label %partial.60, label %while.end.3
partial.60:
  getelementptr [1000000 x i32], ptr @spl.global.right, i32 0, i32 %merge3
  add i32 %merge3, 2
  store i32 %v71, ptr %v70
  add i32 %merge3, 1
  br label %while.end.3
