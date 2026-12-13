entry:
  %v1 = call i32 @read()
  %v4 = getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 0
  store i32 5, ptr %v4
  %v7 = icmp slt i32 0, %v1
  br i1 %v7, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v29, %while.body.0 ]
  %merge1 = phi i32 [ 0, %entry ], [ %v27, %while.body.0 ]
  %v9 = getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 0
  %v10 = load i32, ptr %v9
  %v11 = getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 1
  %v13 = add i32 %merge0, 2
  store i32 %v13, ptr %v11
  %v15 = getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 0
  %v16 = load i32, ptr %v15
  %v19 = add i32 %merge1, %v10
  %v21 = add i32 %v19, %v16
  %v22 = getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 1
  %v23 = load i32, ptr %v22
  %v24 = add i32 %v21, %v23
  %v25 = getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 1
  %v26 = load i32, ptr %v25
  %v27 = add i32 %v24, %v26
  %v29 = add i32 %merge0, 1
  %v32 = icmp slt i32 %v29, %v1
  br i1 %v32, label %while.body.0, label %while.end.1
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %v27, %while.body.0 ]
  %v34 = getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 0
  %v35 = load i32, ptr %v34
  %v37 = call i32 @spl.fn.mutate(ptr @spl.global.data, ptr @spl.global.data)
  %v39 = call i32 @write(i32 %merge3)
  %v41 = call i32 @write(i32 %v35)
  %v43 = call i32 @write(i32 %v37)
  %v44 = getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 0
  %v45 = load i32, ptr %v44
  %v46 = call i32 @write(i32 %v45)
  ret i32 0
