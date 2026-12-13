entry:
  call i32 @read()
  getelementptr %struct.Pair, ptr @spl.global.pair, i32 0, i32 0
  store i32 3, ptr %v4
  getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 0
  store i32 5, ptr %v5
  icmp slt i32 0, %v1
  br i1 %v8, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v81, %partial.37 ]
  phi i32 [ 0, %entry ], [ %v80, %partial.37 ]
  add i32 %merge1, 1
  icmp slt i32 %v82, %v1
  br i1 %v83, label %partial.37, label %partial.38
while.end.1:
  phi i32 [ 0, %entry ], [ %merge0, %partial.38 ], [ %v104, %partial.39 ]
  call i32 @write(i32 %merge3)
  ret i32 0
partial.37:
  getelementptr %struct.Pair, ptr @spl.global.pair, i32 0, i32 1
  getelementptr %struct.Pair, ptr @spl.global.pair, i32 0, i32 1
  load i32, ptr %v41
  add i32 %v42, 1
  store i32 %v43, ptr %v40
  getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 1
  getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 1
  load i32, ptr %v45
  add i32 %v46, 1
  store i32 %v47, ptr %v44
  getelementptr %struct.Pair, ptr @spl.global.pair, i32 0, i32 0
  load i32, ptr %v48
  add i32 %merge0, %v49
  getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 0
  load i32, ptr %v51
  add i32 %v50, %v52
  getelementptr %struct.Pair, ptr @spl.global.pair, i32 0, i32 1
  load i32, ptr %v54
  add i32 %v53, %v55
  getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 1
  load i32, ptr %v57
  add i32 %v56, %v58
  add i32 %merge1, 1
  getelementptr %struct.Pair, ptr @spl.global.pair, i32 0, i32 1
  getelementptr %struct.Pair, ptr @spl.global.pair, i32 0, i32 1
  load i32, ptr %v62
  add i32 %v63, 1
  store i32 %v64, ptr %v61
  getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 1
  getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 1
  load i32, ptr %v66
  add i32 %v67, 1
  store i32 %v68, ptr %v65
  getelementptr %struct.Pair, ptr @spl.global.pair, i32 0, i32 0
  load i32, ptr %v69
  add i32 %v59, %v70
  getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 0
  load i32, ptr %v72
  add i32 %v71, %v73
  getelementptr %struct.Pair, ptr @spl.global.pair, i32 0, i32 1
  load i32, ptr %v75
  add i32 %v74, %v76
  getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 1
  load i32, ptr %v78
  add i32 %v77, %v79
  add i32 %v60, 1
  br label %while.body.0
partial.38:
  icmp slt i32 %merge1, %v1
  br i1 %v84, label %partial.39, label %while.end.1
partial.39:
  getelementptr %struct.Pair, ptr @spl.global.pair, i32 0, i32 1
  getelementptr %struct.Pair, ptr @spl.global.pair, i32 0, i32 1
  load i32, ptr %v86
  add i32 %v87, 1
  store i32 %v88, ptr %v85
  getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 1
  getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 1
  load i32, ptr %v90
  add i32 %v91, 1
  store i32 %v92, ptr %v89
  getelementptr %struct.Pair, ptr @spl.global.pair, i32 0, i32 0
  load i32, ptr %v93
  add i32 %merge0, %v94
  getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 0
  load i32, ptr %v96
  add i32 %v95, %v97
  getelementptr %struct.Pair, ptr @spl.global.pair, i32 0, i32 1
  load i32, ptr %v99
  add i32 %v98, %v100
  getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 1
  load i32, ptr %v102
  add i32 %v101, %v103
  add i32 %merge1, 1
  br label %while.end.1
