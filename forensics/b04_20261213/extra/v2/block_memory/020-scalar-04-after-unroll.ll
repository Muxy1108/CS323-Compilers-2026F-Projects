entry:
  call i32 @read()
  getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 0
  store i32 5, ptr %v4
  icmp slt i32 0, %v1
  br i1 %v7, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v56, %block.inner.47 ]
  phi i32 [ 0, %entry ], [ %v51, %block.inner.47 ]
  add i32 %v49, 4
  icmp slt i32 %v54, %v1
  select i1 %v55, i32 %v54, i32 %v1
  icmp slt i32 %v49, %v1
  br i1 %v57, label %block.inner.47, label %while.end.1
while.end.1:
  phi i32 [ 0, %entry ], [ %v50, %while.body.0 ]
  getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 0
  load i32, ptr %v34
  call i32 @spl.fn.mutate(ptr @spl.global.data, ptr @spl.global.data)
  call i32 @write(i32 %merge3)
  call i32 @write(i32 %v35)
  call i32 @write(i32 %v37)
  getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 0
  load i32, ptr %v44
  call i32 @write(i32 %v45)
  ret i32 0
block.inner.47:
  phi i32 [ %v49, %while.body.0 ], [ %v74, %block.body.48 ]
  phi i32 [ %v50, %while.body.0 ], [ %v73, %block.body.48 ]
  icmp slt i32 %v52, %v56
  br i1 %v59, label %block.body.48, label %while.body.0
block.body.48:
  getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 0
  load i32, ptr %v60
  getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 1
  add i32 %v52, 2
  store i32 %v63, ptr %v62
  getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 0
  load i32, ptr %v64
  add i32 %v51, %v61
  add i32 %v66, %v65
  getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 1
  load i32, ptr %v68
  add i32 %v67, %v69
  getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 1
  load i32, ptr %v71
  add i32 %v70, %v72
  add i32 %v52, 1
  br label %block.inner.47
