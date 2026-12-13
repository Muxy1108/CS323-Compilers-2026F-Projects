entry:
  call i32 @read()
  call i32 @read()
  icmp slt i32 0, 4
  icmp slt i32 0, 6
  icmp slt i32 1, 6
  icmp slt i32 2, 6
  icmp slt i32 3, 6
  icmp slt i32 4, 6
  icmp slt i32 5, 6
  icmp slt i32 6, 6
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 0, i32 0
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 0, i32 1
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 0, i32 2
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 0, i32 3
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 0, i32 4
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 0, i32 5
  br label %while.body.0
while.body.0:
  phi i32 [ 0, %entry ], [ %v19, %while.end.3 ]
  phi ptr [ %v188, %entry ], [ %v190, %while.end.3 ]
  phi ptr [ %v191, %entry ], [ %v193, %while.end.3 ]
  phi ptr [ %v194, %entry ], [ %v196, %while.end.3 ]
  phi ptr [ %v197, %entry ], [ %v199, %while.end.3 ]
  phi ptr [ %v200, %entry ], [ %v202, %while.end.3 ]
  phi ptr [ %v203, %entry ], [ %v205, %while.end.3 ]
  br label %while.body.2
while.body.2:
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 %merge26
  store i32 0, ptr %v189
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 %merge26
  store i32 0, ptr %v192
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 %merge26
  store i32 0, ptr %v195
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 %merge26
  store i32 0, ptr %v198
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 %merge26
  store i32 0, ptr %v201
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 %merge26
  store i32 0, ptr %v204
  br label %while.end.3
while.end.3:
  add i32 %merge26, 1
  icmp slt i32 %v19, 4
  getelementptr i32, ptr %v189, i64 6
  getelementptr i32, ptr %v192, i64 6
  getelementptr i32, ptr %v195, i64 6
  getelementptr i32, ptr %v198, i64 6
  getelementptr i32, ptr %v201, i64 6
  getelementptr i32, ptr %v204, i64 6
  br i1 %v21, label %while.body.0, label %while.end.1
while.end.1:
  icmp slt i32 0, %v1
  icmp sge i32 5, 0
  icmp sge i32 4, 0
  icmp sge i32 3, 0
  icmp sge i32 2, 0
  icmp sge i32 1, 0
  icmp sge i32 0, 0
  icmp sge i32 -1, 0
  br i1 %v24, label %while.body.4, label %while.end.5
while.body.4:
  phi i32 [ 0, %while.end.1 ], [ %v53, %while.end.7 ]
  ashr i32 %merge4, 31
  and i32 %v27, 3
  add i32 %merge4, %v28
  and i32 %v29, -4
  sub i32 %merge4, %v30
  br label %while.body.6
while.body.6:
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 %v31
  getelementptr [6 x i32], ptr %v110, i32 0, i32 5
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 %v31
  getelementptr [6 x i32], ptr %v112, i32 0, i32 5
  load i32, ptr %v113
  add i32 %v114, %v3
  add i32 %v115, 5
  store i32 %v116, ptr %v111
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 %v31
  getelementptr [6 x i32], ptr %v118, i32 0, i32 4
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 %v31
  getelementptr [6 x i32], ptr %v120, i32 0, i32 4
  load i32, ptr %v121
  add i32 %v122, %v3
  add i32 %v123, 4
  store i32 %v124, ptr %v119
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 %v31
  getelementptr [6 x i32], ptr %v126, i32 0, i32 3
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 %v31
  getelementptr [6 x i32], ptr %v128, i32 0, i32 3
  load i32, ptr %v129
  add i32 %v130, %v3
  add i32 %v131, 3
  store i32 %v132, ptr %v127
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 %v31
  getelementptr [6 x i32], ptr %v134, i32 0, i32 2
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 %v31
  getelementptr [6 x i32], ptr %v136, i32 0, i32 2
  load i32, ptr %v137
  add i32 %v138, %v3
  add i32 %v139, 2
  store i32 %v140, ptr %v135
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 %v31
  getelementptr [6 x i32], ptr %v142, i32 0, i32 1
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 %v31
  getelementptr [6 x i32], ptr %v144, i32 0, i32 1
  load i32, ptr %v145
  add i32 %v146, %v3
  add i32 %v147, 1
  store i32 %v148, ptr %v143
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 %v31
  getelementptr [6 x i32], ptr %v150, i32 0, i32 0
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 %v31
  getelementptr [6 x i32], ptr %v152, i32 0, i32 0
  load i32, ptr %v153
  add i32 %v154, %v3
  add i32 %v155, 0
  store i32 %v156, ptr %v151
  br label %while.end.7
while.end.7:
  add i32 %merge4, 1
  icmp slt i32 %v53, %v1
  br i1 %v56, label %while.body.4, label %while.end.5
while.end.5:
  icmp slt i32 0, 4
  icmp slt i32 0, 6
  icmp slt i32 1, 6
  icmp slt i32 2, 6
  icmp slt i32 3, 6
  icmp slt i32 4, 6
  icmp slt i32 5, 6
  icmp slt i32 6, 6
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 0, i32 0
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 0, i32 1
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 0, i32 2
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 0, i32 3
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 0, i32 4
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 0, i32 5
  br label %while.body.8
while.body.8:
  phi i32 [ 0, %while.end.5 ], [ %v75, %while.end.11 ]
  phi i32 [ 0, %while.end.5 ], [ %v186, %while.end.11 ]
  phi ptr [ %v206, %while.end.5 ], [ %v208, %while.end.11 ]
  phi ptr [ %v209, %while.end.5 ], [ %v211, %while.end.11 ]
  phi ptr [ %v212, %while.end.5 ], [ %v214, %while.end.11 ]
  phi ptr [ %v215, %while.end.5 ], [ %v217, %while.end.11 ]
  phi ptr [ %v218, %while.end.5 ], [ %v220, %while.end.11 ]
  phi ptr [ %v221, %while.end.5 ], [ %v223, %while.end.11 ]
  br label %while.body.10
while.body.10:
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 %merge28
  load i32, ptr %v207
  add i32 %merge29, %v160
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 %merge28
  load i32, ptr %v210
  add i32 %v161, %v165
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 %merge28
  load i32, ptr %v213
  add i32 %v166, %v170
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 %merge28
  load i32, ptr %v216
  add i32 %v171, %v175
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 %merge28
  load i32, ptr %v219
  add i32 %v176, %v180
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 %merge28
  load i32, ptr %v222
  add i32 %v181, %v185
  br label %while.end.11
while.end.11:
  add i32 %merge28, 1
  icmp slt i32 %v75, 4
  getelementptr i32, ptr %v207, i64 6
  getelementptr i32, ptr %v210, i64 6
  getelementptr i32, ptr %v213, i64 6
  getelementptr i32, ptr %v216, i64 6
  getelementptr i32, ptr %v219, i64 6
  getelementptr i32, ptr %v222, i64 6
  br i1 %v77, label %while.body.8, label %while.end.9
while.end.9:
  call i32 @write(i32 %v186)
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 0
  getelementptr [6 x i32], ptr %v80, i32 0, i32 0
  load i32, ptr %v81
  call i32 @write(i32 %v82)
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 3
  getelementptr [6 x i32], ptr %v84, i32 0, i32 5
  load i32, ptr %v85
  call i32 @write(i32 %v86)
  call i32 @spl.fn.stride(i32 6)
  call i32 @write(i32 %v88)
  call i32 @spl.fn.affine_offset(i32 3)
  call i32 @write(i32 %v90)
  ret i32 0
