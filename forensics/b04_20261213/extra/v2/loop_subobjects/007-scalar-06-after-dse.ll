entry:
  call i32 @read()
  getelementptr %struct.Pair, ptr @spl.global.pair, i32 0, i32 0
  store i32 3, ptr %v4
  getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 0
  store i32 5, ptr %v5
  icmp slt i32 0, %v1
  getelementptr %struct.Pair, ptr @spl.global.pair, i32 0, i32 1
  getelementptr %struct.Pair, ptr @spl.global.pair, i32 0, i32 1
  getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 1
  getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 1
  getelementptr %struct.Pair, ptr @spl.global.pair, i32 0, i32 0
  getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 0
  getelementptr %struct.Pair, ptr @spl.global.pair, i32 0, i32 1
  getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 1
  load i32, ptr %v58
  load i32, ptr %v61
  br i1 %v8, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v46, %block.inner.37 ]
  phi i32 [ 0, %entry ], [ %v41, %block.inner.37 ]
  add i32 %v39, 4
  icmp slt i32 %v44, %v1
  select i1 %v45, i32 %v44, i32 %v1
  icmp slt i32 %v39, %v1
  br i1 %v47, label %block.inner.37, label %while.end.1
while.end.1:
  phi i32 [ 0, %entry ], [ %v40, %while.body.0 ]
  call i32 @write(i32 %merge3)
  ret i32 0
block.inner.37:
  phi i32 [ %v39, %while.body.0 ], [ %v70, %block.body.38 ]
  phi i32 [ %v40, %while.body.0 ], [ %v69, %block.body.38 ]
  icmp slt i32 %v42, %v46
  br i1 %v49, label %block.body.38, label %while.body.0
block.body.38:
  load i32, ptr %v51
  add i32 %v52, 1
  store i32 %v53, ptr %v50
  load i32, ptr %v55
  add i32 %v56, 1
  store i32 %v57, ptr %v54
  add i32 %v41, %v59
  add i32 %v60, %v62
  load i32, ptr %v64
  add i32 %v63, %v65
  load i32, ptr %v67
  add i32 %v66, %v68
  add i32 %v42, 1
  br label %block.inner.37
