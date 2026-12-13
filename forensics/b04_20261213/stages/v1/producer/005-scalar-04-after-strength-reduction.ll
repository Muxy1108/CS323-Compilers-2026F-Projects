entry:
  call i32 @read()
  call i32 @read()
  icmp slt i32 0, 4096
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 0
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 0
  getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 0
  getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 0
  getelementptr i32, ptr %v81, i32 4096
  br label %while.body.0
while.body.0:
  phi i32 [ 0, %entry ], [ %v30, %while.body.0 ]
  phi ptr [ %v81, %entry ], [ %v83, %while.body.0 ]
  phi ptr [ %v84, %entry ], [ %v86, %while.body.0 ]
  phi ptr [ %v87, %entry ], [ %v89, %while.body.0 ]
  phi ptr [ %v90, %entry ], [ %v92, %while.body.0 ]
  store i32 %merge0, ptr %v82
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 %merge0
  sub i32 %v3, %merge0
  store i32 %v19, ptr %v85
  getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 %merge0
  add i32 %merge0, 1
  store i32 %v23, ptr %v88
  getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 %merge0
  add i32 %v3, %merge0
  store i32 %v28, ptr %v91
  add i32 %merge0, 1
  icmp slt i32 %v30, 4096
  getelementptr i32, ptr %v82, i32 1
  getelementptr i32, ptr %v85, i32 1
  getelementptr i32, ptr %v88, i32 1
  getelementptr i32, ptr %v91, i32 1
  icmp ne ptr %v83, %v93
  br i1 %v94, label %while.body.0, label %while.end.1
while.end.1:
  icmp slt i32 0, %v1
  icmp slt i32 0, %v3
  icmp slt i32 0, %v3
  br i1 %v35, label %while.body.2, label %while.end.3
while.body.2:
  phi i32 [ 0, %while.end.1 ], [ %v64, %while.end.7 ]
  phi i32 [ 0, %while.end.1 ], [ %merge32, %while.end.7 ]
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 0
  getelementptr i32, ptr %v95, i32 %v3
  br i1 %v38, label %while.body.4, label %while.end.5
while.body.4:
  phi i32 [ 0, %while.body.2 ], [ %v45, %while.body.4 ]
  phi ptr [ %v95, %while.body.2 ], [ %v97, %while.body.4 ]
  add i32 %merge5, %merge27
  store i32 %v43, ptr %v96
  add i32 %merge5, 1
  icmp slt i32 %v45, %v3
  getelementptr i32, ptr %v96, i32 1
  icmp ne ptr %v97, %v98
  br i1 %v99, label %while.body.4, label %while.end.5
while.end.5:
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 0
  getelementptr i32, ptr %v100, i32 %v3
  br i1 %v51, label %while.body.6, label %while.end.7
while.body.6:
  phi i32 [ 0, %while.end.5 ], [ %v59, %while.body.6 ]
  phi i32 [ %merge33, %while.end.5 ], [ %v57, %while.body.6 ]
  phi ptr [ %v100, %while.end.5 ], [ %v102, %while.body.6 ]
  load i32, ptr %v101
  mul i32 %v55, 3
  add i32 %merge9, %v56
  add i32 %merge10, 1
  icmp slt i32 %v59, %v3
  getelementptr i32, ptr %v101, i32 1
  icmp ne ptr %v102, %v103
  br i1 %v104, label %while.body.6, label %while.end.7
while.end.7:
  phi i32 [ %merge33, %while.end.5 ], [ %v57, %while.body.6 ]
  add i32 %merge27, 1
  icmp slt i32 %v64, %v1
  br i1 %v67, label %while.body.2, label %while.end.3
while.end.3:
  phi i32 [ 0, %while.end.1 ], [ %merge32, %while.end.7 ]
  add i32 %merge14, 1
  add i32 %v70, 2
  add i32 %v72, 3
  call i32 @write(i32 %v74)
  sub i32 %v3, 1
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v77
  load i32, ptr %v78
  call i32 @write(i32 %v79)
  ret i32 0
