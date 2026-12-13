entry:
  call i32 @read()
  icmp slt i32 0, %v1
  getelementptr [8 x [8 x i32]], ptr @spl.global.matrix, i32 0, i32 0
  add i32 0, 1
  getelementptr [8 x [8 x i32]], ptr @spl.global.matrix, i32 0, i32 2
  add i32 2, 1
  getelementptr [8 x [8 x i32]], ptr @spl.global.matrix, i32 0, i32 4
  add i32 4, 1
  getelementptr [8 x i32], ptr %v43, i32 0, i32 1
  getelementptr [8 x i32], ptr %v48, i32 0, i32 3
  getelementptr [8 x i32], ptr %v53, i32 0, i32 5
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v84, %block.inner.75 ]
  phi i32 [ 0, %entry ], [ %v79, %block.inner.75 ]
  add i32 %v77, 4
  icmp slt i32 %v82, %v1
  select i1 %v83, i32 %v82, i32 %v1
  icmp slt i32 %v77, %v1
  br i1 %v85, label %block.inner.75, label %while.end.1
while.end.1:
  phi i32 [ 0, %entry ], [ %v78, %while.body.0 ]
  call i32 @write(i32 %merge6)
  ret i32 0
block.inner.75:
  phi i32 [ %v77, %while.body.0 ], [ %v94, %block.body.76 ]
  phi i32 [ %v78, %while.body.0 ], [ %v93, %block.body.76 ]
  icmp slt i32 %v80, %v84
  br i1 %v87, label %block.body.76, label %while.body.0
block.body.76:
  add i32 %v80, 0
  store i32 %v88, ptr %v45
  add i32 %v80, 2
  store i32 %v89, ptr %v50
  add i32 %v80, 4
  store i32 %v90, ptr %v55
  add i32 %v79, %v90
  add i32 %v91, %v89
  add i32 %v92, %v88
  add i32 %v80, 1
  br label %block.inner.75
