entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v7 = icmp slt i32 0, %v1
  br i1 %v7, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v35, %partial.29 ]
  %v36 = add i32 %merge1, 1
  %v37 = icmp slt i32 %v36, %v1
  br i1 %v37, label %partial.29, label %partial.30
while.end.1:
  %v16 = getelementptr [4097 x i32], ptr @spl.global.a, i32 0, i32 %v3
  %v17 = load i32, ptr %v16
  %v18 = call i32 @write(i32 %v17)
  %v20 = sub i32 %v3, 1
  %v21 = getelementptr [4097 x i32], ptr @spl.global.a, i32 0, i32 %v20
  %v22 = load i32, ptr %v21
  %v23 = call i32 @write(i32 %v22)
  %v26 = getelementptr [4097 x i32], ptr @spl.global.b, i32 0, i32 %v20
  %v27 = load i32, ptr %v26
  %v28 = call i32 @write(i32 %v27)
  ret i32 0
partial.29:
  %v32 = call i32 @spl.fn.transform(ptr @spl.global.a, ptr @spl.global.a, i32 %v3)
  %v34 = call i32 @spl.fn.transform(ptr @spl.global.a, ptr @spl.global.a, i32 %v3)
  %v35 = add i32 %v36, 1
  br label %while.body.0
partial.30:
  %v38 = icmp slt i32 %merge1, %v1
  br i1 %v38, label %partial.31, label %while.end.1
partial.31:
  %v39 = call i32 @spl.fn.transform(ptr @spl.global.a, ptr @spl.global.a, i32 %v3)
  br label %while.end.1
