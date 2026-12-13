entry:
  alloca i32
  alloca i32
  call i32 @read()
  icmp slt i32 0, %v1
  icmp slt i32 0, %v1
  getelementptr [192 x [192 x i32]], ptr @spl.global.left, i32 0, i32 0
  getelementptr [192 x i32], ptr %v121, i32 %v1
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v24, %while.end.3 ]
  phi ptr [ %v121, %entry ], [ %v123, %while.end.3 ]
  mul i32 %merge28, 10
  getelementptr [192 x i32], ptr %v122, i32 0, i32 0
  getelementptr i32, ptr %v116, i32 %v1
  br i1 %v9, label %while.body.2, label %while.end.3
while.body.2:
  phi i32 [ 0, %while.body.0 ], [ %v19, %while.body.2 ]
  phi ptr [ %v116, %while.body.0 ], [ %v118, %while.body.2 ]
  add i32 %v15, %merge2
  store i32 %v17, ptr %v117
  add i32 %merge2, 1
  icmp slt i32 %v19, %v1
  getelementptr i32, ptr %v117, i32 1
  icmp ne ptr %v118, %v119
  br i1 %v120, label %while.body.2, label %while.end.3
while.end.3:
  add i32 %merge28, 1
  icmp slt i32 %v24, %v1
  getelementptr [192 x i32], ptr %v122, i32 1
  icmp ne ptr %v123, %v124
  br i1 %v125, label %while.body.0, label %while.end.1
while.end.1:
  icmp slt i32 0, %v1
  icmp slt i32 0, %v1
  getelementptr [192 x [192 x i32]], ptr @spl.global.right, i32 0, i32 0
  getelementptr [192 x i32], ptr %v131, i32 %v1
  br i1 %v30, label %while.body.4, label %while.end.5
while.body.4:
  phi i32 [ 0, %while.end.1 ], [ %v49, %while.end.7 ]
  phi ptr [ %v131, %while.end.1 ], [ %v133, %while.end.7 ]
  getelementptr [192 x i32], ptr %v132, i32 0, i32 0
  getelementptr i32, ptr %v126, i32 %v1
  br i1 %v34, label %while.body.6, label %while.end.7
while.body.6:
  phi i32 [ 0, %while.body.4 ], [ %v44, %while.body.6 ]
  phi ptr [ %v126, %while.body.4 ], [ %v128, %while.body.6 ]
  mul i32 %merge9, 2
  add i32 %merge29, %v41
  store i32 %v42, ptr %v127
  add i32 %merge9, 1
  icmp slt i32 %v44, %v1
  getelementptr i32, ptr %v127, i32 1
  icmp ne ptr %v128, %v129
  br i1 %v130, label %while.body.6, label %while.end.7
while.end.7:
  add i32 %merge29, 1
  icmp slt i32 %v49, %v1
  getelementptr [192 x i32], ptr %v132, i32 1
  icmp ne ptr %v133, %v134
  br i1 %v135, label %while.body.4, label %while.end.5
while.end.5:
  icmp slt i32 0, %v1
  icmp slt i32 0, %v1
  icmp slt i32 0, %v1
  getelementptr [192 x [192 x i32]], ptr @spl.global.left, i32 0, i32 0
  getelementptr [192 x [192 x i32]], ptr @spl.global.product, i32 0, i32 0
  getelementptr [192 x i32], ptr %v141, i32 %v1
  br i1 %v55, label %while.body.8, label %while.end.9
while.body.8:
  phi i32 [ 0, %while.end.5 ], [ %v94, %while.end.11 ]
  phi ptr [ %v141, %while.end.5 ], [ %v143, %while.end.11 ]
  phi ptr [ %v144, %while.end.5 ], [ %v146, %while.end.11 ]
  getelementptr [192 x [192 x i32]], ptr @spl.global.product, i32 0, i32 %merge31
  getelementptr [192 x i32], ptr %v145, i32 0, i32 0
  getelementptr i32, ptr %v136, i32 %v1
  br i1 %v59, label %while.body.10, label %while.end.11
while.body.10:
  phi i32 [ 0, %while.body.8 ], [ %v89, %while.end.13 ]
  phi ptr [ %v136, %while.body.8 ], [ %v138, %while.end.13 ]
  store i32 0, ptr %v60
  store i32 0, ptr %v61
  br i1 %v64, label %while.body.12, label %while.end.13
while.body.12:
  load i32, ptr %v61
  load i32, ptr %v60
  getelementptr [192 x i32], ptr %v142, i32 0, i32 %v68
  load i32, ptr %v69
  getelementptr [192 x [192 x i32]], ptr @spl.global.right, i32 0, i32 %v68
  getelementptr [192 x i32], ptr %v72, i32 0, i32 %merge32
  load i32, ptr %v74
  mul i32 %v70, %v75
  add i32 %v65, %v76
  store i32 %v77, ptr %v61
  add i32 %v68, 1
  store i32 %v79, ptr %v60
  icmp slt i32 %v79, %v1
  br i1 %v82, label %while.body.12, label %while.end.13
while.end.13:
  load i32, ptr %v61
  store i32 %v87, ptr %v137
  add i32 %merge32, 1
  icmp slt i32 %v89, %v1
  getelementptr i32, ptr %v137, i32 1
  icmp ne ptr %v138, %v139
  br i1 %v140, label %while.body.10, label %while.end.11
while.end.11:
  add i32 %merge31, 1
  icmp slt i32 %v94, %v1
  getelementptr [192 x i32], ptr %v142, i32 1
  getelementptr [192 x i32], ptr %v145, i32 1
  icmp ne ptr %v143, %v147
  br i1 %v148, label %while.body.8, label %while.end.9
while.end.9:
  getelementptr [192 x [192 x i32]], ptr @spl.global.product, i32 0, i32 0
  getelementptr [192 x i32], ptr %v98, i32 0, i32 1
  load i32, ptr %v99
  call i32 @write(i32 %v100)
  sub i32 %v1, 1
  getelementptr [192 x [192 x i32]], ptr @spl.global.product, i32 0, i32 %v103
  getelementptr [192 x i32], ptr %v104, i32 0, i32 0
  load i32, ptr %v105
  call i32 @write(i32 %v106)
  sub i32 %v1, 1
  getelementptr [192 x [192 x i32]], ptr @spl.global.product, i32 0, i32 %v109
  sub i32 %v1, 1
  getelementptr [192 x i32], ptr %v110, i32 0, i32 %v112
  load i32, ptr %v113
  call i32 @write(i32 %v114)
  ret i32 0
