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
  %merge21 = phi i32 [ 0, %while.end.1 ], [ %v52, %while.end.5 ]
  %merge23 = phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  %v38 = icmp slt i32 1, %v3
  br i1 %v38, label %while.body.4, label %while.end.5
while.body.4:
  %merge6 = phi i32 [ 1, %while.body.2 ], [ %v47, %while.body.4 ]
  %merge5 = phi i32 [ %merge23, %while.body.2 ], [ %v45, %while.body.4 ]
  %v41 = mul i32 %merge6, 3
  %v42 = add i32 %v41, 1
  %v43 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v42
  %v44 = load i32, ptr %v43
  %v45 = add i32 %merge5, %v44
  %v47 = add i32 %merge6, 1
  %v50 = icmp slt i32 %v47, %v3
  br i1 %v50, label %while.body.4, label %while.end.5
while.end.5:
  %merge25 = phi i32 [ %merge23, %while.body.2 ], [ %v45, %while.body.4 ]
  %v52 = add i32 %merge21, 1
  %v55 = icmp slt i32 %v52, %v1
  br i1 %v55, label %while.body.2, label %while.end.3
while.end.3:
  %merge10 = phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  %v58 = add i32 %merge10, 1
  %v60 = add i32 %v58, 2
  %v62 = add i32 %v60, 3
  %v63 = call i32 @write(i32 %v62)
  %v65 = sub i32 %v3, 1
  %v66 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v65
  %v67 = load i32, ptr %v66
  %v68 = call i32 @write(i32 %v67)
  ret i32 0
