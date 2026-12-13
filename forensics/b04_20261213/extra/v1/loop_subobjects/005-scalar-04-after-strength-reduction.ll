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
  load i32, ptr %v18
  load i32, ptr %v21
  br i1 %v8, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v31, %while.body.0 ]
  phi i32 [ 0, %entry ], [ %v29, %while.body.0 ]
  load i32, ptr %v10
  add i32 %v11, 1
  store i32 %v12, ptr %v9
  load i32, ptr %v14
  add i32 %v15, 1
  store i32 %v16, ptr %v13
  add i32 %merge0, %v19
  add i32 %v20, %v22
  load i32, ptr %v24
  add i32 %v23, %v25
  load i32, ptr %v27
  add i32 %v26, %v28
  add i32 %merge1, 1
  icmp slt i32 %v31, %v1
  br i1 %v34, label %while.body.0, label %while.end.1
while.end.1:
  phi i32 [ 0, %entry ], [ %v29, %while.body.0 ]
  call i32 @write(i32 %merge3)
  ret i32 0
