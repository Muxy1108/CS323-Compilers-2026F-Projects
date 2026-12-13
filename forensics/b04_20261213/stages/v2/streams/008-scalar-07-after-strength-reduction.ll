entry:
  call i32 @read()
  call i32 @read()
  icmp slt i32 0, 4096
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 0
  getelementptr i32, ptr %v163, i32 4096
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 0
  getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 0
  getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 0
  br label %while.body.0
while.body.0:
  phi i32 [ 0, %entry ], [ %v30, %while.body.0 ]
  phi ptr [ %v163, %entry ], [ %v165, %while.body.0 ]
  phi ptr [ %v168, %entry ], [ %v170, %while.body.0 ]
  phi ptr [ %v171, %entry ], [ %v173, %while.body.0 ]
  phi ptr [ %v174, %entry ], [ %v176, %while.body.0 ]
  store i32 %merge0, ptr %v164
  sub i32 %v3, %merge0
  store i32 %v19, ptr %v169
  add i32 %merge0, 1
  store i32 %v23, ptr %v172
  add i32 %v3, %merge0
  store i32 %v28, ptr %v175
  add i32 %merge0, 1
  icmp slt i32 %v30, 4096
  getelementptr i32, ptr %v164, i64 1
  icmp ne ptr %v165, %v166
  getelementptr i32, ptr %v169, i64 1
  getelementptr i32, ptr %v172, i64 1
  getelementptr i32, ptr %v175, i64 1
  br i1 %v167, label %while.body.0, label %while.end.1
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
  br i1 %v38, label %while.body.4, label %while.end.5
while.body.4:
  phi i32 [ 1, %while.body.2 ], [ %v138, %partial.94 ]
  phi i32 [ %merge26, %while.body.2 ], [ %v123, %partial.94 ]
  phi i32 [ %merge30, %while.body.2 ], [ %v129, %partial.94 ]
  phi i32 [ %merge34, %while.body.2 ], [ %v133, %partial.94 ]
  phi i32 [ %merge38, %while.body.2 ], [ %v137, %partial.94 ]
  add i32 %merge6, 1
  icmp slt i32 %v139, %v3
  br i1 %v140, label %partial.94, label %partial.95
while.end.5:
  phi i32 [ %merge26, %while.body.2 ], [ %merge5, %partial.95 ], [ %v147, %partial.96 ]
  phi i32 [ %merge30, %while.body.2 ], [ %merge7, %partial.95 ], [ %v153, %partial.96 ]
  phi i32 [ %merge34, %while.body.2 ], [ %merge8, %partial.95 ], [ %v157, %partial.96 ]
  phi i32 [ %merge38, %while.body.2 ], [ %merge9, %partial.95 ], [ %v161, %partial.96 ]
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
partial.94:
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge6
  load i32, ptr %v97
  add i32 %merge5, %v98
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 %merge6
  load i32, ptr %v100
  add i32 %v99, %v101
  getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 %merge6
  load i32, ptr %v103
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge6
  load i32, ptr %v105
  mul i32 %v104, %v106
  add i32 %merge7, %v107
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 %merge6
  load i32, ptr %v109
  mul i32 %v110, %merge6
  add i32 %merge8, %v111
  getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 %merge6
  load i32, ptr %v113
  add i32 %merge9, %v114
  add i32 %v115, %merge25
  add i32 %merge6, 1
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v117
  load i32, ptr %v118
  add i32 %v102, %v119
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 %v117
  load i32, ptr %v121
  add i32 %v120, %v122
  getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 %v117
  load i32, ptr %v124
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v117
  load i32, ptr %v126
  mul i32 %v125, %v127
  add i32 %v108, %v128
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 %v117
  load i32, ptr %v130
  mul i32 %v131, %v117
  add i32 %v112, %v132
  getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 %v117
  load i32, ptr %v134
  add i32 %v116, %v135
  add i32 %v136, %merge25
  add i32 %v117, 1
  br label %while.body.4
partial.95:
  icmp slt i32 %merge6, %v3
  br i1 %v141, label %partial.96, label %while.end.5
partial.96:
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge6
  load i32, ptr %v142
  add i32 %merge5, %v143
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 %merge6
  load i32, ptr %v145
  add i32 %v144, %v146
  getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 %merge6
  load i32, ptr %v148
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge6
  load i32, ptr %v150
  mul i32 %v149, %v151
  add i32 %merge7, %v152
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 %merge6
  load i32, ptr %v154
  mul i32 %v155, %merge6
  add i32 %merge8, %v156
  getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 %merge6
  load i32, ptr %v158
  add i32 %merge9, %v159
  add i32 %v160, %merge25
  add i32 %merge6, 1
  br label %while.end.5
