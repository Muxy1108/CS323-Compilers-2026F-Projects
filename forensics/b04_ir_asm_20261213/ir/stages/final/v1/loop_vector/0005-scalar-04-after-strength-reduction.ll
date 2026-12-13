entry:
  call i32 @read()
  call i32 @read()
  icmp slt i32 0, 4096
  getelementptr [4096 x i32], ptr @spl.global.data, i32 0, i32 0
  getelementptr i32, ptr %v41, i32 4096
  br label %while.body.0
while.body.0:
  phi i32 [ 0, %entry ], [ %v11, %while.body.0 ]
  phi ptr [ %v41, %entry ], [ %v43, %while.body.0 ]
  store i32 %merge0, ptr %v42
  add i32 %merge0, 1
  icmp slt i32 %v11, 4096
  getelementptr i32, ptr %v42, i32 1
  icmp ne ptr %v43, %v44
  br i1 %v45, label %while.body.0, label %while.end.1
while.end.1:
  icmp slt i32 0, %v1
  icmp slt i32 0, %v3
  br i1 %v18, label %while.body.2, label %while.end.3
while.body.2:
  phi i32 [ 0, %while.end.1 ], [ %v35, %while.end.5 ]
  phi i32 [ 0, %while.end.1 ], [ %merge18, %while.end.5 ]
  getelementptr [4096 x i32], ptr @spl.global.data, i32 0, i32 0
  getelementptr i32, ptr %v46, i32 %v3
  br i1 %v22, label %while.body.4, label %while.end.5
while.body.4:
  phi i32 [ %merge17, %while.body.2 ], [ %v28, %while.body.4 ]
  phi i32 [ 0, %while.body.2 ], [ %v30, %while.body.4 ]
  phi ptr [ %v46, %while.body.2 ], [ %v48, %while.body.4 ]
  load i32, ptr %v47
  mul i32 %v26, 3
  add i32 %merge3, %v27
  add i32 %merge4, 1
  icmp slt i32 %v30, %v3
  getelementptr i32, ptr %v47, i32 1
  icmp ne ptr %v48, %v49
  br i1 %v50, label %while.body.4, label %while.end.5
while.end.5:
  phi i32 [ %merge17, %while.body.2 ], [ %v28, %while.body.4 ]
  add i32 %merge15, 1
  icmp slt i32 %v35, %v1
  br i1 %v38, label %while.body.2, label %while.end.3
while.end.3:
  phi i32 [ 0, %while.end.1 ], [ %merge18, %while.end.5 ]
  call i32 @write(i32 %merge8)
  ret i32 0
