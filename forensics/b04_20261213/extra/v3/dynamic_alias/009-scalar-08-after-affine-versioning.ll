entry:
  call i32 @read()
  icmp slt i32 0, %v1
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v76, %partial.46 ]
  phi i32 [ 0, %entry ], [ %v75, %partial.46 ]
  add i32 %merge0, 1
  icmp slt i32 %v77, %v1
  br i1 %v78, label %partial.46, label %partial.47
while.end.1:
  phi i32 [ 0, %entry ], [ %merge1, %partial.47 ], [ %v92, %partial.48 ]
  call i32 @write(i32 %merge3)
  getelementptr [2 x i32], ptr @spl.global.data, i32 0, i32 0
  load i32, ptr %v40
  call i32 @write(i32 %v41)
  getelementptr [2 x i32], ptr @spl.global.data, i32 0, i32 1
  load i32, ptr %v43
  call i32 @write(i32 %v44)
  ret i32 0
partial.46:
  lshr i32 %merge0, 31
  add i32 %merge0, %v49
  and i32 %v50, -2
  sub i32 %merge0, %v51
  getelementptr [2 x i32], ptr @spl.global.data, i32 0, i32 %v52
  store i32 %merge0, ptr %v53
  getelementptr [2 x i32], ptr @spl.global.data, i32 0, i32 %v52
  add i32 %merge0, 10
  store i32 %v55, ptr %v54
  getelementptr [2 x i32], ptr @spl.global.data, i32 0, i32 %v52
  load i32, ptr %v56
  getelementptr [2 x i32], ptr @spl.global.data, i32 0, i32 %v52
  load i32, ptr %v58
  add i32 %merge1, %v57
  add i32 %v60, %v59
  add i32 %merge0, 1
  lshr i32 %v62, 31
  add i32 %v62, %v63
  and i32 %v64, -2
  sub i32 %v62, %v65
  getelementptr [2 x i32], ptr @spl.global.data, i32 0, i32 %v66
  store i32 %v62, ptr %v67
  getelementptr [2 x i32], ptr @spl.global.data, i32 0, i32 %v66
  add i32 %v62, 10
  store i32 %v69, ptr %v68
  getelementptr [2 x i32], ptr @spl.global.data, i32 0, i32 %v66
  load i32, ptr %v70
  getelementptr [2 x i32], ptr @spl.global.data, i32 0, i32 %v66
  load i32, ptr %v72
  add i32 %v61, %v71
  add i32 %v74, %v73
  add i32 %v62, 1
  br label %while.body.0
partial.47:
  icmp slt i32 %merge0, %v1
  br i1 %v79, label %partial.48, label %while.end.1
partial.48:
  lshr i32 %merge0, 31
  add i32 %merge0, %v80
  and i32 %v81, -2
  sub i32 %merge0, %v82
  getelementptr [2 x i32], ptr @spl.global.data, i32 0, i32 %v83
  store i32 %merge0, ptr %v84
  getelementptr [2 x i32], ptr @spl.global.data, i32 0, i32 %v83
  add i32 %merge0, 10
  store i32 %v86, ptr %v85
  getelementptr [2 x i32], ptr @spl.global.data, i32 0, i32 %v83
  load i32, ptr %v87
  getelementptr [2 x i32], ptr @spl.global.data, i32 0, i32 %v83
  load i32, ptr %v89
  add i32 %merge1, %v88
  add i32 %v91, %v90
  add i32 %merge0, 1
  br label %while.end.1
