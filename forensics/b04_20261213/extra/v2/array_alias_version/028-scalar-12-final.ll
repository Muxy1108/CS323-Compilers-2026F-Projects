entry:
  %v0 = alloca [64 x i32]
  %v1 = alloca [64 x i32]
  %v3 = call i32 @read()
  %v37 = getelementptr [64 x i32], ptr %v0, i32 0, i32 0
  %v40 = getelementptr i32, ptr %v37, i32 64
  %v42 = getelementptr [64 x i32], ptr %v1, i32 0, i32 0
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v10, %while.body.0 ]
  %v38 = phi ptr [ %v37, %entry ], [ %v39, %while.body.0 ]
  %v43 = phi ptr [ %v42, %entry ], [ %v44, %while.body.0 ]
  %v10 = add i32 %merge0, 1
  store i32 %v10, ptr %v38
  store i32 0, ptr %v43
  %v39 = getelementptr i32, ptr %v38, i64 1
  %v41 = icmp ne ptr %v39, %v40
  %v44 = getelementptr i32, ptr %v43, i64 1
  br i1 %v41, label %while.body.0, label %while.end.1
while.end.1:
  %v18 = call i32 @spl.fn.transform(ptr %v0, ptr %v1, i32 %v3)
  %v20 = call i32 @spl.fn.transform(ptr %v0, ptr %v0, i32 %v3)
  %v22 = load i32, ptr %v42
  %v23 = call i32 @write(i32 %v22)
  %v25 = sub i32 %v3, 1
  %v26 = getelementptr [64 x i32], ptr %v1, i32 0, i32 %v25
  %v27 = load i32, ptr %v26
  %v28 = call i32 @write(i32 %v27)
  %v30 = load i32, ptr %v37
  %v31 = call i32 @write(i32 %v30)
  %v34 = getelementptr [64 x i32], ptr %v0, i32 0, i32 %v25
  %v35 = load i32, ptr %v34
  %v36 = call i32 @write(i32 %v35)
  ret i32 0
