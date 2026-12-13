entry:
  call i32 @read()
  call i32 @read()
  icmp slt i32 0, 4096
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 0
  getelementptr i32, ptr %v135, i32 4096
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 0
  getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 0
  getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 0
  br label %while.body.0
while.body.0:
  phi i32 [ 0, %entry ], [ %v30, %while.body.0 ]
  phi ptr [ %v135, %entry ], [ %v137, %while.body.0 ]
  phi ptr [ %v140, %entry ], [ %v142, %while.body.0 ]
  phi ptr [ %v143, %entry ], [ %v145, %while.body.0 ]
  phi ptr [ %v146, %entry ], [ %v148, %while.body.0 ]
  store i32 %merge0, ptr %v136
  sub i32 %v3, %merge0
  store i32 %v19, ptr %v141
  add i32 %merge0, 1
  store i32 %v23, ptr %v144
  add i32 %v3, %merge0
  store i32 %v28, ptr %v147
  add i32 %merge0, 1
  icmp slt i32 %v30, 4096
  getelementptr i32, ptr %v136, i64 1
  icmp ne ptr %v137, %v138
  getelementptr i32, ptr %v141, i64 1
  getelementptr i32, ptr %v144, i64 1
  getelementptr i32, ptr %v147, i64 1
  br i1 %v139, label %while.body.0, label %while.end.1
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
  phi i32 [ 0, %while.body.2 ], [ %v128, %partial.120 ]
  add i32 %merge5, 1
  icmp slt i32 %v129, %v3
  br i1 %v130, label %partial.120, label %partial.121
while.end.5:
  br i1 %v51, label %while.body.6, label %while.end.7
while.body.6:
  icmp sge i32 %v3, 8
  br i1 %v89, label %simd.init.82, label %partial.84
while.end.7:
  phi i32 [ %merge33, %while.end.5 ], [ %v112, %partial.83 ], [ %v117, %partial.84 ]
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
simd.init.82:
  br label %partial.81
partial.81:
  phi i32 [ 0, %simd.init.82 ], [ %v88, %partial.81 ]
  phi <8 x i32> [ <i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0>, %simd.init.82 ], [ %v87, %partial.81 ]
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v86
  load <8 x i32>, ptr %v90, align 4
  mul <8 x i32> %v91, <i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3>
  add <8 x i32> %v85, %v92
  add i32 %v86, 8
  sub i32 %v3, %v88
  icmp sge i32 %v93, 8
  br i1 %v94, label %partial.81, label %partial.83
partial.83:
  extractelement <8 x i32> %v87, i32 0
  add i32 %merge33, %v97
  extractelement <8 x i32> %v87, i32 1
  add i32 %v98, %v99
  extractelement <8 x i32> %v87, i32 2
  add i32 %v100, %v101
  extractelement <8 x i32> %v87, i32 3
  add i32 %v102, %v103
  extractelement <8 x i32> %v87, i32 4
  add i32 %v104, %v105
  extractelement <8 x i32> %v87, i32 5
  add i32 %v106, %v107
  extractelement <8 x i32> %v87, i32 6
  add i32 %v108, %v109
  extractelement <8 x i32> %v87, i32 7
  add i32 %v110, %v111
  icmp slt i32 %v88, %v3
  br i1 %v113, label %partial.84, label %while.end.7
partial.84:
  phi i32 [ %merge33, %while.body.6 ], [ %v112, %partial.83 ], [ %v117, %partial.84 ]
  phi i32 [ 0, %while.body.6 ], [ %v88, %partial.83 ], [ %v118, %partial.84 ]
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v96
  load i32, ptr %v114
  mul i32 %v115, 3
  add i32 %v95, %v116
  add i32 %v96, 1
  icmp slt i32 %v118, %v3
  br i1 %v119, label %partial.84, label %while.end.7
partial.120:
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge5
  add i32 %merge5, %merge27
  store i32 %v124, ptr %v123
  add i32 %merge5, 1
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v125
  add i32 %v125, %merge27
  store i32 %v127, ptr %v126
  add i32 %v125, 1
  br label %while.body.4
partial.121:
  icmp slt i32 %merge5, %v3
  br i1 %v131, label %partial.122, label %while.end.5
partial.122:
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge5
  add i32 %merge5, %merge27
  store i32 %v133, ptr %v132
  add i32 %merge5, 1
  br label %while.end.5
