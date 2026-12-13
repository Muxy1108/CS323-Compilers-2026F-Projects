entry:
  call i32 @read()
  call i32 @read()
  icmp slt i32 0, %v1
  br i1 %v8, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v97, %block.inner.88 ]
  phi i32 [ 0, %entry ], [ %v92, %block.inner.88 ]
  add i32 %v90, 4
  icmp slt i32 %v95, %v1
  select i1 %v96, i32 %v95, i32 %v1
  icmp slt i32 %v90, %v1
  br i1 %v98, label %block.inner.88, label %while.end.1
while.end.1:
  phi i32 [ 0, %entry ], [ %v91, %while.body.0 ]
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
block.inner.88:
  phi i32 [ %v90, %while.body.0 ], [ %v119, %block.body.89 ]
  phi i32 [ %v91, %while.body.0 ], [ %v118, %block.body.89 ]
  icmp slt i32 %v93, %v97
  br i1 %v100, label %block.body.89, label %while.body.0
block.body.89:
  lshr i32 %v93, 31
  add i32 %v93, %v101
  and i32 %v102, -2
  sub i32 %v93, %v103
  getelementptr [2 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 %v104
  getelementptr [4 x i32], ptr %v105, i32 0, i32 0
  add i32 %v3, %v93
  add i32 %v107, 0
  store i32 %v108, ptr %v106
  add i32 %v92, %v108
  getelementptr [4 x i32], ptr %v105, i32 0, i32 1
  add i32 %v107, 1
  store i32 %v111, ptr %v110
  add i32 %v109, %v111
  getelementptr [4 x i32], ptr %v105, i32 0, i32 2
  add i32 %v107, 2
  store i32 %v114, ptr %v113
  add i32 %v112, %v114
  getelementptr [4 x i32], ptr %v105, i32 0, i32 3
  add i32 %v107, 3
  store i32 %v117, ptr %v116
  add i32 %v115, %v117
  add i32 %v93, 1
  br label %block.inner.88
