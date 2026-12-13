entry:
  call i32 @read()
  call i32 @read()
  icmp slt i32 0, 4096
  br i1 %v11, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v30, %while.body.0 ]
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge0
  store i32 %merge0, ptr %v13
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 %merge0
  sub i32 %v3, %merge0
  store i32 %v19, ptr %v16
  getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 %merge0
  add i32 %merge0, 1
  store i32 %v23, ptr %v21
  getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 %merge0
  add i32 %v3, %merge0
  store i32 %v28, ptr %v25
  add i32 %merge0, 1
  icmp slt i32 %v30, 4096
  br i1 %v32, label %while.body.0, label %while.end.1
while.end.1:
  icmp slt i32 0, %v1
  br i1 %v35, label %while.body.2, label %while.end.3
while.body.2:
  phi i32 [ 0, %while.end.1 ], [ %v63, %while.end.5 ]
  phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  icmp slt i32 1, %v3
  br i1 %v38, label %while.body.4, label %while.end.5
while.body.4:
  phi i32 [ 1, %while.body.2 ], [ %v58, %while.body.4 ]
  phi i32 [ %merge23, %while.body.2 ], [ %v56, %while.body.4 ]
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge5
  store i32 %merge5, ptr %v40
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 %merge5
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge5
  load i32, ptr %v45
  store i32 %v46, ptr %v43
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge5
  add i32 %merge5, %merge22
  store i32 %v51, ptr %v48
  getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 %merge5
  load i32, ptr %v54
  add i32 %merge7, %v55
  add i32 %merge5, 1
  icmp slt i32 %v58, %v3
  br i1 %v61, label %while.body.4, label %while.end.5
while.end.5:
  phi i32 [ %merge23, %while.body.2 ], [ %v56, %while.body.4 ]
  add i32 %merge22, 1
  icmp slt i32 %v63, %v1
  br i1 %v66, label %while.body.2, label %while.end.3
while.end.3:
  phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  add i32 %merge11, 1
  add i32 %v69, 2
  add i32 %v71, 3
  call i32 @write(i32 %v73)
  sub i32 %v3, 1
  getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v76
  load i32, ptr %v77
  call i32 @write(i32 %v78)
  ret i32 0
