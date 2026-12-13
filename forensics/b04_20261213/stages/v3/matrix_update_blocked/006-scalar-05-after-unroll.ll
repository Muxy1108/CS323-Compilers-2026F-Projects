entry:
  call i32 @read()
  icmp slt i32 0, %v1
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v24, %while.end.3 ]
  icmp slt i32 0, %v1
  br i1 %v9, label %while.body.2, label %while.end.3
while.body.2:
  phi i32 [ 0, %while.body.0 ], [ %v154, %partial.142 ]
  add i32 %merge2, 1
  icmp slt i32 %v155, %v1
  br i1 %v156, label %partial.142, label %partial.143
while.end.3:
  add i32 %merge21, 1
  icmp slt i32 %v24, %v1
  br i1 %v27, label %while.body.0, label %while.end.1
while.end.1:
  icmp slt i32 0, %v1
  br i1 %v30, label %while.body.4, label %while.end.5
while.body.4:
  phi i32 [ 0, %while.end.1 ], [ %v49, %while.end.7 ]
  icmp slt i32 0, %v1
  br i1 %v34, label %while.body.6, label %while.end.7
while.body.6:
  phi i32 [ 0, %while.body.4 ], [ %v175, %partial.163 ]
  add i32 %merge9, 1
  icmp slt i32 %v176, %v1
  br i1 %v177, label %partial.163, label %partial.164
while.end.7:
  add i32 %merge22, 1
  icmp slt i32 %v49, %v1
  br i1 %v52, label %while.body.4, label %while.end.5
while.end.5:
  icmp slt i32 0, %v1
  br i1 %v55, label %while.body.8, label %while.end.9
while.body.8:
  phi i32 [ 0, %while.end.5 ], [ %v82, %while.end.11 ]
  icmp slt i32 0, %v1
  br i1 %v59, label %while.body.10, label %while.end.11
while.body.10:
  icmp sge i32 %v1, 8
  br i1 %v115, label %partial.110, label %partial.112
while.end.11:
  add i32 %merge23, 1
  icmp slt i32 %v82, %v1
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
  phi i32 [ 0, %while.body.10 ], [ %v114, %partial.110 ]
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.result, i32 0, i32 %merge23
  getelementptr [1024 x i32], ptr %v116, i32 0, i32 %v113
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.left, i32 0, i32 %merge23
  getelementptr [1024 x i32], ptr %v118, i32 0, i32 %v113
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.right, i32 0, i32 %merge23
  getelementptr [1024 x i32], ptr %v120, i32 0, i32 %v113
  load <8 x i32>, ptr %v119, align 4
  load <8 x i32>, ptr %v121, align 4
  mul <8 x i32> %v122, <i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3>
  add <8 x i32> %v124, %v123
  store <8 x i32> %v125, ptr %v117, align 4
  add i32 %v113, 8
  sub i32 %v1, %v114
  icmp sge i32 %v126, 8
  br i1 %v127, label %partial.110, label %partial.111
partial.111:
  icmp slt i32 %v114, %v1
  br i1 %v128, label %partial.112, label %while.end.11
partial.112:
  phi i32 [ 0, %while.body.10 ], [ %v114, %partial.111 ], [ %v140, %partial.112 ]
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.result, i32 0, i32 %merge23
  getelementptr [1024 x i32], ptr %v130, i32 0, i32 %v129
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.left, i32 0, i32 %merge23
  getelementptr [1024 x i32], ptr %v132, i32 0, i32 %v129
  load i32, ptr %v133
  mul i32 %v134, 3
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.right, i32 0, i32 %merge23
  getelementptr [1024 x i32], ptr %v136, i32 0, i32 %v129
  load i32, ptr %v137
  add i32 %v135, %v138
  store i32 %v139, ptr %v131
  add i32 %v129, 1
  icmp slt i32 %v140, %v1
  br i1 %v141, label %partial.112, label %while.end.11
partial.142:
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.left, i32 0, i32 %merge21
  getelementptr [1024 x i32], ptr %v145, i32 0, i32 %merge2
  mul i32 %merge21, 3
  add i32 %v147, %merge2
  store i32 %v148, ptr %v146
  add i32 %merge2, 1
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.left, i32 0, i32 %merge21
  getelementptr [1024 x i32], ptr %v150, i32 0, i32 %v149
  mul i32 %merge21, 3
  add i32 %v152, %v149
  store i32 %v153, ptr %v151
  add i32 %v149, 1
  br label %while.body.2
partial.143:
  icmp slt i32 %merge2, %v1
  br i1 %v157, label %partial.144, label %while.end.3
partial.144:
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.left, i32 0, i32 %merge21
  getelementptr [1024 x i32], ptr %v158, i32 0, i32 %merge2
  mul i32 %merge21, 3
  add i32 %v160, %merge2
  store i32 %v161, ptr %v159
  add i32 %merge2, 1
  br label %while.end.3
partial.163:
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.right, i32 0, i32 %merge22
  getelementptr [1024 x i32], ptr %v166, i32 0, i32 %merge9
  mul i32 %merge9, 2
  sub i32 %merge22, %v168
  store i32 %v169, ptr %v167
  add i32 %merge9, 1
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.right, i32 0, i32 %merge22
  getelementptr [1024 x i32], ptr %v171, i32 0, i32 %v170
  mul i32 %v170, 2
  sub i32 %merge22, %v173
  store i32 %v174, ptr %v172
  add i32 %v170, 1
  br label %while.body.6
partial.164:
  icmp slt i32 %merge9, %v1
  br i1 %v178, label %partial.165, label %while.end.7
partial.165:
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.right, i32 0, i32 %merge22
  getelementptr [1024 x i32], ptr %v179, i32 0, i32 %merge9
  mul i32 %merge9, 2
  sub i32 %merge22, %v181
  store i32 %v182, ptr %v180
  add i32 %merge9, 1
  br label %while.end.7
