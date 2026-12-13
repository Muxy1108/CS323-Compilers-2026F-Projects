entry:
  call i32 @read()
  call i32 @read()
  icmp slt i32 0, 4096
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 0
  getelementptr i32, ptr %v97, i32 4096
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 0
  getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 0
  getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 0
  br label %while.body.0
while.body.0:
  phi i32 [ 0, %entry ], [ %v30, %while.body.0 ]
  phi ptr [ %v97, %entry ], [ %v99, %while.body.0 ]
  phi ptr [ %v102, %entry ], [ %v104, %while.body.0 ]
  phi ptr [ %v105, %entry ], [ %v107, %while.body.0 ]
  phi ptr [ %v108, %entry ], [ %v110, %while.body.0 ]
  store i32 %merge0, ptr %v98
  sub i32 %v3, %merge0
  store i32 %v19, ptr %v103
  add i32 %merge0, 1
  store i32 %v23, ptr %v106
  add i32 %v3, %merge0
  store i32 %v28, ptr %v109
  add i32 %merge0, 1
  icmp slt i32 %v30, 4096
  getelementptr i32, ptr %v98, i64 1
  icmp ne ptr %v99, %v100
  getelementptr i32, ptr %v103, i64 1
  getelementptr i32, ptr %v106, i64 1
  getelementptr i32, ptr %v109, i64 1
  br i1 %v101, label %while.body.0, label %while.end.1
while.end.1:
  icmp slt i32 0, %v1
  icmp slt i32 1, %v3
  br i1 %v35, label %while.body.2, label %while.end.3
while.body.2:
  phi i32 [ 0, %while.end.1 ], [ %v58, %while.end.5 ]
  phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  br i1 %v38, label %while.body.4, label %while.end.5
while.body.4:
  phi i32 [ 1, %while.body.2 ], [ %v84, %block.inner.75 ]
  phi i32 [ %merge23, %while.body.2 ], [ %v79, %block.inner.75 ]
  add i32 %v77, 4
  icmp slt i32 %v82, %v3
  select i1 %v83, i32 %v82, i32 %v3
  icmp slt i32 %v77, %v3
  br i1 %v85, label %block.inner.75, label %while.end.5
while.end.5:
  phi i32 [ %merge23, %while.body.2 ], [ %v78, %while.body.4 ]
  add i32 %merge21, 1
  icmp slt i32 %v58, %v1
  br i1 %v61, label %while.body.2, label %while.end.3
while.end.3:
  phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  add i32 %merge10, 1
  add i32 %v64, 2
  add i32 %v66, 3
  call i32 @write(i32 %v68)
  sub i32 %v3, 1
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v71
  load i32, ptr %v72
  call i32 @write(i32 %v73)
  ret i32 0
block.inner.75:
  phi i32 [ %v77, %while.body.4 ], [ %v96, %block.body.76 ]
  phi i32 [ %v78, %while.body.4 ], [ %v95, %block.body.76 ]
  icmp slt i32 %v80, %v84
  br i1 %v87, label %block.body.76, label %while.body.4
block.body.76:
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v80
  add i32 %v80, 1
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v89
  load i32, ptr %v90
  add i32 %v91, %v80
  store i32 %v92, ptr %v88
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v80
  load i32, ptr %v93
  add i32 %v79, %v94
  add i32 %v80, 1
  br label %block.inner.75
