entry:
  call i32 @read()
  call i32 @read()
  icmp slt i32 0, 4096
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 0
  getelementptr i32, ptr %v102, i32 4096
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 0
  getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 0
  getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 0
  br label %while.body.0
while.body.0:
  phi i32 [ 0, %entry ], [ %v30, %while.body.0 ]
  phi ptr [ %v102, %entry ], [ %v104, %while.body.0 ]
  phi ptr [ %v107, %entry ], [ %v109, %while.body.0 ]
  phi ptr [ %v110, %entry ], [ %v112, %while.body.0 ]
  phi ptr [ %v113, %entry ], [ %v115, %while.body.0 ]
  store i32 %merge0, ptr %v103
  sub i32 %v3, %merge0
  store i32 %v19, ptr %v108
  add i32 %merge0, 1
  store i32 %v23, ptr %v111
  add i32 %v3, %merge0
  store i32 %v28, ptr %v114
  add i32 %merge0, 1
  icmp slt i32 %v30, 4096
  getelementptr i32, ptr %v103, i64 1
  icmp ne ptr %v104, %v105
  getelementptr i32, ptr %v108, i64 1
  getelementptr i32, ptr %v111, i64 1
  getelementptr i32, ptr %v114, i64 1
  br i1 %v106, label %while.body.0, label %while.end.1
while.end.1:
  icmp slt i32 0, %v1
  icmp slt i32 1, %v3
  br i1 %v35, label %while.body.2, label %while.end.3
while.body.2:
  phi i32 [ 0, %while.end.1 ], [ %v55, %while.end.5 ]
  br i1 %v38, label %while.body.4, label %while.end.5
while.body.4:
  phi i32 [ 1, %while.body.2 ], [ %v90, %partial.72 ]
  add i32 %merge5, 1
  icmp slt i32 %v91, %v3
  br i1 %v92, label %partial.72, label %partial.73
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
partial.72:
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge5
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge5
  load i32, ptr %v76
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 %merge5
  load i32, ptr %v78
  mul i32 %v79, 3
  add i32 %v77, %v80
  store i32 %v81, ptr %v75
  add i32 %merge5, 1
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v82
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v82
  load i32, ptr %v84
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 %v82
  load i32, ptr %v86
  mul i32 %v87, 3
  add i32 %v85, %v88
  store i32 %v89, ptr %v83
  add i32 %v82, 1
  br label %while.body.4
partial.73:
  icmp slt i32 %merge5, %v3
  br i1 %v93, label %partial.74, label %while.end.5
partial.74:
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge5
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge5
  load i32, ptr %v95
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 %merge5
  load i32, ptr %v97
  mul i32 %v98, 3
  add i32 %v96, %v99
  store i32 %v100, ptr %v94
  add i32 %merge5, 1
  br label %while.end.5
