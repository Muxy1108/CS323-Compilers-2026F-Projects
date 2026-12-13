entry:
  call i32 @read()
  call i32 @read()
  icmp slt i32 0, 4096
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 0
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 0
  getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 0
  getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 0
  getelementptr i32, ptr %v75, i32 4096
  br label %while.body.0
while.body.0:
  phi i32 [ 0, %entry ], [ %v30, %while.body.0 ]
  phi ptr [ %v75, %entry ], [ %v77, %while.body.0 ]
  phi ptr [ %v78, %entry ], [ %v80, %while.body.0 ]
  phi ptr [ %v81, %entry ], [ %v83, %while.body.0 ]
  phi ptr [ %v84, %entry ], [ %v86, %while.body.0 ]
  store i32 %merge0, ptr %v76
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 %merge0
  sub i32 %v3, %merge0
  store i32 %v19, ptr %v79
  getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 %merge0
  add i32 %merge0, 1
  store i32 %v23, ptr %v82
  getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 %merge0
  add i32 %v3, %merge0
  store i32 %v28, ptr %v85
  add i32 %merge0, 1
  icmp slt i32 %v30, 4096
  getelementptr i32, ptr %v76, i32 1
  getelementptr i32, ptr %v79, i32 1
  getelementptr i32, ptr %v82, i32 1
  getelementptr i32, ptr %v85, i32 1
  icmp ne ptr %v77, %v87
  br i1 %v88, label %while.body.0, label %while.end.1
while.end.1:
  icmp slt i32 0, %v1
  icmp slt i32 1, %v3
  br i1 %v35, label %while.body.2, label %while.end.3
while.body.2:
  phi i32 [ 0, %while.end.1 ], [ %v58, %while.end.5 ]
  phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 1
  add i32 1, 1
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v92
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 1
  sub i32 %v3, 1
  getelementptr i32, ptr %v89, i32 %v101
  br i1 %v38, label %while.body.4, label %while.end.5
while.body.4:
  phi i32 [ 1, %while.body.2 ], [ %v53, %while.body.4 ]
  phi i32 [ %merge23, %while.body.2 ], [ %v51, %while.body.4 ]
  phi ptr [ %v89, %while.body.2 ], [ %v91, %while.body.4 ]
  phi ptr [ %v93, %while.body.2 ], [ %v95, %while.body.4 ]
  phi ptr [ %v96, %while.body.2 ], [ %v98, %while.body.4 ]
  add i32 %merge5, 1
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v42
  load i32, ptr %v94
  add i32 %v44, %merge5
  store i32 %v46, ptr %v90
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge5
  load i32, ptr %v97
  add i32 %merge6, %v50
  add i32 %merge5, 1
  icmp slt i32 %v53, %v3
  getelementptr i32, ptr %v90, i32 1
  getelementptr i32, ptr %v94, i32 1
  getelementptr i32, ptr %v97, i32 1
  icmp ne ptr %v91, %v99
  br i1 %v100, label %while.body.4, label %while.end.5
while.end.5:
  phi i32 [ %merge23, %while.body.2 ], [ %v51, %while.body.4 ]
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
