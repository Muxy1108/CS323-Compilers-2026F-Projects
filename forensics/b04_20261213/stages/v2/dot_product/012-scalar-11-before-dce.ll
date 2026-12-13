entry:
  call i32 @read()
  call i32 @read()
  icmp slt i32 0, 4096
  getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 0
  getelementptr i32, ptr %v97, i32 4096
  getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 0
  br label %while.body.0
while.body.0:
  phi i32 [ 0, %entry ], [ %v14, %while.body.0 ]
  phi ptr [ %v97, %entry ], [ %v99, %while.body.0 ]
  phi ptr [ %v102, %entry ], [ %v104, %while.body.0 ]
  store i32 %merge0, ptr %v98
  store i32 %merge0, ptr %v103
  add i32 %merge0, 1
  icmp slt i32 %v14, 4096
  getelementptr i32, ptr %v98, i64 1
  icmp ne ptr %v99, %v100
  getelementptr i32, ptr %v103, i64 1
  br i1 %v101, label %while.body.0, label %while.end.1
while.end.1:
  icmp slt i32 0, %v1
  icmp slt i32 0, %v3
  br i1 %v21, label %while.body.2, label %while.end.3
while.body.2:
  phi i32 [ 0, %while.end.1 ], [ %v40, %while.end.5 ]
  phi i32 [ 0, %while.end.1 ], [ %merge18, %while.end.5 ]
  br i1 %v24, label %while.body.4, label %while.end.5
while.body.4:
  phi <8 x i32> [ <i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0>, %while.body.2 ], [ %v52, %partial.46 ]
  phi i32 [ 0, %while.body.2 ], [ %v53, %partial.46 ]
  sub i32 %v3, %v51
  icmp sge i32 %v54, 8
  ptrtoint ptr @spl.global.left to i64
  and i64 %v56, 15
  icmp eq i64 %v57, 0
  ptrtoint ptr @spl.global.right to i64
  and i64 %v59, 15
  icmp eq i64 %v60, 0
  and i1 %v58, %v61
  and i1 %v55, %v62
  br i1 %v63, label %partial.46, label %partial.47
while.end.5:
  phi i32 [ %merge17, %while.body.2 ], [ %v69, %partial.48 ]
  add i32 %merge15, 1
  icmp slt i32 %v40, %v1
  br i1 %v43, label %while.body.2, label %while.end.3
while.end.3:
  phi i32 [ 0, %while.end.1 ], [ %merge18, %while.end.5 ]
  call i32 @write(i32 %merge8)
  ret i32 0
partial.46:
  getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 %v51
  getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 %v51
  load <8 x i32>, ptr %v64, align 16
  load <8 x i32>, ptr %v65, align 16
  mul <8 x i32> %v66, %v67
  add <8 x i32> %v50, %v68
  add i32 %v51, 8
  br label %while.body.4
partial.47:
  extractelement <8 x i32> %v50, i32 0
  add i32 %merge17, %v71
  extractelement <8 x i32> %v50, i32 1
  add i32 %v72, %v73
  extractelement <8 x i32> %v50, i32 2
  add i32 %v74, %v75
  extractelement <8 x i32> %v50, i32 3
  add i32 %v76, %v77
  extractelement <8 x i32> %v50, i32 4
  add i32 %v78, %v79
  extractelement <8 x i32> %v50, i32 5
  add i32 %v80, %v81
  extractelement <8 x i32> %v50, i32 6
  add i32 %v82, %v83
  extractelement <8 x i32> %v50, i32 7
  add i32 %v84, %v85
  br label %partial.48
partial.48:
  phi i32 [ %v86, %partial.47 ], [ %v95, %partial.49 ]
  phi i32 [ %v51, %partial.47 ], [ %v96, %partial.49 ]
  icmp slt i32 %v70, %v3
  br i1 %v89, label %partial.49, label %while.end.5
partial.49:
  getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 %v70
  load i32, ptr %v90
  getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 %v70
  load i32, ptr %v92
  mul i32 %v91, %v93
  add i32 %v69, %v94
  add i32 %v70, 1
  br label %partial.48
