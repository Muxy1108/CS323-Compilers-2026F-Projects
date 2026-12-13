entry:
  call i32 @read()
  call i32 @read()
  icmp slt i32 0, 4096
  getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 0
  getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 0
  getelementptr i32, ptr %v46, i32 4096
  br label %while.body.0
while.body.0:
  phi i32 [ 0, %entry ], [ %v14, %while.body.0 ]
  phi ptr [ %v46, %entry ], [ %v48, %while.body.0 ]
  phi ptr [ %v49, %entry ], [ %v51, %while.body.0 ]
  store i32 %merge0, ptr %v47
  getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 %merge0
  store i32 %merge0, ptr %v50
  add i32 %merge0, 1
  icmp slt i32 %v14, 4096
  getelementptr i32, ptr %v47, i32 1
  getelementptr i32, ptr %v50, i32 1
  icmp ne ptr %v48, %v52
  br i1 %v53, label %while.body.0, label %while.end.1
while.end.1:
  icmp slt i32 0, %v1
  icmp slt i32 0, %v3
  br i1 %v21, label %while.body.2, label %while.end.3
while.body.2:
  phi i32 [ 0, %while.end.1 ], [ %v40, %while.end.5 ]
  phi i32 [ 0, %while.end.1 ], [ %merge18, %while.end.5 ]
  getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 0
  getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 0
  getelementptr i32, ptr %v54, i32 %v3
  br i1 %v24, label %while.body.4, label %while.end.5
while.body.4:
  phi i32 [ 0, %while.body.2 ], [ %v35, %while.body.4 ]
  phi i32 [ %merge17, %while.body.2 ], [ %v33, %while.body.4 ]
  phi ptr [ %v54, %while.body.2 ], [ %v56, %while.body.4 ]
  phi ptr [ %v57, %while.body.2 ], [ %v59, %while.body.4 ]
  load i32, ptr %v55
  getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 %merge4
  load i32, ptr %v58
  mul i32 %v28, %v31
  add i32 %merge3, %v32
  add i32 %merge4, 1
  icmp slt i32 %v35, %v3
  getelementptr i32, ptr %v55, i32 1
  getelementptr i32, ptr %v58, i32 1
  icmp ne ptr %v56, %v60
  br i1 %v61, label %while.body.4, label %while.end.5
while.end.5:
  phi i32 [ %merge17, %while.body.2 ], [ %v33, %while.body.4 ]
  add i32 %merge15, 1
  icmp slt i32 %v40, %v1
  br i1 %v43, label %while.body.2, label %while.end.3
while.end.3:
  phi i32 [ 0, %while.end.1 ], [ %merge18, %while.end.5 ]
  call i32 @write(i32 %merge8)
  ret i32 0
