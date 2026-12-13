entry:
  %v0 = alloca [64 x i32]
  %v1 = alloca [64 x i32]
  %v3 = call i32 @read()
  %v6 = icmp slt i32 0, 64
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v14, %while.body.0 ]
  %v8 = getelementptr [64 x i32], ptr %v0, i32 0, i32 %merge0
  %v10 = add i32 %merge0, 1
  store i32 %v10, ptr %v8
  %v12 = getelementptr [64 x i32], ptr %v1, i32 0, i32 %merge0
  store i32 0, ptr %v12
  %v14 = add i32 %merge0, 1
  %v16 = icmp slt i32 %v14, 64
  br i1 %v16, label %while.body.0, label %while.end.1
while.end.1:
  %v18 = call i32 @spl.fn.transform(ptr %v0, ptr %v1, i32 %v3)
  %v20 = call i32 @spl.fn.transform(ptr %v0, ptr %v0, i32 %v3)
  %v21 = getelementptr [64 x i32], ptr %v1, i32 0, i32 0
  %v22 = load i32, ptr %v21
  %v23 = call i32 @write(i32 %v22)
  %v25 = sub i32 %v3, 1
  %v26 = getelementptr [64 x i32], ptr %v1, i32 0, i32 %v25
  %v27 = load i32, ptr %v26
  %v28 = call i32 @write(i32 %v27)
  %v29 = getelementptr [64 x i32], ptr %v0, i32 0, i32 0
  %v30 = load i32, ptr %v29
  %v31 = call i32 @write(i32 %v30)
  %v33 = sub i32 %v3, 1
  %v34 = getelementptr [64 x i32], ptr %v0, i32 0, i32 %v33
  %v35 = load i32, ptr %v34
  %v36 = call i32 @write(i32 %v35)
  ret i32 0
