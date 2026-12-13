entry:
  call i32 @read()
  call i32 @read()
  icmp slt i32 0, 4096
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 0
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 0
  getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 0
  getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 0
  getelementptr i32, ptr %v72, i32 4096
  br label %while.body.0
while.body.0:
  phi i32 [ 0, %entry ], [ %v30, %while.body.0 ]
  phi ptr [ %v72, %entry ], [ %v74, %while.body.0 ]
  phi ptr [ %v75, %entry ], [ %v77, %while.body.0 ]
  phi ptr [ %v78, %entry ], [ %v80, %while.body.0 ]
  phi ptr [ %v81, %entry ], [ %v83, %while.body.0 ]
  store i32 %merge0, ptr %v73
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 %merge0
  sub i32 %v3, %merge0
  store i32 %v19, ptr %v76
  getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 %merge0
  add i32 %merge0, 1
  store i32 %v23, ptr %v79
  getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 %merge0
  add i32 %v3, %merge0
  store i32 %v28, ptr %v82
  add i32 %merge0, 1
  icmp slt i32 %v30, 4096
  getelementptr i32, ptr %v73, i32 1
  getelementptr i32, ptr %v76, i32 1
  getelementptr i32, ptr %v79, i32 1
  getelementptr i32, ptr %v82, i32 1
  icmp ne ptr %v74, %v84
  br i1 %v85, label %while.body.0, label %while.end.1
while.end.1:
  icmp slt i32 0, %v1
  icmp slt i32 1, %v3
  br i1 %v35, label %while.body.2, label %while.end.3
while.body.2:
  phi i32 [ 0, %while.end.1 ], [ %v55, %while.end.5 ]
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 1
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 1
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 1
  sub i32 %v3, 1
  getelementptr i32, ptr %v86, i32 %v97
  br i1 %v38, label %while.body.4, label %while.end.5
while.body.4:
  phi i32 [ 1, %while.body.2 ], [ %v50, %while.body.4 ]
  phi ptr [ %v86, %while.body.2 ], [ %v88, %while.body.4 ]
  phi ptr [ %v89, %while.body.2 ], [ %v91, %while.body.4 ]
  phi ptr [ %v92, %while.body.2 ], [ %v94, %while.body.4 ]
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge5
  load i32, ptr %v90
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 %merge5
  load i32, ptr %v93
  mul i32 %v46, 3
  add i32 %v43, %v47
  store i32 %v48, ptr %v87
  add i32 %merge5, 1
  icmp slt i32 %v50, %v3
  getelementptr i32, ptr %v87, i32 1
  getelementptr i32, ptr %v90, i32 1
  getelementptr i32, ptr %v93, i32 1
  icmp ne ptr %v88, %v95
  br i1 %v96, label %while.body.4, label %while.end.5
while.end.5:
  add i32 %merge20, 1
  icmp slt i32 %v55, %v1
  br i1 %v58, label %while.body.2, label %while.end.3
while.end.3:
  add i32 0, 1
  add i32 1, 2
  add i32 3, 3
  call i32 @write(i32 6)
  sub i32 %v3, 1
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v68
  load i32, ptr %v69
  call i32 @write(i32 %v70)
  ret i32 0
