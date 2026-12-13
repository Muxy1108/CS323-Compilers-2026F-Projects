entry:
  call i32 @read()
  call i32 @read()
  icmp slt i32 0, 4096
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 0
  getelementptr i32, ptr %v86, i32 4096
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 0
  getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 0
  getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 0
  br label %while.body.0
while.body.0:
  phi i32 [ 0, %entry ], [ %v30, %while.body.0 ]
  phi ptr [ %v86, %entry ], [ %v88, %while.body.0 ]
  phi ptr [ %v91, %entry ], [ %v93, %while.body.0 ]
  phi ptr [ %v94, %entry ], [ %v96, %while.body.0 ]
  phi ptr [ %v97, %entry ], [ %v99, %while.body.0 ]
  store i32 %merge0, ptr %v87
  sub i32 %v3, %merge0
  store i32 %v19, ptr %v92
  add i32 %merge0, 1
  store i32 %v23, ptr %v95
  add i32 %v3, %merge0
  store i32 %v28, ptr %v98
  add i32 %merge0, 1
  icmp slt i32 %v30, 4096
  getelementptr i32, ptr %v87, i64 1
  icmp ne ptr %v88, %v89
  getelementptr i32, ptr %v92, i64 1
  getelementptr i32, ptr %v95, i64 1
  getelementptr i32, ptr %v98, i64 1
  br i1 %v90, label %while.body.0, label %while.end.1
while.end.1:
  icmp slt i32 0, %v1
  icmp slt i32 1, %v3
  br i1 %v35, label %while.body.2, label %while.end.3
while.body.2:
  phi i32 [ 0, %while.end.1 ], [ %v56, %while.end.5 ]
  phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  br i1 %v38, label %offset.dispatch.73, label %while.end.5
while.body.4:
  phi i32 [ 1, %offset.dispatch.73 ], [ %v51, %while.body.4 ]
  phi i32 [ %merge23, %offset.dispatch.73 ], [ %v49, %while.body.4 ]
  phi ptr [ %v100, %offset.dispatch.73 ], [ %v102, %while.body.4 ]
  add i32 %merge6, 2
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v41
  load i32, ptr %v42
  add i32 %merge5, %v43
  sub i32 %merge6, 1
  load i32, ptr %v101
  add i32 %v44, %v48
  add i32 %merge6, 1
  icmp slt i32 %v51, %v3
  getelementptr i32, ptr %v101, i64 1
  br i1 %v54, label %while.body.4, label %while.end.5
while.end.5:
  phi i32 [ %merge23, %while.body.2 ], [ %v49, %while.body.4 ], [ %v83, %offset.fast.73 ]
  add i32 %merge21, 1
  icmp slt i32 %v56, %v1
  br i1 %v59, label %while.body.2, label %while.end.3
while.end.3:
  phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  add i32 %merge10, 1
  add i32 %v62, 2
  add i32 %v64, 3
  call i32 @write(i32 %v66)
  sub i32 %v3, 1
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v69
  load i32, ptr %v70
  call i32 @write(i32 %v71)
  ret i32 0
offset.dispatch.73:
  icmp sle i32 %v3, 2147483646
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 0
  br i1 %v73, label %offset.entry.73, label %while.body.4
offset.entry.73:
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 3
  sub i32 %v3, 1
  getelementptr i32, ptr %v103, i32 %v106
  br label %offset.fast.73
offset.fast.73:
  phi i32 [ 1, %offset.entry.73 ], [ %v84, %offset.fast.73 ]
  phi i32 [ %merge23, %offset.entry.73 ], [ %v83, %offset.fast.73 ]
  phi ptr [ %v103, %offset.entry.73 ], [ %v105, %offset.fast.73 ]
  add i32 %v74, 2
  load i32, ptr %v104
  add i32 %v75, %v78
  sub i32 %v74, 1
  getelementptr i32, ptr %v104, i64 -3
  load i32, ptr %v81
  add i32 %v79, %v82
  add i32 %v74, 1
  icmp slt i32 %v84, %v3
  getelementptr i32, ptr %v104, i64 1
  icmp ne ptr %v105, %v107
  br i1 %v108, label %offset.fast.73, label %while.end.5
