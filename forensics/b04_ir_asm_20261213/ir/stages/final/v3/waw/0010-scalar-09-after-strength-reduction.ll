entry:
  call i32 @read()
  call i32 @read()
  icmp slt i32 0, 4096
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 0
  getelementptr i32, ptr %v116, i32 4096
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 0
  getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 0
  getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 0
  br label %while.body.0
while.body.0:
  phi i32 [ 0, %entry ], [ %v30, %while.body.0 ]
  phi ptr [ %v116, %entry ], [ %v118, %while.body.0 ]
  phi ptr [ %v121, %entry ], [ %v123, %while.body.0 ]
  phi ptr [ %v124, %entry ], [ %v126, %while.body.0 ]
  phi ptr [ %v127, %entry ], [ %v129, %while.body.0 ]
  store i32 %merge0, ptr %v117
  sub i32 %v3, %merge0
  store i32 %v19, ptr %v122
  add i32 %merge0, 1
  store i32 %v23, ptr %v125
  add i32 %v3, %merge0
  store i32 %v28, ptr %v128
  add i32 %merge0, 1
  icmp slt i32 %v30, 4096
  getelementptr i32, ptr %v117, i64 1
  icmp ne ptr %v118, %v119
  getelementptr i32, ptr %v122, i64 1
  getelementptr i32, ptr %v125, i64 1
  getelementptr i32, ptr %v128, i64 1
  br i1 %v120, label %while.body.0, label %while.end.1
while.end.1:
  icmp slt i32 0, %v1
  icmp slt i32 1, %v3
  br i1 %v35, label %while.body.2, label %while.end.3
while.body.2:
  phi i32 [ 0, %while.end.1 ], [ %v63, %while.end.5 ]
  phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  br i1 %v38, label %while.body.4, label %while.end.5
while.body.4:
  phi i32 [ 1, %while.body.2 ], [ %v102, %partial.80 ]
  phi i32 [ %merge23, %while.body.2 ], [ %v101, %partial.80 ]
  add i32 %merge5, 1
  icmp slt i32 %v103, %v3
  br i1 %v104, label %partial.80, label %partial.81
while.end.5:
  phi i32 [ %merge23, %while.body.2 ], [ %merge7, %partial.81 ], [ %v114, %partial.82 ]
  add i32 %merge22, 1
  icmp slt i32 %v63, %v1
  br i1 %v66, label %while.body.2, label %while.end.3
while.end.3:
  phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  add i32 %merge11, 1
  add i32 %v69, 2
  add i32 %v71, 3
  call i32 @write(i32 %v73)
  sub i32 %v3, 1
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v76
  load i32, ptr %v77
  call i32 @write(i32 %v78)
  ret i32 0
partial.80:
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge5
  store i32 %merge5, ptr %v83
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 %merge5
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge5
  load i32, ptr %v85
  store i32 %v86, ptr %v84
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge5
  add i32 %merge5, %merge22
  store i32 %v88, ptr %v87
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 %merge5
  load i32, ptr %v89
  add i32 %merge7, %v90
  add i32 %merge5, 1
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v92
  store i32 %v92, ptr %v93
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 %v92
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v92
  load i32, ptr %v95
  store i32 %v96, ptr %v94
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v92
  add i32 %v92, %merge22
  store i32 %v98, ptr %v97
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 %v92
  load i32, ptr %v99
  add i32 %v91, %v100
  add i32 %v92, 1
  br label %while.body.4
partial.81:
  icmp slt i32 %merge5, %v3
  br i1 %v105, label %partial.82, label %while.end.5
partial.82:
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge5
  store i32 %merge5, ptr %v106
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 %merge5
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge5
  load i32, ptr %v108
  store i32 %v109, ptr %v107
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge5
  add i32 %merge5, %merge22
  store i32 %v111, ptr %v110
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 %merge5
  load i32, ptr %v112
  add i32 %merge7, %v113
  add i32 %merge5, 1
  br label %while.end.5
