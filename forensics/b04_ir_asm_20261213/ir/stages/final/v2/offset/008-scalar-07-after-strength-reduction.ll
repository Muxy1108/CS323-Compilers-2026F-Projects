entry:
  call i32 @read()
  call i32 @read()
  icmp slt i32 0, 4096
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 0
  getelementptr i32, ptr %v106, i32 4096
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 0
  getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 0
  getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 0
  br label %while.body.0
while.body.0:
  phi i32 [ 0, %entry ], [ %v30, %while.body.0 ]
  phi ptr [ %v106, %entry ], [ %v108, %while.body.0 ]
  phi ptr [ %v111, %entry ], [ %v113, %while.body.0 ]
  phi ptr [ %v114, %entry ], [ %v116, %while.body.0 ]
  phi ptr [ %v117, %entry ], [ %v119, %while.body.0 ]
  store i32 %merge0, ptr %v107
  sub i32 %v3, %merge0
  store i32 %v19, ptr %v112
  add i32 %merge0, 1
  store i32 %v23, ptr %v115
  add i32 %v3, %merge0
  store i32 %v28, ptr %v118
  add i32 %merge0, 1
  icmp slt i32 %v30, 4096
  getelementptr i32, ptr %v107, i64 1
  icmp ne ptr %v108, %v109
  getelementptr i32, ptr %v112, i64 1
  getelementptr i32, ptr %v115, i64 1
  getelementptr i32, ptr %v118, i64 1
  br i1 %v110, label %while.body.0, label %while.end.1
while.end.1:
  icmp slt i32 0, %v1
  icmp slt i32 1, %v3
  br i1 %v35, label %while.body.2, label %while.end.3
while.body.2:
  phi i32 [ 0, %while.end.1 ], [ %v56, %while.end.5 ]
  phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  br i1 %v38, label %while.body.4, label %while.end.5
while.body.4:
  phi i32 [ 1, %while.body.2 ], [ %v93, %partial.73 ]
  phi i32 [ %merge23, %while.body.2 ], [ %v92, %partial.73 ]
  add i32 %merge6, 1
  icmp slt i32 %v94, %v3
  br i1 %v95, label %partial.73, label %partial.74
while.end.5:
  phi i32 [ %merge23, %while.body.2 ], [ %merge5, %partial.74 ], [ %v104, %partial.75 ]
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
partial.73:
  add i32 %merge6, 2
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v76
  load i32, ptr %v77
  add i32 %merge5, %v78
  sub i32 %merge6, 1
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v80
  load i32, ptr %v81
  add i32 %v79, %v82
  add i32 %merge6, 1
  add i32 %v84, 2
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v85
  load i32, ptr %v86
  add i32 %v83, %v87
  sub i32 %v84, 1
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v89
  load i32, ptr %v90
  add i32 %v88, %v91
  add i32 %v84, 1
  br label %while.body.4
partial.74:
  icmp slt i32 %merge6, %v3
  br i1 %v96, label %partial.75, label %while.end.5
partial.75:
  add i32 %merge6, 2
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v97
  load i32, ptr %v98
  add i32 %merge5, %v99
  sub i32 %merge6, 1
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v101
  load i32, ptr %v102
  add i32 %v100, %v103
  add i32 %merge6, 1
  br label %while.end.5
