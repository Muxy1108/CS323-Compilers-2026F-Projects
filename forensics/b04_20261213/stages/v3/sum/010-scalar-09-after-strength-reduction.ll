entry:
  call i32 @read()
  call i32 @read()
  icmp slt i32 0, 4096
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 0
  getelementptr i32, ptr %v85, i32 4096
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 0
  getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 0
  getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 0
  br label %while.body.0
while.body.0:
  phi i32 [ 0, %entry ], [ %v30, %while.body.0 ]
  phi ptr [ %v85, %entry ], [ %v87, %while.body.0 ]
  phi ptr [ %v90, %entry ], [ %v92, %while.body.0 ]
  phi ptr [ %v93, %entry ], [ %v95, %while.body.0 ]
  phi ptr [ %v96, %entry ], [ %v98, %while.body.0 ]
  store i32 %merge0, ptr %v86
  sub i32 %v3, %merge0
  store i32 %v19, ptr %v91
  add i32 %merge0, 1
  store i32 %v23, ptr %v94
  add i32 %v3, %merge0
  store i32 %v28, ptr %v97
  add i32 %merge0, 1
  icmp slt i32 %v30, 4096
  getelementptr i32, ptr %v86, i64 1
  icmp ne ptr %v87, %v88
  getelementptr i32, ptr %v91, i64 1
  getelementptr i32, ptr %v94, i64 1
  getelementptr i32, ptr %v97, i64 1
  br i1 %v89, label %while.body.0, label %while.end.1
while.end.1:
  icmp slt i32 0, %v1
  icmp slt i32 1, %v3
  br i1 %v35, label %while.body.2, label %while.end.3
while.body.2:
  phi i32 [ 0, %while.end.1 ], [ %v50, %while.end.5 ]
  phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  br i1 %v38, label %while.body.4, label %while.end.5
while.body.4:
  phi i32 [ 1, %while.body.2 ], [ %v77, %partial.67 ]
  phi i32 [ %merge23, %while.body.2 ], [ %v76, %partial.67 ]
  add i32 %merge6, 1
  icmp slt i32 %v78, %v3
  br i1 %v79, label %partial.67, label %partial.68
while.end.5:
  phi i32 [ %merge23, %while.body.2 ], [ %merge5, %partial.68 ], [ %v83, %partial.69 ]
  add i32 %merge21, 1
  icmp slt i32 %v50, %v1
  br i1 %v53, label %while.body.2, label %while.end.3
while.end.3:
  phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  add i32 %merge10, 1
  add i32 %v56, 2
  add i32 %v58, 3
  call i32 @write(i32 %v60)
  sub i32 %v3, 1
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v63
  load i32, ptr %v64
  call i32 @write(i32 %v65)
  ret i32 0
partial.67:
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge6
  load i32, ptr %v70
  add i32 %merge5, %v71
  add i32 %merge6, 1
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v73
  load i32, ptr %v74
  add i32 %v72, %v75
  add i32 %v73, 1
  br label %while.body.4
partial.68:
  icmp slt i32 %merge6, %v3
  br i1 %v80, label %partial.69, label %while.end.5
partial.69:
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge6
  load i32, ptr %v81
  add i32 %merge5, %v82
  add i32 %merge6, 1
  br label %while.end.5
