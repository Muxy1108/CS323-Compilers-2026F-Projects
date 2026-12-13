entry:
  %v1 = call i32 @read()
  %v5 = icmp slt i32 0, %v1
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v18, %while.body.0 ]
  %v7 = getelementptr [1000000 x i32], ptr @spl.global.left, i32 0, i32 %merge0
  %v9 = add i32 %merge0, 1
  store i32 %v9, ptr %v7
  %v11 = getelementptr [1000000 x i32], ptr @spl.global.right, i32 0, i32 %merge0
  %v13 = getelementptr [1000000 x i32], ptr @spl.global.left, i32 0, i32 %merge0
  %v14 = load i32, ptr %v13
  %v16 = add i32 %v14, %merge0
  store i32 %v16, ptr %v11
  %v18 = add i32 %merge0, 1
  %v21 = icmp slt i32 %v18, %v1
  br i1 %v21, label %while.body.0, label %while.end.1
while.end.1:
  %v22 = getelementptr [1000000 x i32], ptr @spl.global.left, i32 0, i32 0
  %v23 = load i32, ptr %v22
  %v24 = call i32 @write(i32 %v23)
  %v25 = getelementptr [1000000 x i32], ptr @spl.global.right, i32 0, i32 0
  %v26 = load i32, ptr %v25
  %v27 = call i32 @write(i32 %v26)
  %v29 = sub i32 %v1, 1
  %v30 = getelementptr [1000000 x i32], ptr @spl.global.left, i32 0, i32 %v29
  %v31 = load i32, ptr %v30
  %v32 = call i32 @write(i32 %v31)
  %v34 = sub i32 %v1, 1
  %v35 = getelementptr [1000000 x i32], ptr @spl.global.right, i32 0, i32 %v34
  %v36 = load i32, ptr %v35
  %v37 = call i32 @write(i32 %v36)
  ret i32 0
