entry:
  call i32 @read()
  call i32 @read()
  icmp slt i32 0, 4096
  getelementptr [4096 x i32], ptr @spl.global.source, i32 0, i32 0
  getelementptr i32, ptr %v43, i32 4096
  br label %while.body.0
while.body.0:
  phi i32 [ 0, %entry ], [ %v11, %while.body.0 ]
  phi ptr [ %v43, %entry ], [ %v45, %while.body.0 ]
  store i32 %merge0, ptr %v44
  add i32 %merge0, 1
  icmp slt i32 %v11, 4096
  getelementptr i32, ptr %v44, i32 1
  icmp ne ptr %v45, %v46
  br i1 %v47, label %while.body.0, label %while.end.1
while.end.1:
  icmp slt i32 0, %v1
  icmp slt i32 0, %v3
  br i1 %v17, label %while.body.2, label %while.end.3
while.body.2:
  phi i32 [ 0, %while.end.1 ], [ %v34, %while.end.5 ]
  getelementptr [4096 x i32], ptr @spl.global.target, i32 0, i32 0
  getelementptr [4096 x i32], ptr @spl.global.source, i32 0, i32 0
  getelementptr i32, ptr %v48, i32 %v3
  br i1 %v20, label %while.body.4, label %while.end.5
while.body.4:
  phi i32 [ 0, %while.body.2 ], [ %v29, %while.body.4 ]
  phi ptr [ %v48, %while.body.2 ], [ %v50, %while.body.4 ]
  phi ptr [ %v51, %while.body.2 ], [ %v53, %while.body.4 ]
  getelementptr [4096 x i32], ptr @spl.global.source, i32 0, i32 %merge3
  load i32, ptr %v52
  mul i32 %v25, 3
  add i32 %v26, 1
  store i32 %v27, ptr %v49
  add i32 %merge3, 1
  icmp slt i32 %v29, %v3
  getelementptr i32, ptr %v49, i32 1
  getelementptr i32, ptr %v52, i32 1
  icmp ne ptr %v50, %v54
  br i1 %v55, label %while.body.4, label %while.end.5
while.end.5:
  add i32 %merge14, 1
  icmp slt i32 %v34, %v1
  br i1 %v37, label %while.body.2, label %while.end.3
while.end.3:
  sub i32 %v3, 1
  getelementptr [4096 x i32], ptr @spl.global.target, i32 0, i32 %v39
  load i32, ptr %v40
  call i32 @write(i32 %v41)
  ret i32 0
