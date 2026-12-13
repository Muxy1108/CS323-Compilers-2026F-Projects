entry:
  call i32 @read()
  call i32 @read()
  icmp slt i32 0, 4096
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 0
  getelementptr i32, ptr %v90, i32 4096
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 0
  getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 0
  getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 0
  br label %while.body.0
while.body.0:
  phi i32 [ 0, %entry ], [ %v30, %while.body.0 ]
  phi ptr [ %v90, %entry ], [ %v92, %while.body.0 ]
  phi ptr [ %v95, %entry ], [ %v97, %while.body.0 ]
  phi ptr [ %v98, %entry ], [ %v100, %while.body.0 ]
  phi ptr [ %v101, %entry ], [ %v103, %while.body.0 ]
  store i32 %merge0, ptr %v91
  sub i32 %v3, %merge0
  store i32 %v19, ptr %v96
  add i32 %merge0, 1
  store i32 %v23, ptr %v99
  add i32 %v3, %merge0
  store i32 %v28, ptr %v102
  add i32 %merge0, 1
  icmp slt i32 %v30, 4096
  getelementptr i32, ptr %v91, i64 1
  icmp ne ptr %v92, %v93
  getelementptr i32, ptr %v96, i64 1
  getelementptr i32, ptr %v99, i64 1
  getelementptr i32, ptr %v102, i64 1
  br i1 %v94, label %while.body.0, label %while.end.1
while.end.1:
  icmp slt i32 0, %v1
  icmp slt i32 1, %v3
  br i1 %v35, label %while.body.2, label %while.end.3
while.body.2:
  phi i32 [ 0, %while.end.1 ], [ %v52, %while.end.5 ]
  phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  br i1 %v38, label %while.body.4, label %while.end.5
while.body.4:
  phi i32 [ 1, %while.body.2 ], [ %v81, %partial.69 ]
  phi i32 [ %merge23, %while.body.2 ], [ %v80, %partial.69 ]
  add i32 %merge7, 1
  icmp slt i32 %v82, %v3
  br i1 %v83, label %partial.69, label %partial.70
while.end.5:
  phi i32 [ %merge23, %while.body.2 ], [ %merge5, %partial.70 ], [ %v88, %partial.71 ]
  add i32 %merge21, 1
  icmp slt i32 %v52, %v1
  br i1 %v55, label %while.body.2, label %while.end.3
while.end.3:
  phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  add i32 %merge10, 1
  add i32 %v58, 2
  add i32 %v60, 3
  call i32 @write(i32 %v62)
  sub i32 %v3, 1
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v65
  load i32, ptr %v66
  call i32 @write(i32 %v67)
  ret i32 0
partial.69:
  sub i32 %v3, %merge7
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v72
  load i32, ptr %v73
  add i32 %merge5, %v74
  add i32 %merge7, 1
  sub i32 %v3, %v76
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v77
  load i32, ptr %v78
  add i32 %v75, %v79
  add i32 %v76, 1
  br label %while.body.4
partial.70:
  icmp slt i32 %merge7, %v3
  br i1 %v84, label %partial.71, label %while.end.5
partial.71:
  sub i32 %v3, %merge7
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v85
  load i32, ptr %v86
  add i32 %merge5, %v87
  add i32 %merge7, 1
  br label %while.end.5
