entry:
  call i32 @read()
  icmp slt i32 0, %v1
  icmp slt i32 0, %v1
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.a, i32 0, i32 0
  getelementptr [1024 x i32], ptr %v64, i32 %v1
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v23, %while.end.3 ]
  phi ptr [ %v64, %entry ], [ %v66, %while.end.3 ]
  getelementptr [1024 x i32], ptr %v65, i32 0, i32 0
  getelementptr i32, ptr %v59, i32 %v1
  br i1 %v9, label %while.body.2, label %while.end.3
while.body.2:
  phi i32 [ 0, %while.body.0 ], [ %v18, %while.body.2 ]
  phi ptr [ %v59, %while.body.0 ], [ %v61, %while.body.2 ]
  add i32 %merge14, %merge2
  store i32 %v16, ptr %v60
  add i32 %merge2, 1
  icmp slt i32 %v18, %v1
  getelementptr i32, ptr %v60, i32 1
  icmp ne ptr %v61, %v62
  br i1 %v63, label %while.body.2, label %while.end.3
while.end.3:
  add i32 %merge14, 1
  icmp slt i32 %v23, %v1
  getelementptr [1024 x i32], ptr %v65, i32 1
  icmp ne ptr %v66, %v67
  br i1 %v68, label %while.body.0, label %while.end.1
while.end.1:
  icmp slt i32 0, %v1
  icmp slt i32 0, %v1
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.a, i32 0, i32 0
  getelementptr [1024 x i32], ptr %v77, i32 %v1
  br i1 %v29, label %while.body.4, label %while.end.5
while.body.4:
  phi i32 [ 0, %while.end.1 ], [ %v49, %while.end.7 ]
  phi ptr [ %v77, %while.end.1 ], [ %v79, %while.end.7 ]
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.b, i32 0, i32 0
  getelementptr [1024 x i32], ptr %v78, i32 0, i32 0
  getelementptr [1024 x i32], ptr %v69, i32 %v1
  br i1 %v33, label %while.body.6, label %while.end.7
while.body.6:
  phi i32 [ 0, %while.body.4 ], [ %v44, %while.body.6 ]
  phi ptr [ %v69, %while.body.4 ], [ %v71, %while.body.6 ]
  phi ptr [ %v72, %while.body.4 ], [ %v74, %while.body.6 ]
  getelementptr [1024 x i32], ptr %v70, i32 0, i32 %merge15
  getelementptr [1024 x i32], ptr %v78, i32 0, i32 %merge8
  load i32, ptr %v73
  store i32 %v42, ptr %v37
  add i32 %merge8, 1
  icmp slt i32 %v44, %v1
  getelementptr [1024 x i32], ptr %v70, i32 1
  getelementptr i32, ptr %v73, i32 1
  icmp ne ptr %v71, %v75
  br i1 %v76, label %while.body.6, label %while.end.7
while.end.7:
  add i32 %merge15, 1
  icmp slt i32 %v49, %v1
  getelementptr [1024 x i32], ptr %v78, i32 1
  icmp ne ptr %v79, %v80
  br i1 %v81, label %while.body.4, label %while.end.5
while.end.5:
  sub i32 %v1, 1
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.b, i32 0, i32 %v54
  getelementptr [1024 x i32], ptr %v55, i32 0, i32 0
  load i32, ptr %v56
  call i32 @write(i32 %v57)
  ret i32 0
