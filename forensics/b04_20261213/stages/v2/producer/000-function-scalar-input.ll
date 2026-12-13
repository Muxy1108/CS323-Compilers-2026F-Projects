entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v11 = icmp slt i32 0, 4096
  br i1 %v11, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v30, %while.body.0 ]
  %v13 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge0
  store i32 %merge0, ptr %v13
  %v16 = getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 %merge0
  %v19 = sub i32 %v3, %merge0
  store i32 %v19, ptr %v16
  %v21 = getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 %merge0
  %v23 = add i32 %merge0, 1
  store i32 %v23, ptr %v21
  %v25 = getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 %merge0
  %v28 = add i32 %v3, %merge0
  store i32 %v28, ptr %v25
  %v30 = add i32 %merge0, 1
  %v32 = icmp slt i32 %v30, 4096
  br i1 %v32, label %while.body.0, label %while.end.1
while.end.1:
  %v35 = icmp slt i32 0, %v1
  br i1 %v35, label %while.body.2, label %while.end.3
while.body.2:
  %merge27 = phi i32 [ 0, %while.end.1 ], [ %v64, %while.end.7 ]
  %merge33 = phi i32 [ 0, %while.end.1 ], [ %merge32, %while.end.7 ]
  %v38 = icmp slt i32 0, %v3
  br i1 %v38, label %while.body.4, label %while.end.5
while.body.4:
  %merge5 = phi i32 [ 0, %while.body.2 ], [ %v45, %while.body.4 ]
  %v40 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge5
  %v43 = add i32 %merge5, %merge27
  store i32 %v43, ptr %v40
  %v45 = add i32 %merge5, 1
  %v48 = icmp slt i32 %v45, %v3
  br i1 %v48, label %while.body.4, label %while.end.5
while.end.5:
  %v51 = icmp slt i32 0, %v3
  br i1 %v51, label %while.body.6, label %while.end.7
while.body.6:
  %merge10 = phi i32 [ 0, %while.end.5 ], [ %v59, %while.body.6 ]
  %merge9 = phi i32 [ %merge33, %while.end.5 ], [ %v57, %while.body.6 ]
  %v54 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge10
  %v55 = load i32, ptr %v54
  %v56 = mul i32 %v55, 3
  %v57 = add i32 %merge9, %v56
  %v59 = add i32 %merge10, 1
  %v62 = icmp slt i32 %v59, %v3
  br i1 %v62, label %while.body.6, label %while.end.7
while.end.7:
  %merge32 = phi i32 [ %merge33, %while.end.5 ], [ %v57, %while.body.6 ]
  %v64 = add i32 %merge27, 1
  %v67 = icmp slt i32 %v64, %v1
  br i1 %v67, label %while.body.2, label %while.end.3
while.end.3:
  %merge14 = phi i32 [ 0, %while.end.1 ], [ %merge32, %while.end.7 ]
  %v70 = add i32 %merge14, 1
  %v72 = add i32 %v70, 2
  %v74 = add i32 %v72, 3
  %v75 = call i32 @write(i32 %v74)
  %v77 = sub i32 %v3, 1
  %v78 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v77
  %v79 = load i32, ptr %v78
  %v80 = call i32 @write(i32 %v79)
  ret i32 0
