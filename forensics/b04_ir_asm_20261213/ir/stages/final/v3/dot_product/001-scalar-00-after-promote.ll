entry:
  call i32 @read()
  call i32 @read()
  icmp slt i32 0, 4096
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v14, %while.body.0 ]
  getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 %merge0
  store i32 %merge0, ptr %v8
  getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 %merge0
  store i32 %merge0, ptr %v11
  add i32 %merge0, 1
  icmp slt i32 %v14, 4096
  br i1 %v16, label %while.body.0, label %while.end.1
while.end.1:
  icmp slt i32 0, %v1
  br i1 %v21, label %while.body.2, label %while.end.3
while.body.2:
  phi i32 [ 0, %while.end.1 ], [ %v40, %while.end.5 ]
  phi i32 [ 0, %while.end.1 ], [ %merge18, %while.end.5 ]
  icmp slt i32 0, %v3
  br i1 %v24, label %while.body.4, label %while.end.5
while.body.4:
  phi i32 [ 0, %while.body.2 ], [ %v35, %while.body.4 ]
  phi i32 [ %merge17, %while.body.2 ], [ %v33, %while.body.4 ]
  getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 %merge4
  load i32, ptr %v27
  getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 %merge4
  load i32, ptr %v30
  mul i32 %v28, %v31
  add i32 %merge3, %v32
  add i32 %merge4, 1
  icmp slt i32 %v35, %v3
  br i1 %v38, label %while.body.4, label %while.end.5
while.end.5:
  phi i32 [ %merge17, %while.body.2 ], [ %v33, %while.body.4 ]
  add i32 %merge15, 1
  icmp slt i32 %v40, %v1
  br i1 %v43, label %while.body.2, label %while.end.3
while.end.3:
  phi i32 [ 0, %while.end.1 ], [ %merge18, %while.end.5 ]
  call i32 @write(i32 %merge8)
  ret i32 0
