entry:
  call i32 @read()
  call i32 @read()
  icmp slt i32 0, 4096
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 0
  getelementptr i32, ptr %v94, i32 4096
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 0
  getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 0
  getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 0
  br label %while.body.0
while.body.0:
  phi i32 [ 0, %entry ], [ %v30, %while.body.0 ]
  phi ptr [ %v94, %entry ], [ %v96, %while.body.0 ]
  phi ptr [ %v99, %entry ], [ %v101, %while.body.0 ]
  phi ptr [ %v102, %entry ], [ %v104, %while.body.0 ]
  phi ptr [ %v105, %entry ], [ %v107, %while.body.0 ]
  store i32 %merge0, ptr %v95
  sub i32 %v3, %merge0
  store i32 %v19, ptr %v100
  add i32 %merge0, 1
  store i32 %v23, ptr %v103
  add i32 %v3, %merge0
  store i32 %v28, ptr %v106
  add i32 %merge0, 1
  icmp slt i32 %v30, 4096
  getelementptr i32, ptr %v95, i64 1
  icmp ne ptr %v96, %v97
  getelementptr i32, ptr %v100, i64 1
  getelementptr i32, ptr %v103, i64 1
  getelementptr i32, ptr %v106, i64 1
  br i1 %v98, label %while.body.0, label %while.end.1
while.end.1:
  icmp slt i32 0, %v1
  icmp slt i32 1, %v3
  br i1 %v35, label %while.body.2, label %while.end.3
while.body.2:
  phi i32 [ 0, %while.end.1 ], [ %v77, %while.end.5 ]
  phi i32 [ 0, %while.end.1 ], [ %merge28, %while.end.5 ]
  phi i32 [ 1, %while.end.1 ], [ %merge32, %while.end.5 ]
  phi i32 [ 2, %while.end.1 ], [ %merge36, %while.end.5 ]
  phi i32 [ 3, %while.end.1 ], [ %merge40, %while.end.5 ]
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 1
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 1
  getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 1
  getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 1
  br i1 %v38, label %while.body.4, label %while.end.5
while.body.4:
  phi i32 [ 1, %while.body.2 ], [ %v72, %while.body.4 ]
  phi i32 [ %merge26, %while.body.2 ], [ %v47, %while.body.4 ]
  phi i32 [ %merge30, %while.body.2 ], [ %v56, %while.body.4 ]
  phi i32 [ %merge34, %while.body.2 ], [ %v63, %while.body.4 ]
  phi i32 [ %merge38, %while.body.2 ], [ %v70, %while.body.4 ]
  phi ptr [ %v108, %while.body.2 ], [ %v110, %while.body.4 ]
  phi ptr [ %v111, %while.body.2 ], [ %v113, %while.body.4 ]
  phi ptr [ %v114, %while.body.2 ], [ %v116, %while.body.4 ]
  phi ptr [ %v117, %while.body.2 ], [ %v119, %while.body.4 ]
  load i32, ptr %v109
  add i32 %merge5, %v42
  load i32, ptr %v112
  add i32 %v43, %v46
  load i32, ptr %v115
  load i32, ptr %v109
  mul i32 %v51, %v54
  add i32 %merge7, %v55
  load i32, ptr %v112
  mul i32 %v60, %merge6
  add i32 %merge8, %v62
  load i32, ptr %v118
  add i32 %merge9, %v67
  add i32 %v68, %merge25
  add i32 %merge6, 1
  icmp slt i32 %v72, %v3
  getelementptr i32, ptr %v109, i64 1
  getelementptr i32, ptr %v112, i64 1
  getelementptr i32, ptr %v115, i64 1
  getelementptr i32, ptr %v118, i64 1
  br i1 %v75, label %while.body.4, label %while.end.5
while.end.5:
  phi i32 [ %merge26, %while.body.2 ], [ %v47, %while.body.4 ]
  phi i32 [ %merge30, %while.body.2 ], [ %v56, %while.body.4 ]
  phi i32 [ %merge34, %while.body.2 ], [ %v63, %while.body.4 ]
  phi i32 [ %merge38, %while.body.2 ], [ %v70, %while.body.4 ]
  add i32 %merge25, 1
  icmp slt i32 %v77, %v1
  br i1 %v80, label %while.body.2, label %while.end.3
while.end.3:
  phi i32 [ 0, %while.end.1 ], [ %merge28, %while.end.5 ]
  phi i32 [ 1, %while.end.1 ], [ %merge32, %while.end.5 ]
  phi i32 [ 2, %while.end.1 ], [ %merge36, %while.end.5 ]
  phi i32 [ 3, %while.end.1 ], [ %merge40, %while.end.5 ]
  add i32 %merge14, %merge15
  add i32 %v83, %merge16
  add i32 %v85, %merge17
  call i32 @write(i32 %v87)
  sub i32 %v3, 1
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v90
  load i32, ptr %v91
  call i32 @write(i32 %v92)
  ret i32 0
