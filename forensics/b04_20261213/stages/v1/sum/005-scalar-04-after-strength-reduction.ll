entry:
  call i32 @read()
  call i32 @read()
  icmp slt i32 0, 4096
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 0
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 0
  getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 0
  getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 0
  getelementptr i32, ptr %v67, i32 4096
  br label %while.body.0
while.body.0:
  phi i32 [ 0, %entry ], [ %v30, %while.body.0 ]
  phi ptr [ %v67, %entry ], [ %v69, %while.body.0 ]
  phi ptr [ %v70, %entry ], [ %v72, %while.body.0 ]
  phi ptr [ %v73, %entry ], [ %v75, %while.body.0 ]
  phi ptr [ %v76, %entry ], [ %v78, %while.body.0 ]
  store i32 %merge0, ptr %v68
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 %merge0
  sub i32 %v3, %merge0
  store i32 %v19, ptr %v71
  getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 %merge0
  add i32 %merge0, 1
  store i32 %v23, ptr %v74
  getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 %merge0
  add i32 %v3, %merge0
  store i32 %v28, ptr %v77
  add i32 %merge0, 1
  icmp slt i32 %v30, 4096
  getelementptr i32, ptr %v68, i32 1
  getelementptr i32, ptr %v71, i32 1
  getelementptr i32, ptr %v74, i32 1
  getelementptr i32, ptr %v77, i32 1
  icmp ne ptr %v69, %v79
  br i1 %v80, label %while.body.0, label %while.end.1
while.end.1:
  icmp slt i32 0, %v1
  icmp slt i32 1, %v3
  br i1 %v35, label %while.body.2, label %while.end.3
while.body.2:
  phi i32 [ 0, %while.end.1 ], [ %v50, %while.end.5 ]
  phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 1
  sub i32 %v3, 1
  getelementptr i32, ptr %v81, i32 %v86
  br i1 %v38, label %while.body.4, label %while.end.5
while.body.4:
  phi i32 [ 1, %while.body.2 ], [ %v45, %while.body.4 ]
  phi i32 [ %merge23, %while.body.2 ], [ %v43, %while.body.4 ]
  phi ptr [ %v81, %while.body.2 ], [ %v83, %while.body.4 ]
  load i32, ptr %v82
  add i32 %merge5, %v42
  add i32 %merge6, 1
  icmp slt i32 %v45, %v3
  getelementptr i32, ptr %v82, i32 1
  icmp ne ptr %v83, %v84
  br i1 %v85, label %while.body.4, label %while.end.5
while.end.5:
  phi i32 [ %merge23, %while.body.2 ], [ %v43, %while.body.4 ]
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
