entry:
  call i32 @read()
  icmp slt i32 0, %v1
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v23, %while.end.3 ]
  icmp slt i32 0, %v1
  br i1 %v9, label %while.body.2, label %while.end.3
while.body.2:
  phi i32 [ 0, %while.body.0 ], [ %v69, %partial.59 ]
  add i32 %merge2, 1
  icmp slt i32 %v70, %v1
  br i1 %v71, label %partial.59, label %partial.60
while.end.3:
  add i32 %merge14, 1
  icmp slt i32 %v23, %v1
  br i1 %v26, label %while.body.0, label %while.end.1
while.end.1:
  icmp slt i32 0, %v1
  br i1 %v29, label %while.body.4, label %while.end.5
while.body.4:
  phi i32 [ 0, %while.end.1 ], [ %v49, %while.end.7 ]
  icmp slt i32 0, %v1
  br i1 %v33, label %while.body.6, label %while.end.7
while.body.6:
  phi i32 [ 0, %while.body.4 ], [ %v91, %partial.77 ]
  add i32 %merge8, 1
  icmp slt i32 %v92, %v1
  br i1 %v93, label %partial.77, label %partial.78
while.end.7:
  add i32 %merge15, 1
  icmp slt i32 %v49, %v1
  br i1 %v52, label %while.body.4, label %while.end.5
while.end.5:
  sub i32 %v1, 1
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.b, i32 0, i32 %v54
  getelementptr [1024 x i32], ptr %v55, i32 0, i32 0
  load i32, ptr %v56
  call i32 @write(i32 %v57)
  ret i32 0
partial.59:
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.a, i32 0, i32 %merge14
  getelementptr [1024 x i32], ptr %v62, i32 0, i32 %merge2
  add i32 %merge14, %merge2
  store i32 %v64, ptr %v63
  add i32 %merge2, 1
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.a, i32 0, i32 %merge14
  getelementptr [1024 x i32], ptr %v66, i32 0, i32 %v65
  add i32 %merge14, %v65
  store i32 %v68, ptr %v67
  add i32 %v65, 1
  br label %while.body.2
partial.60:
  icmp slt i32 %merge2, %v1
  br i1 %v72, label %partial.61, label %while.end.3
partial.61:
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.a, i32 0, i32 %merge14
  getelementptr [1024 x i32], ptr %v73, i32 0, i32 %merge2
  add i32 %merge14, %merge2
  store i32 %v75, ptr %v74
  add i32 %merge2, 1
  br label %while.end.3
partial.77:
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.b, i32 0, i32 %merge8
  getelementptr [1024 x i32], ptr %v80, i32 0, i32 %merge15
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.a, i32 0, i32 %merge15
  getelementptr [1024 x i32], ptr %v82, i32 0, i32 %merge8
  load i32, ptr %v83
  store i32 %v84, ptr %v81
  add i32 %merge8, 1
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.b, i32 0, i32 %v85
  getelementptr [1024 x i32], ptr %v86, i32 0, i32 %merge15
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.a, i32 0, i32 %merge15
  getelementptr [1024 x i32], ptr %v88, i32 0, i32 %v85
  load i32, ptr %v89
  store i32 %v90, ptr %v87
  add i32 %v85, 1
  br label %while.body.6
partial.78:
  icmp slt i32 %merge8, %v1
  br i1 %v94, label %partial.79, label %while.end.7
partial.79:
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.b, i32 0, i32 %merge8
  getelementptr [1024 x i32], ptr %v95, i32 0, i32 %merge15
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.a, i32 0, i32 %merge15
  getelementptr [1024 x i32], ptr %v97, i32 0, i32 %merge8
  load i32, ptr %v98
  store i32 %v99, ptr %v96
  add i32 %merge8, 1
  br label %while.end.7
