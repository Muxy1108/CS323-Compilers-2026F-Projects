entry:
  call i32 @read()
  call i32 @read()
  icmp slt i32 0, 4096
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 0
  getelementptr i32, ptr %v139, i32 4096
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 0
  getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 0
  getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 0
  br label %while.body.0
while.body.0:
  phi i32 [ 0, %entry ], [ %v30, %while.body.0 ]
  phi ptr [ %v139, %entry ], [ %v141, %while.body.0 ]
  phi ptr [ %v144, %entry ], [ %v146, %while.body.0 ]
  phi ptr [ %v147, %entry ], [ %v149, %while.body.0 ]
  phi ptr [ %v150, %entry ], [ %v152, %while.body.0 ]
  store i32 %merge0, ptr %v140
  sub i32 %v3, %merge0
  store i32 %v19, ptr %v145
  add i32 %merge0, 1
  store i32 %v23, ptr %v148
  add i32 %v3, %merge0
  store i32 %v28, ptr %v151
  add i32 %merge0, 1
  icmp slt i32 %v30, 4096
  getelementptr i32, ptr %v140, i64 1
  icmp ne ptr %v141, %v142
  getelementptr i32, ptr %v145, i64 1
  getelementptr i32, ptr %v148, i64 1
  getelementptr i32, ptr %v151, i64 1
  br i1 %v143, label %while.body.0, label %while.end.1
while.end.1:
  icmp slt i32 0, %v1
  icmp slt i32 0, %v3
  icmp slt i32 0, %v3
  br i1 %v35, label %while.body.2, label %while.end.3
while.body.2:
  phi i32 [ 0, %while.end.1 ], [ %v64, %while.end.7 ]
  phi i32 [ 0, %while.end.1 ], [ %merge32, %while.end.7 ]
  br i1 %v38, label %while.body.4, label %while.end.5
while.body.4:
  phi i32 [ 0, %while.body.2 ], [ %v132, %partial.124 ]
  add i32 %merge5, 1
  icmp slt i32 %v133, %v3
  br i1 %v134, label %partial.124, label %partial.125
while.end.5:
  br i1 %v51, label %while.body.6, label %while.end.7
while.body.6:
  phi <8 x i32> [ <i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0>, %while.end.5 ], [ %v87, %partial.81 ]
  phi i32 [ 0, %while.end.5 ], [ %v88, %partial.81 ]
  sub i32 %v3, %v86
  icmp sge i32 %v89, 8
  ptrtoint ptr @spl.global.a to i64
  and i64 %v91, 15
  icmp eq i64 %v92, 0
  and i1 %v90, %v93
  br i1 %v94, label %partial.81, label %partial.82
while.end.7:
  phi i32 [ %merge33, %while.end.5 ], [ %v98, %partial.83 ]
  add i32 %merge27, 1
  icmp slt i32 %v64, %v1
  br i1 %v67, label %while.body.2, label %while.end.3
while.end.3:
  phi i32 [ 0, %while.end.1 ], [ %merge32, %while.end.7 ]
  add i32 %merge14, 1
  add i32 %v70, 2
  add i32 %v72, 3
  call i32 @write(i32 %v74)
  sub i32 %v3, 1
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v77
  load i32, ptr %v78
  call i32 @write(i32 %v79)
  ret i32 0
partial.81:
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v86
  load <8 x i32>, ptr %v95, align 16
  mul <8 x i32> %v96, <i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3>
  add <8 x i32> %v85, %v97
  add i32 %v86, 8
  br label %while.body.6
partial.82:
  extractelement <8 x i32> %v85, i32 0
  add i32 %merge33, %v100
  extractelement <8 x i32> %v85, i32 1
  add i32 %v101, %v102
  extractelement <8 x i32> %v85, i32 2
  add i32 %v103, %v104
  extractelement <8 x i32> %v85, i32 3
  add i32 %v105, %v106
  extractelement <8 x i32> %v85, i32 4
  add i32 %v107, %v108
  extractelement <8 x i32> %v85, i32 5
  add i32 %v109, %v110
  extractelement <8 x i32> %v85, i32 6
  add i32 %v111, %v112
  extractelement <8 x i32> %v85, i32 7
  add i32 %v113, %v114
  br label %partial.83
partial.83:
  phi i32 [ %v115, %partial.82 ], [ %v122, %partial.84 ]
  phi i32 [ %v86, %partial.82 ], [ %v123, %partial.84 ]
  icmp slt i32 %v99, %v3
  br i1 %v118, label %partial.84, label %while.end.7
partial.84:
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v99
  load i32, ptr %v119
  mul i32 %v120, 3
  add i32 %v98, %v121
  add i32 %v99, 1
  br label %partial.83
partial.124:
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge5
  add i32 %merge5, %merge27
  store i32 %v128, ptr %v127
  add i32 %merge5, 1
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v129
  add i32 %v129, %merge27
  store i32 %v131, ptr %v130
  add i32 %v129, 1
  br label %while.body.4
partial.125:
  icmp slt i32 %merge5, %v3
  br i1 %v135, label %partial.126, label %while.end.5
partial.126:
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge5
  add i32 %merge5, %merge27
  store i32 %v137, ptr %v136
  add i32 %merge5, 1
  br label %while.end.5
