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
  %merge25 = phi i32 [ 0, %while.end.1 ], [ %v77, %while.end.5 ]
  %merge26 = phi i32 [ 0, %while.end.1 ], [ %merge28, %while.end.5 ]
  %merge30 = phi i32 [ 1, %while.end.1 ], [ %merge32, %while.end.5 ]
  %merge34 = phi i32 [ 2, %while.end.1 ], [ %merge36, %while.end.5 ]
  %merge38 = phi i32 [ 3, %while.end.1 ], [ %merge40, %while.end.5 ]
  %v38 = icmp slt i32 1, %v3
  br i1 %v38, label %while.body.4, label %while.end.5
while.body.4:
  %merge6 = phi i32 [ 1, %while.body.2 ], [ %v72, %while.body.4 ]
  %merge5 = phi i32 [ %merge26, %while.body.2 ], [ %v47, %while.body.4 ]
  %merge7 = phi i32 [ %merge30, %while.body.2 ], [ %v56, %while.body.4 ]
  %merge8 = phi i32 [ %merge34, %while.body.2 ], [ %v63, %while.body.4 ]
  %merge9 = phi i32 [ %merge38, %while.body.2 ], [ %v70, %while.body.4 ]
  %v41 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge6
  %v42 = load i32, ptr %v41
  %v43 = add i32 %merge5, %v42
  %v45 = getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 %merge6
  %v46 = load i32, ptr %v45
  %v47 = add i32 %v43, %v46
  %v50 = getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 %merge6
  %v51 = load i32, ptr %v50
  %v53 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge6
  %v54 = load i32, ptr %v53
  %v55 = mul i32 %v51, %v54
  %v56 = add i32 %merge7, %v55
  %v59 = getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 %merge6
  %v60 = load i32, ptr %v59
  %v62 = mul i32 %v60, %merge6
  %v63 = add i32 %merge8, %v62
  %v66 = getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 %merge6
  %v67 = load i32, ptr %v66
  %v68 = add i32 %merge9, %v67
  %v70 = add i32 %v68, %merge25
  %v72 = add i32 %merge6, 1
  %v75 = icmp slt i32 %v72, %v3
  br i1 %v75, label %while.body.4, label %while.end.5
while.end.5:
  %merge28 = phi i32 [ %merge26, %while.body.2 ], [ %v47, %while.body.4 ]
  %merge32 = phi i32 [ %merge30, %while.body.2 ], [ %v56, %while.body.4 ]
  %merge36 = phi i32 [ %merge34, %while.body.2 ], [ %v63, %while.body.4 ]
  %merge40 = phi i32 [ %merge38, %while.body.2 ], [ %v70, %while.body.4 ]
  %v77 = add i32 %merge25, 1
  %v80 = icmp slt i32 %v77, %v1
  br i1 %v80, label %while.body.2, label %while.end.3
while.end.3:
  %merge14 = phi i32 [ 0, %while.end.1 ], [ %merge28, %while.end.5 ]
  %merge15 = phi i32 [ 1, %while.end.1 ], [ %merge32, %while.end.5 ]
  %merge16 = phi i32 [ 2, %while.end.1 ], [ %merge36, %while.end.5 ]
  %merge17 = phi i32 [ 3, %while.end.1 ], [ %merge40, %while.end.5 ]
  %v83 = add i32 %merge14, %merge15
  %v85 = add i32 %v83, %merge16
  %v87 = add i32 %v85, %merge17
  %v88 = call i32 @write(i32 %v87)
  %v90 = sub i32 %v3, 1
  %v91 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v90
  %v92 = load i32, ptr %v91
  %v93 = call i32 @write(i32 %v92)
  ret i32 0
