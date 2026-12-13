entry:
  call i32 @read()
  icmp slt i32 0, %v1
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v55, %block.inner.46 ]
  phi i32 [ 0, %entry ], [ %v50, %block.inner.46 ]
  add i32 %v48, 4
  icmp slt i32 %v53, %v1
  select i1 %v54, i32 %v53, i32 %v1
  icmp slt i32 %v48, %v1
  br i1 %v56, label %block.inner.46, label %while.end.1
while.end.1:
  phi i32 [ 0, %entry ], [ %v49, %while.body.0 ]
  call i32 @write(i32 %merge3)
  getelementptr [2 x i32], ptr @spl.global.data, i32 0, i32 0
  load i32, ptr %v40
  call i32 @write(i32 %v41)
  getelementptr [2 x i32], ptr @spl.global.data, i32 0, i32 1
  load i32, ptr %v43
  call i32 @write(i32 %v44)
  ret i32 0
block.inner.46:
  phi i32 [ %v48, %while.body.0 ], [ %v72, %block.body.47 ]
  phi i32 [ %v49, %while.body.0 ], [ %v71, %block.body.47 ]
  icmp slt i32 %v51, %v55
  br i1 %v58, label %block.body.47, label %while.body.0
block.body.47:
  lshr i32 %v51, 31
  add i32 %v51, %v59
  and i32 %v60, -2
  sub i32 %v51, %v61
  getelementptr [2 x i32], ptr @spl.global.data, i32 0, i32 %v62
  store i32 %v51, ptr %v63
  getelementptr [2 x i32], ptr @spl.global.data, i32 0, i32 %v62
  add i32 %v51, 10
  store i32 %v65, ptr %v64
  getelementptr [2 x i32], ptr @spl.global.data, i32 0, i32 %v62
  load i32, ptr %v66
  getelementptr [2 x i32], ptr @spl.global.data, i32 0, i32 %v62
  load i32, ptr %v68
  add i32 %v50, %v67
  add i32 %v70, %v69
  add i32 %v51, 1
  br label %block.inner.46
