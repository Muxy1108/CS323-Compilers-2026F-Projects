entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v8 = icmp slt i32 0, %v1
  br i1 %v8, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v39, %while.end.3 ]
  %merge13 = phi i32 [ 0, %entry ], [ %merge14, %while.end.3 ]
  %v11 = lshr i32 %merge0, 31
  %v12 = add i32 %merge0, %v11
  %v13 = and i32 %v12, -2
  %v14 = sub i32 %merge0, %v13
  %v17 = icmp slt i32 0, 4
  br i1 %v17, label %while.body.2, label %while.end.3
while.body.2:
  %merge5 = phi i32 [ %merge13, %while.body.0 ], [ %v33, %while.body.2 ]
  %merge2 = phi i32 [ 0, %while.body.0 ], [ %v35, %while.body.2 ]
  %v19 = getelementptr [2 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 %v14
  %v21 = getelementptr [4 x i32], ptr %v19, i32 0, i32 %merge2
  %v24 = add i32 %v3, %merge0
  %v26 = add i32 %v24, %merge2
  store i32 %v26, ptr %v21
  %v29 = getelementptr [2 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 %v14
  %v31 = getelementptr [4 x i32], ptr %v29, i32 0, i32 %merge2
  %v32 = load i32, ptr %v31
  %v33 = add i32 %merge5, %v32
  %v35 = add i32 %merge2, 1
  %v37 = icmp slt i32 %v35, 4
  br i1 %v37, label %while.body.2, label %while.end.3
while.end.3:
  %merge14 = phi i32 [ %merge13, %while.body.0 ], [ %v33, %while.body.2 ]
  %v39 = add i32 %merge0, 1
  %v42 = icmp slt i32 %v39, %v1
  br i1 %v42, label %while.body.0, label %while.end.1
while.end.1:
  %merge8 = phi i32 [ 0, %entry ], [ %merge14, %while.end.3 ]
  %v44 = call i32 @write(i32 %merge8)
  %v45 = getelementptr [2 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 0
  %v46 = getelementptr [4 x i32], ptr %v45, i32 0, i32 0
  %v47 = load i32, ptr %v46
  %v48 = call i32 @write(i32 %v47)
  %v49 = getelementptr [2 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 1
  %v50 = getelementptr [4 x i32], ptr %v49, i32 0, i32 3
  %v51 = load i32, ptr %v50
  %v52 = call i32 @write(i32 %v51)
  ret i32 0
