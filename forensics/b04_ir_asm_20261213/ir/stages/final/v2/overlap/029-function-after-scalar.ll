entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v7 = icmp slt i32 0, %v1
  %v33 = getelementptr [4097 x i32], ptr @spl.global.a, i32 0, i32 1
  br i1 %v7, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v38, %partial.30 ]
  %v39 = add i32 %merge1, 1
  %v40 = icmp slt i32 %v39, %v1
  br i1 %v40, label %partial.30, label %partial.31
while.end.1:
  %v17 = getelementptr [4097 x i32], ptr @spl.global.a, i32 0, i32 %v3
  %v18 = load i32, ptr %v17
  %v19 = call i32 @write(i32 %v18)
  %v21 = sub i32 %v3, 1
  %v22 = getelementptr [4097 x i32], ptr @spl.global.a, i32 0, i32 %v21
  %v23 = load i32, ptr %v22
  %v24 = call i32 @write(i32 %v23)
  %v27 = getelementptr [4097 x i32], ptr @spl.global.b, i32 0, i32 %v21
  %v28 = load i32, ptr %v27
  %v29 = call i32 @write(i32 %v28)
  ret i32 0
partial.30:
  %v34 = call i32 @spl.fn.transform(ptr @spl.global.a, ptr %v33, i32 %v3)
  %v37 = call i32 @spl.fn.transform(ptr @spl.global.a, ptr %v33, i32 %v3)
  %v38 = add i32 %v39, 1
  br label %while.body.0
partial.31:
  %v41 = icmp slt i32 %merge1, %v1
  br i1 %v41, label %partial.32, label %while.end.1
partial.32:
  %v43 = call i32 @spl.fn.transform(ptr @spl.global.a, ptr %v33, i32 %v3)
  br label %while.end.1
