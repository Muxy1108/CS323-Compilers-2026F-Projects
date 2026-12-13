entry:
  %v1 = call i32 @read()
  %v5 = icmp slt i32 0, %v1
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v11, %while.body.0 ]
  %v7 = getelementptr [1000000 x i32], ptr @spl.global.left, i32 0, i32 %merge0
  %v9 = add i32 %merge0, 1
  store i32 %v9, ptr %v7
  %v11 = add i32 %merge0, 1
  %v14 = icmp slt i32 %v11, %v1
  br i1 %v14, label %while.body.0, label %while.end.1
while.end.1:
  %v17 = icmp slt i32 0, %v1
  br i1 %v17, label %while.body.2, label %while.end.3
while.body.2:
  %merge3 = phi i32 [ 0, %while.end.1 ], [ %v23, %while.body.2 ]
  %v19 = getelementptr [1000000 x i32], ptr @spl.global.right, i32 0, i32 %merge3
  %v21 = add i32 %merge3, 2
  store i32 %v21, ptr %v19
  %v23 = add i32 %merge3, 1
  %v26 = icmp slt i32 %v23, %v1
  br i1 %v26, label %while.body.2, label %while.end.3
while.end.3:
  %v27 = getelementptr [1000000 x i32], ptr @spl.global.left, i32 0, i32 0
  %v28 = load i32, ptr %v27
  %v29 = call i32 @write(i32 %v28)
  %v30 = getelementptr [1000000 x i32], ptr @spl.global.right, i32 0, i32 0
  %v31 = load i32, ptr %v30
  %v32 = call i32 @write(i32 %v31)
  %v34 = sub i32 %v1, 1
  %v35 = getelementptr [1000000 x i32], ptr @spl.global.left, i32 0, i32 %v34
  %v36 = load i32, ptr %v35
  %v37 = call i32 @write(i32 %v36)
  %v39 = sub i32 %v1, 1
  %v40 = getelementptr [1000000 x i32], ptr @spl.global.right, i32 0, i32 %v39
  %v41 = load i32, ptr %v40
  %v42 = call i32 @write(i32 %v41)
  ret i32 0
