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
  %merge22 = phi i32 [ 0, %while.end.1 ], [ %v64, %while.end.5 ]
  %merge23 = phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  %v38 = icmp slt i32 1, %v3
  br i1 %v38, label %while.body.4, label %while.end.5
while.body.4:
  %merge7 = phi i32 [ 1, %while.body.2 ], [ %v59, %while.body.4 ]
  %merge5 = phi i32 [ %merge23, %while.body.2 ], [ %v57, %while.body.4 ]
  %v41 = ashr i32 %merge22, 31
  %v42 = and i32 %v41, 3
  %v43 = add i32 %merge22, %v42
  %v44 = and i32 %v43, -4
  %v45 = sub i32 %merge22, %v44
  %v46 = getelementptr [4 x [8 x [4096 x i32]]], ptr @spl.global.cube, i32 0, i32 %v45
  %v48 = ashr i32 %merge22, 31
  %v49 = and i32 %v48, 7
  %v50 = add i32 %merge22, %v49
  %v51 = and i32 %v50, -8
  %v52 = sub i32 %merge22, %v51
  %v53 = getelementptr [8 x [4096 x i32]], ptr %v46, i32 0, i32 %v52
  %v55 = getelementptr [4096 x i32], ptr %v53, i32 0, i32 %merge7
  %v56 = load i32, ptr %v55
  %v57 = add i32 %merge5, %v56
  %v59 = add i32 %merge7, 1
  %v62 = icmp slt i32 %v59, %v3
  br i1 %v62, label %while.body.4, label %while.end.5
while.end.5:
  %merge25 = phi i32 [ %merge23, %while.body.2 ], [ %v57, %while.body.4 ]
  %v64 = add i32 %merge22, 1
  %v67 = icmp slt i32 %v64, %v1
  br i1 %v67, label %while.body.2, label %while.end.3
while.end.3:
  %merge11 = phi i32 [ 0, %while.end.1 ], [ %merge25, %while.end.5 ]
  %v70 = add i32 %merge11, 1
  %v72 = add i32 %v70, 2
  %v74 = add i32 %v72, 3
  %v75 = call i32 @write(i32 %v74)
  %v77 = sub i32 %v3, 1
  %v78 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v77
  %v79 = load i32, ptr %v78
  %v80 = call i32 @write(i32 %v79)
  ret i32 0
