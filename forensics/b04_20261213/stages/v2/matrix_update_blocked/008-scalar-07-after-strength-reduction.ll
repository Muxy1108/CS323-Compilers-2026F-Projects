entry:
  call i32 @read()
  icmp slt i32 0, %v1
  icmp slt i32 0, %v1
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v24, %while.end.3 ]
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.left, i32 0, i32 %merge21
  mul i32 %merge21, 3
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.left, i32 0, i32 %merge21
  mul i32 %merge21, 3
  br i1 %v9, label %while.body.2, label %while.end.3
while.body.2:
  phi i32 [ 0, %while.body.0 ], [ %v165, %partial.153 ]
  add i32 %merge2, 1
  icmp slt i32 %v166, %v1
  br i1 %v167, label %partial.153, label %partial.154
while.end.3:
  add i32 %merge21, 1
  icmp slt i32 %v24, %v1
  br i1 %v27, label %while.body.0, label %while.end.1
while.end.1:
  icmp slt i32 0, %v1
  icmp slt i32 0, %v1
  br i1 %v30, label %while.body.4, label %while.end.5
while.body.4:
  phi i32 [ 0, %while.end.1 ], [ %v49, %while.end.7 ]
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.right, i32 0, i32 %merge22
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.right, i32 0, i32 %merge22
  br i1 %v34, label %while.body.6, label %while.end.7
while.body.6:
  phi i32 [ 0, %while.body.4 ], [ %v186, %partial.174 ]
  add i32 %merge9, 1
  icmp slt i32 %v187, %v1
  br i1 %v188, label %partial.174, label %partial.175
while.end.7:
  add i32 %merge22, 1
  icmp slt i32 %v49, %v1
  br i1 %v52, label %while.body.4, label %while.end.5
while.end.5:
  icmp slt i32 0, %v1
  icmp slt i32 0, %v1
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.left, i32 0, i32 0
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.right, i32 0, i32 0
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.result, i32 0, i32 0
  br i1 %v55, label %while.body.8, label %while.end.9
while.body.8:
  phi i32 [ 0, %while.end.5 ], [ %v82, %while.end.11 ]
  phi ptr [ %v195, %while.end.5 ], [ %v197, %while.end.11 ]
  phi ptr [ %v198, %while.end.5 ], [ %v200, %while.end.11 ]
  phi ptr [ %v201, %while.end.5 ], [ %v203, %while.end.11 ]
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.result, i32 0, i32 %merge23
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.left, i32 0, i32 %merge23
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.right, i32 0, i32 %merge23
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.result, i32 0, i32 %merge23
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.left, i32 0, i32 %merge23
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.right, i32 0, i32 %merge23
  br i1 %v59, label %while.body.10, label %while.end.11
while.body.10:
  phi i32 [ 0, %while.body.8 ], [ %v114, %partial.110 ]
  sub i32 %v1, %v113
  icmp sge i32 %v115, 8
  ptrtoint ptr %v196 to i64
  and i64 %v117, 15
  icmp eq i64 %v118, 0
  ptrtoint ptr %v199 to i64
  and i64 %v120, 15
  icmp eq i64 %v121, 0
  and i1 %v119, %v122
  ptrtoint ptr %v202 to i64
  and i64 %v124, 15
  icmp eq i64 %v125, 0
  and i1 %v123, %v126
  and i1 %v116, %v127
  br i1 %v128, label %partial.110, label %partial.111
while.end.11:
  add i32 %merge23, 1
  icmp slt i32 %v82, %v1
  getelementptr [1024 x i32], ptr %v196, i64 1
  getelementptr [1024 x i32], ptr %v199, i64 1
  getelementptr [1024 x i32], ptr %v202, i64 1
  br i1 %v85, label %while.body.8, label %while.end.9
while.end.9:
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.result, i32 0, i32 0
  getelementptr [1024 x i32], ptr %v86, i32 0, i32 0
  load i32, ptr %v87
  call i32 @write(i32 %v88)
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.result, i32 0, i32 0
  sub i32 %v1, 1
  getelementptr [1024 x i32], ptr %v90, i32 0, i32 %v92
  load i32, ptr %v93
  call i32 @write(i32 %v94)
  sub i32 %v1, 1
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.result, i32 0, i32 %v97
  getelementptr [1024 x i32], ptr %v98, i32 0, i32 0
  load i32, ptr %v99
  call i32 @write(i32 %v100)
  sub i32 %v1, 1
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.result, i32 0, i32 %v103
  sub i32 %v1, 1
  getelementptr [1024 x i32], ptr %v104, i32 0, i32 %v106
  load i32, ptr %v107
  call i32 @write(i32 %v108)
  ret i32 0
partial.110:
  getelementptr [1024 x i32], ptr %v129, i32 0, i32 %v113
  getelementptr [1024 x i32], ptr %v131, i32 0, i32 %v113
  getelementptr [1024 x i32], ptr %v133, i32 0, i32 %v113
  load <8 x i32>, ptr %v132, align 16
  load <8 x i32>, ptr %v134, align 16
  mul <8 x i32> %v135, <i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3>
  add <8 x i32> %v137, %v136
  store <8 x i32> %v138, ptr %v130, align 16
  add i32 %v113, 8
  br label %while.body.10
partial.111:
  phi i32 [ %v113, %while.body.10 ], [ %v152, %partial.112 ]
  icmp slt i32 %v139, %v1
  br i1 %v141, label %partial.112, label %while.end.11
partial.112:
  getelementptr [1024 x i32], ptr %v142, i32 0, i32 %v139
  getelementptr [1024 x i32], ptr %v144, i32 0, i32 %v139
  load i32, ptr %v145
  mul i32 %v146, 3
  getelementptr [1024 x i32], ptr %v148, i32 0, i32 %v139
  load i32, ptr %v149
  add i32 %v147, %v150
  store i32 %v151, ptr %v143
  add i32 %v139, 1
  br label %partial.111
partial.153:
  getelementptr [1024 x i32], ptr %v156, i32 0, i32 %merge2
  add i32 %v158, %merge2
  store i32 %v159, ptr %v157
  add i32 %merge2, 1
  getelementptr [1024 x i32], ptr %v161, i32 0, i32 %v160
  add i32 %v163, %v160
  store i32 %v164, ptr %v162
  add i32 %v160, 1
  br label %while.body.2
partial.154:
  icmp slt i32 %merge2, %v1
  br i1 %v168, label %partial.155, label %while.end.3
partial.155:
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.left, i32 0, i32 %merge21
  getelementptr [1024 x i32], ptr %v169, i32 0, i32 %merge2
  mul i32 %merge21, 3
  add i32 %v171, %merge2
  store i32 %v172, ptr %v170
  add i32 %merge2, 1
  br label %while.end.3
partial.174:
  getelementptr [1024 x i32], ptr %v177, i32 0, i32 %merge9
  mul i32 %merge9, 2
  sub i32 %merge22, %v179
  store i32 %v180, ptr %v178
  add i32 %merge9, 1
  getelementptr [1024 x i32], ptr %v182, i32 0, i32 %v181
  mul i32 %v181, 2
  sub i32 %merge22, %v184
  store i32 %v185, ptr %v183
  add i32 %v181, 1
  br label %while.body.6
partial.175:
  icmp slt i32 %merge9, %v1
  br i1 %v189, label %partial.176, label %while.end.7
partial.176:
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.right, i32 0, i32 %merge22
  getelementptr [1024 x i32], ptr %v190, i32 0, i32 %merge9
  mul i32 %merge9, 2
  sub i32 %merge22, %v192
  store i32 %v193, ptr %v191
  add i32 %merge9, 1
  br label %while.end.7
