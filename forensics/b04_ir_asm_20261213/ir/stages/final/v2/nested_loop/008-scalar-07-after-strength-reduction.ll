entry:
  call i32 @read()
  call i32 @read()
  call i32 @read()
  icmp slt i32 0, 16
  icmp slt i32 0, 32
  br label %while.body.0
while.body.0:
  phi i32 [ 0, %entry ], [ %v27, %while.end.3 ]
  getelementptr [16 x [32 x i32]], ptr @spl.global.data, i32 0, i32 %merge27
  add i32 %v5, %merge27
  getelementptr [32 x i32], ptr %v13, i32 0, i32 0
  getelementptr i32, ptr %v129, i32 32
  br label %while.body.2
while.body.2:
  phi i32 [ 0, %while.body.0 ], [ %v23, %while.body.2 ]
  phi ptr [ %v129, %while.body.0 ], [ %v131, %while.body.2 ]
  mul i32 %merge1, 3
  add i32 %v18, %v20
  store i32 %v21, ptr %v130
  add i32 %merge1, 1
  icmp slt i32 %v23, 32
  getelementptr i32, ptr %v130, i64 1
  icmp ne ptr %v131, %v132
  br i1 %v133, label %while.body.2, label %while.end.3
while.end.3:
  add i32 %merge27, 1
  icmp slt i32 %v27, 16
  br i1 %v29, label %while.body.0, label %while.end.1
while.end.1:
  icmp slt i32 0, %v1
  icmp slt i32 0, %v3
  br i1 %v34, label %while.body.4, label %while.end.5
while.body.4:
  phi i32 [ 0, %while.end.1 ], [ %v79, %while.end.7 ]
  phi i32 [ 0, %while.end.1 ], [ %merge30, %while.end.7 ]
  ashr i32 %merge5, 31
  and i32 %v37, 15
  add i32 %merge5, %v38
  and i32 %v39, -16
  sub i32 %merge5, %v40
  add i32 %v41, 3
  ashr i32 %v44, 31
  and i32 %v45, 15
  add i32 %v44, %v46
  and i32 %v47, -16
  sub i32 %v44, %v48
  getelementptr [16 x [32 x i32]], ptr @spl.global.data, i32 0, i32 %v41
  getelementptr [16 x [32 x i32]], ptr @spl.global.data, i32 0, i32 %v49
  getelementptr [16 x [32 x i32]], ptr @spl.global.data, i32 0, i32 %v41
  getelementptr [16 x [32 x i32]], ptr @spl.global.data, i32 0, i32 %v49
  br i1 %v53, label %while.body.6, label %while.end.7
while.body.6:
  phi i32 [ %merge29, %while.body.4 ], [ %v114, %partial.93 ]
  phi i32 [ 0, %while.body.4 ], [ %v115, %partial.93 ]
  add i32 %merge8, 1
  icmp slt i32 %v116, %v3
  br i1 %v117, label %partial.93, label %partial.94
while.end.7:
  phi i32 [ %merge29, %while.body.4 ], [ %merge10, %partial.94 ], [ %v127, %partial.95 ]
  add i32 %merge5, 1
  icmp slt i32 %v79, %v1
  br i1 %v82, label %while.body.4, label %while.end.5
while.end.5:
  phi i32 [ 0, %while.end.1 ], [ %merge30, %while.end.7 ]
  call i32 @write(i32 %merge14)
  getelementptr [16 x [32 x i32]], ptr @spl.global.data, i32 0, i32 3
  getelementptr [32 x i32], ptr %v85, i32 0, i32 0
  load i32, ptr %v86
  call i32 @write(i32 %v87)
  getelementptr [16 x [32 x i32]], ptr @spl.global.data, i32 0, i32 7
  getelementptr [32 x i32], ptr %v89, i32 0, i32 31
  load i32, ptr %v90
  call i32 @write(i32 %v91)
  ret i32 0
partial.93:
  getelementptr [32 x i32], ptr %v96, i32 0, i32 %merge8
  load i32, ptr %v97
  getelementptr [32 x i32], ptr %v99, i32 0, i32 %merge8
  load i32, ptr %v100
  add i32 %merge10, %v98
  add i32 %v102, %v101
  add i32 %v103, %v98
  add i32 %merge8, 1
  getelementptr [32 x i32], ptr %v106, i32 0, i32 %v105
  load i32, ptr %v107
  getelementptr [32 x i32], ptr %v109, i32 0, i32 %v105
  load i32, ptr %v110
  add i32 %v104, %v108
  add i32 %v112, %v111
  add i32 %v113, %v108
  add i32 %v105, 1
  br label %while.body.6
partial.94:
  icmp slt i32 %merge8, %v3
  br i1 %v118, label %partial.95, label %while.end.7
partial.95:
  getelementptr [16 x [32 x i32]], ptr @spl.global.data, i32 0, i32 %v41
  getelementptr [32 x i32], ptr %v119, i32 0, i32 %merge8
  load i32, ptr %v120
  getelementptr [16 x [32 x i32]], ptr @spl.global.data, i32 0, i32 %v49
  getelementptr [32 x i32], ptr %v122, i32 0, i32 %merge8
  load i32, ptr %v123
  add i32 %merge10, %v121
  add i32 %v125, %v124
  add i32 %v126, %v121
  add i32 %merge8, 1
  br label %while.end.7
