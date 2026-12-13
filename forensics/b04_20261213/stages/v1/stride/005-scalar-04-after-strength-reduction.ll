entry:
  call i32 @read()
  call i32 @read()
  icmp slt i32 0, 4096
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 0
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 0
  getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 0
  getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 0
  getelementptr i32, ptr %v69, i32 4096
  br label %while.body.0
while.body.0:
  phi i32 [ 0, %entry ], [ %v30, %while.body.0 ]
  phi ptr [ %v69, %entry ], [ %v71, %while.body.0 ]
  phi ptr [ %v72, %entry ], [ %v74, %while.body.0 ]
  phi ptr [ %v75, %entry ], [ %v77, %while.body.0 ]
  phi ptr [ %v78, %entry ], [ %v80, %while.body.0 ]
  store i32 %merge0, ptr %v70
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 %merge0
  sub i32 %v3, %merge0
  store i32 %v19, ptr %v73
  getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 %merge0
  add i32 %merge0, 1
  store i32 %v23, ptr %v76
  getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 %merge0
  add i32 %v3, %merge0
  store i32 %v28, ptr %v79
  add i32 %merge0, 1
  icmp slt i32 %v30, 4096
  getelementptr i32, ptr %v70, i32 1
  getelementptr i32, ptr %v73, i32 1
  getelementptr i32, ptr %v76, i32 1
  getelementptr i32, ptr %v79, i32 1
  icmp ne ptr %v71, %v81
  br i1 %v82, label %while.body.0, label %while.end.1
while.end.1:
  icmp slt i32 0, %v1
  icmp slt i32 1, %v3
  br i1 %v35, label %while.body.2, label %while.end.3
while.body.2:
  phi i32 [ 0, %while.end.1 ], [ %v52, %while.end.5 ]
  phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  br i1 %v38, label %while.body.4, label %while.end.5
while.body.4:
  phi i32 [ 1, %while.body.2 ], [ %v47, %while.body.4 ]
  phi i32 [ %merge23, %while.body.2 ], [ %v45, %while.body.4 ]
  mul i32 %merge6, 3
  add i32 %v41, 1
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v42
  load i32, ptr %v43
  add i32 %merge5, %v44
  add i32 %merge6, 1
  icmp slt i32 %v47, %v3
  br i1 %v50, label %while.body.4, label %while.end.5
while.end.5:
  phi i32 [ %merge23, %while.body.2 ], [ %v45, %while.body.4 ]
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
