entry:
  icmp slt i32 0, %arg0
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 1
  getelementptr [6 x i32], ptr %v7, i32 0, i32 0
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v13, %while.body.0 ]
  phi i32 [ 0, %entry ], [ %v11, %while.body.0 ]
  phi ptr [ %v17, %entry ], [ %v19, %while.body.0 ]
  load i32, ptr %v18
  add i32 %merge0, %v10
  add i32 %merge1, 2
  icmp slt i32 %v13, %arg0
  getelementptr i32, ptr %v18, i32 2
  br i1 %v16, label %while.body.0, label %while.end.1
while.end.1:
  phi i32 [ 0, %entry ], [ %v11, %while.body.0 ]
  ret i32 %merge3
