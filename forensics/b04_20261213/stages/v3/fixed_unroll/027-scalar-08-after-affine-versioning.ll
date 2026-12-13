entry:
  call i32 @read()
  call i32 @read()
  icmp slt i32 0, %v1
  br i1 %v8, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v128, %partial.88 ]
  phi i32 [ 0, %entry ], [ %v127, %partial.88 ]
  add i32 %merge0, 1
  icmp slt i32 %v129, %v1
  br i1 %v130, label %partial.88, label %partial.89
while.end.1:
  phi i32 [ 0, %entry ], [ %merge13, %partial.89 ], [ %v149, %partial.90 ]
  call i32 @write(i32 %merge8)
  getelementptr [2 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 0
  getelementptr [4 x i32], ptr %v45, i32 0, i32 0
  load i32, ptr %v46
  call i32 @write(i32 %v47)
  getelementptr [2 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 1
  getelementptr [4 x i32], ptr %v49, i32 0, i32 3
  load i32, ptr %v50
  call i32 @write(i32 %v51)
  ret i32 0
partial.88:
  lshr i32 %merge0, 31
  add i32 %merge0, %v91
  and i32 %v92, -2
  sub i32 %merge0, %v93
  getelementptr [2 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 %v94
  getelementptr [4 x i32], ptr %v95, i32 0, i32 0
  add i32 %v3, %merge0
  add i32 %v97, 0
  store i32 %v98, ptr %v96
  add i32 %merge13, %v98
  getelementptr [4 x i32], ptr %v95, i32 0, i32 1
  add i32 %v97, 1
  store i32 %v101, ptr %v100
  add i32 %v99, %v101
  getelementptr [4 x i32], ptr %v95, i32 0, i32 2
  add i32 %v97, 2
  store i32 %v104, ptr %v103
  add i32 %v102, %v104
  getelementptr [4 x i32], ptr %v95, i32 0, i32 3
  add i32 %v97, 3
  store i32 %v107, ptr %v106
  add i32 %v105, %v107
  add i32 %merge0, 1
  lshr i32 %v109, 31
  add i32 %v109, %v110
  and i32 %v111, -2
  sub i32 %v109, %v112
  getelementptr [2 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 %v113
  getelementptr [4 x i32], ptr %v114, i32 0, i32 0
  add i32 %v3, %v109
  add i32 %v116, 0
  store i32 %v117, ptr %v115
  add i32 %v108, %v117
  getelementptr [4 x i32], ptr %v114, i32 0, i32 1
  add i32 %v116, 1
  store i32 %v120, ptr %v119
  add i32 %v118, %v120
  getelementptr [4 x i32], ptr %v114, i32 0, i32 2
  add i32 %v116, 2
  store i32 %v123, ptr %v122
  add i32 %v121, %v123
  getelementptr [4 x i32], ptr %v114, i32 0, i32 3
  add i32 %v116, 3
  store i32 %v126, ptr %v125
  add i32 %v124, %v126
  add i32 %v109, 1
  br label %while.body.0
partial.89:
  icmp slt i32 %merge0, %v1
  br i1 %v131, label %partial.90, label %while.end.1
partial.90:
  lshr i32 %merge0, 31
  add i32 %merge0, %v132
  and i32 %v133, -2
  sub i32 %merge0, %v134
  getelementptr [2 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 %v135
  getelementptr [4 x i32], ptr %v136, i32 0, i32 0
  add i32 %v3, %merge0
  add i32 %v138, 0
  store i32 %v139, ptr %v137
  add i32 %merge13, %v139
  getelementptr [4 x i32], ptr %v136, i32 0, i32 1
  add i32 %v138, 1
  store i32 %v142, ptr %v141
  add i32 %v140, %v142
  getelementptr [4 x i32], ptr %v136, i32 0, i32 2
  add i32 %v138, 2
  store i32 %v145, ptr %v144
  add i32 %v143, %v145
  getelementptr [4 x i32], ptr %v136, i32 0, i32 3
  add i32 %v138, 3
  store i32 %v148, ptr %v147
  add i32 %v146, %v148
  add i32 %merge0, 1
  br label %while.end.1
