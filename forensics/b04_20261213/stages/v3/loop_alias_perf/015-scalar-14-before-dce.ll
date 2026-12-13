entry:
  call i32 @read()
  getelementptr [4 x [8 x i32]], ptr @spl.global.data, i32 0, i32 2
  getelementptr [8 x i32], ptr %v2, i32 0, i32 3
  store i32 5, ptr %v3
  icmp slt i32 0, %v1
  br i1 %v8, label %while.body.0, label %while.end.1
while.body.0:
  sub i32 %v1, 0
  mul i32 %v21, 5
  add i32 0, %v22
  add i32 %v1, 0
  br label %while.end.1
while.end.1:
  phi i32 [ 0, %entry ], [ %v13, %while.body.0 ]
  call i32 @write(i32 %merge3)
  ret i32 0
