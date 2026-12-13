entry:
  %v1 = call i32 @read()
  %v5 = icmp slt i32 0, %v1
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v20, %while.body.0 ]
  %v7 = getelementptr [4 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 %merge0
  %v9 = getelementptr [4 x i32], ptr %v7, i32 0, i32 %merge0
  %v11 = add i32 %merge0, 10
  store i32 %v11, ptr %v9
  %v13 = getelementptr [4 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 %merge0
  %v15 = add i32 %merge0, 1
  %v16 = getelementptr [4 x i32], ptr %v13, i32 0, i32 %v15
  %v18 = add i32 %merge0, 20
  store i32 %v18, ptr %v16
  %v20 = add i32 %merge0, 1
  %v23 = icmp slt i32 %v20, %v1
  br i1 %v23, label %while.body.0, label %while.end.1
while.end.1:
  %v24 = getelementptr [4 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 0
  %v25 = getelementptr [4 x i32], ptr %v24, i32 0, i32 0
  %v26 = load i32, ptr %v25
  %v27 = call i32 @write(i32 %v26)
  %v28 = getelementptr [4 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 1
  %v29 = getelementptr [4 x i32], ptr %v28, i32 0, i32 1
  %v30 = load i32, ptr %v29
  %v31 = call i32 @write(i32 %v30)
  %v32 = getelementptr [4 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 2
  %v33 = getelementptr [4 x i32], ptr %v32, i32 0, i32 2
  %v34 = load i32, ptr %v33
  %v35 = call i32 @write(i32 %v34)
  %v36 = getelementptr [4 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 2
  %v37 = getelementptr [4 x i32], ptr %v36, i32 0, i32 3
  %v38 = load i32, ptr %v37
  %v39 = call i32 @write(i32 %v38)
  %v40 = getelementptr [4 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 1
  %v41 = getelementptr [4 x i32], ptr %v40, i32 0, i32 2
  %v42 = load i32, ptr %v41
  %v43 = call i32 @write(i32 %v42)
  ret i32 0
