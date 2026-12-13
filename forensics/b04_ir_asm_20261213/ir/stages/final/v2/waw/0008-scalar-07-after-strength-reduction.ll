entry:
  call i32 @read()
  call i32 @read()
  icmp slt i32 0, 4096
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 0
  getelementptr i32, ptr %v103, i32 4096
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 0
  getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 0
  getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 0
  br label %while.body.0
while.body.0:
  phi i32 [ 0, %entry ], [ %v30, %while.body.0 ]
  phi ptr [ %v103, %entry ], [ %v105, %while.body.0 ]
  phi ptr [ %v108, %entry ], [ %v110, %while.body.0 ]
  phi ptr [ %v111, %entry ], [ %v113, %while.body.0 ]
  phi ptr [ %v114, %entry ], [ %v116, %while.body.0 ]
  store i32 %merge0, ptr %v104
  sub i32 %v3, %merge0
  store i32 %v19, ptr %v109
  add i32 %merge0, 1
  store i32 %v23, ptr %v112
  add i32 %v3, %merge0
  store i32 %v28, ptr %v115
  add i32 %merge0, 1
  icmp slt i32 %v30, 4096
  getelementptr i32, ptr %v104, i64 1
  icmp ne ptr %v105, %v106
  getelementptr i32, ptr %v109, i64 1
  getelementptr i32, ptr %v112, i64 1
  getelementptr i32, ptr %v115, i64 1
  br i1 %v107, label %while.body.0, label %while.end.1
while.end.1:
  icmp slt i32 0, %v1
  icmp slt i32 1, %v3
  br i1 %v35, label %while.body.2, label %while.end.3
while.body.2:
  phi i32 [ 0, %while.end.1 ], [ %v63, %while.end.5 ]
  phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  br i1 %v38, label %while.body.4, label %while.end.5
while.body.4:
  phi i32 [ 1, %while.body.2 ], [ %v89, %block.inner.80 ]
  phi i32 [ %merge23, %while.body.2 ], [ %v84, %block.inner.80 ]
  add i32 %v82, 4
  icmp slt i32 %v87, %v3
  select i1 %v88, i32 %v87, i32 %v3
  icmp slt i32 %v82, %v3
  br i1 %v90, label %block.inner.80, label %while.end.5
while.end.5:
  phi i32 [ %merge23, %while.body.2 ], [ %v83, %while.body.4 ]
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
block.inner.80:
  phi i32 [ %v82, %while.body.4 ], [ %v102, %block.body.81 ]
  phi i32 [ %v83, %while.body.4 ], [ %v101, %block.body.81 ]
  icmp slt i32 %v85, %v89
  br i1 %v92, label %block.body.81, label %while.body.4
block.body.81:
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v85
  store i32 %v85, ptr %v93
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 %v85
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v85
  load i32, ptr %v95
  store i32 %v96, ptr %v94
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v85
  add i32 %v85, %merge22
  store i32 %v98, ptr %v97
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 %v85
  load i32, ptr %v99
  add i32 %v84, %v100
  add i32 %v85, 1
  br label %block.inner.80
