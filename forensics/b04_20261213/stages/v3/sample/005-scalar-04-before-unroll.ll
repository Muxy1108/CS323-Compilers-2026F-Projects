entry:
  call i32 @read()
  call i32 @read()
  icmp slt i32 0, %v1
  br i1 %v8, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ %v3, %entry ], [ %v28, %while.body.0 ]
  phi i32 [ 0, %entry ], [ %v41, %while.body.0 ]
  phi i32 [ 0, %entry ], [ %v39, %while.body.0 ]
  mul i32 %merge0, 17
  sext i32 %merge1 to i64
  mul i64 %v12, 354224107
  ashr i64 %v13, 35
  trunc i64 %v14 to i32
  ashr i32 %merge1, 31
  sub i32 %v15, %v16
  mul i32 %v17, 97
  sub i32 %merge1, %v18
  add i32 %v10, %v19
  sext i32 %v20 to i64
  mul i64 %v21, 175916583
  ashr i64 %v22, 44
  trunc i64 %v23 to i32
  ashr i32 %v20, 31
  sub i32 %v24, %v25
  mul i32 %v26, 100003
  sub i32 %v20, %v27
  add i32 %merge2, %v28
  sext i32 %v31 to i64
  mul i64 %v32, 175916583
  ashr i64 %v33, 44
  trunc i64 %v34 to i32
  ashr i32 %v31, 31
  sub i32 %v35, %v36
  mul i32 %v37, 100003
  sub i32 %v31, %v38
  add i32 %merge1, 1
  icmp slt i32 %v41, %v1
  br i1 %v44, label %while.body.0, label %while.end.1
while.end.1:
  phi i32 [ 0, %entry ], [ %v39, %while.body.0 ]
  call i32 @write(i32 %merge4)
  ret i32 0
