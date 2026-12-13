entry:
  call i32 @read()
  icmp slt i32 0, %v1
  icmp slt i32 0, %v1
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.left, i32 0, i32 0
  getelementptr [1024 x i32], ptr %v115, i32 %v1
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v24, %while.end.3 ]
  phi ptr [ %v115, %entry ], [ %v117, %while.end.3 ]
  mul i32 %merge21, 3
  getelementptr [1024 x i32], ptr %v116, i32 0, i32 0
  getelementptr i32, ptr %v110, i32 %v1
  br i1 %v9, label %while.body.2, label %while.end.3
while.body.2:
  phi i32 [ 0, %while.body.0 ], [ %v19, %while.body.2 ]
  phi ptr [ %v110, %while.body.0 ], [ %v112, %while.body.2 ]
  add i32 %v15, %merge2
  store i32 %v17, ptr %v111
  add i32 %merge2, 1
  icmp slt i32 %v19, %v1
  getelementptr i32, ptr %v111, i32 1
  icmp ne ptr %v112, %v113
  br i1 %v114, label %while.body.2, label %while.end.3
while.end.3:
  add i32 %merge21, 1
  icmp slt i32 %v24, %v1
  getelementptr [1024 x i32], ptr %v116, i32 1
  icmp ne ptr %v117, %v118
  br i1 %v119, label %while.body.0, label %while.end.1
while.end.1:
  icmp slt i32 0, %v1
  icmp slt i32 0, %v1
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.right, i32 0, i32 0
  getelementptr [1024 x i32], ptr %v125, i32 %v1
  br i1 %v30, label %while.body.4, label %while.end.5
while.body.4:
  phi i32 [ 0, %while.end.1 ], [ %v49, %while.end.7 ]
  phi ptr [ %v125, %while.end.1 ], [ %v127, %while.end.7 ]
  getelementptr [1024 x i32], ptr %v126, i32 0, i32 0
  getelementptr i32, ptr %v120, i32 %v1
  br i1 %v34, label %while.body.6, label %while.end.7
while.body.6:
  phi i32 [ 0, %while.body.4 ], [ %v44, %while.body.6 ]
  phi ptr [ %v120, %while.body.4 ], [ %v122, %while.body.6 ]
  mul i32 %merge9, 2
  sub i32 %merge22, %v41
  store i32 %v42, ptr %v121
  add i32 %merge9, 1
  icmp slt i32 %v44, %v1
  getelementptr i32, ptr %v121, i32 1
  icmp ne ptr %v122, %v123
  br i1 %v124, label %while.body.6, label %while.end.7
while.end.7:
  add i32 %merge22, 1
  icmp slt i32 %v49, %v1
  getelementptr [1024 x i32], ptr %v126, i32 1
  icmp ne ptr %v127, %v128
  br i1 %v129, label %while.body.4, label %while.end.5
while.end.5:
  icmp slt i32 0, %v1
  icmp slt i32 0, %v1
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.result, i32 0, i32 0
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.left, i32 0, i32 0
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.right, i32 0, i32 0
  getelementptr [1024 x i32], ptr %v141, i32 %v1
  br i1 %v55, label %while.body.8, label %while.end.9
while.body.8:
  phi i32 [ 0, %while.end.5 ], [ %v82, %while.end.11 ]
  phi ptr [ %v141, %while.end.5 ], [ %v143, %while.end.11 ]
  phi ptr [ %v144, %while.end.5 ], [ %v146, %while.end.11 ]
  phi ptr [ %v147, %while.end.5 ], [ %v149, %while.end.11 ]
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.left, i32 0, i32 %merge23
  getelementptr [1024 x [1024 x i32]], ptr @spl.global.right, i32 0, i32 %merge23
  getelementptr [1024 x i32], ptr %v142, i32 0, i32 0
  getelementptr [1024 x i32], ptr %v145, i32 0, i32 0
  getelementptr [1024 x i32], ptr %v148, i32 0, i32 0
  getelementptr i32, ptr %v130, i32 %v1
  br i1 %v59, label %while.body.10, label %while.end.11
while.body.10:
  phi i32 [ 0, %while.body.8 ], [ %v77, %while.body.10 ]
  phi ptr [ %v130, %while.body.8 ], [ %v132, %while.body.10 ]
  phi ptr [ %v133, %while.body.8 ], [ %v135, %while.body.10 ]
  phi ptr [ %v136, %while.body.8 ], [ %v138, %while.body.10 ]
  getelementptr [1024 x i32], ptr %v145, i32 0, i32 %merge16
  load i32, ptr %v134
  mul i32 %v68, 3
  getelementptr [1024 x i32], ptr %v148, i32 0, i32 %merge16
  load i32, ptr %v137
  add i32 %v69, %v74
  store i32 %v75, ptr %v131
  add i32 %merge16, 1
  icmp slt i32 %v77, %v1
  getelementptr i32, ptr %v131, i32 1
  getelementptr i32, ptr %v134, i32 1
  getelementptr i32, ptr %v137, i32 1
  icmp ne ptr %v132, %v139
  br i1 %v140, label %while.body.10, label %while.end.11
while.end.11:
  add i32 %merge23, 1
  icmp slt i32 %v82, %v1
  getelementptr [1024 x i32], ptr %v142, i32 1
  getelementptr [1024 x i32], ptr %v145, i32 1
  getelementptr [1024 x i32], ptr %v148, i32 1
  icmp ne ptr %v143, %v150
  br i1 %v151, label %while.body.8, label %while.end.9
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
