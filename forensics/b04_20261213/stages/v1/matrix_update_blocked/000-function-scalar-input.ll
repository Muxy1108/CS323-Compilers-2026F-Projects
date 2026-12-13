entry:
  %v1 = call i32 @read()
  %v5 = icmp slt i32 0, %v1
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  %merge21 = phi i32 [ 0, %entry ], [ %v24, %while.end.3 ]
  %v9 = icmp slt i32 0, %v1
  br i1 %v9, label %while.body.2, label %while.end.3
while.body.2:
  %merge2 = phi i32 [ 0, %while.body.0 ], [ %v19, %while.body.2 ]
  %v11 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.left, i32 0, i32 %merge21
  %v13 = getelementptr [1024 x i32], ptr %v11, i32 0, i32 %merge2
  %v15 = mul i32 %merge21, 3
  %v17 = add i32 %v15, %merge2
  store i32 %v17, ptr %v13
  %v19 = add i32 %merge2, 1
  %v22 = icmp slt i32 %v19, %v1
  br i1 %v22, label %while.body.2, label %while.end.3
while.end.3:
  %v24 = add i32 %merge21, 1
  %v27 = icmp slt i32 %v24, %v1
  br i1 %v27, label %while.body.0, label %while.end.1
while.end.1:
  %v30 = icmp slt i32 0, %v1
  br i1 %v30, label %while.body.4, label %while.end.5
while.body.4:
  %merge22 = phi i32 [ 0, %while.end.1 ], [ %v49, %while.end.7 ]
  %v34 = icmp slt i32 0, %v1
  br i1 %v34, label %while.body.6, label %while.end.7
while.body.6:
  %merge9 = phi i32 [ 0, %while.body.4 ], [ %v44, %while.body.6 ]
  %v36 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.right, i32 0, i32 %merge22
  %v38 = getelementptr [1024 x i32], ptr %v36, i32 0, i32 %merge9
  %v41 = mul i32 %merge9, 2
  %v42 = sub i32 %merge22, %v41
  store i32 %v42, ptr %v38
  %v44 = add i32 %merge9, 1
  %v47 = icmp slt i32 %v44, %v1
  br i1 %v47, label %while.body.6, label %while.end.7
while.end.7:
  %v49 = add i32 %merge22, 1
  %v52 = icmp slt i32 %v49, %v1
  br i1 %v52, label %while.body.4, label %while.end.5
while.end.5:
  %v55 = icmp slt i32 0, %v1
  br i1 %v55, label %while.body.8, label %while.end.9
while.body.8:
  %merge23 = phi i32 [ 0, %while.end.5 ], [ %v82, %while.end.11 ]
  %v59 = icmp slt i32 0, %v1
  br i1 %v59, label %while.body.10, label %while.end.11
while.body.10:
  %merge16 = phi i32 [ 0, %while.body.8 ], [ %v77, %while.body.10 ]
  %v61 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.result, i32 0, i32 %merge23
  %v63 = getelementptr [1024 x i32], ptr %v61, i32 0, i32 %merge16
  %v65 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.left, i32 0, i32 %merge23
  %v67 = getelementptr [1024 x i32], ptr %v65, i32 0, i32 %merge16
  %v68 = load i32, ptr %v67
  %v69 = mul i32 %v68, 3
  %v71 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.right, i32 0, i32 %merge23
  %v73 = getelementptr [1024 x i32], ptr %v71, i32 0, i32 %merge16
  %v74 = load i32, ptr %v73
  %v75 = add i32 %v69, %v74
  store i32 %v75, ptr %v63
  %v77 = add i32 %merge16, 1
  %v80 = icmp slt i32 %v77, %v1
  br i1 %v80, label %while.body.10, label %while.end.11
while.end.11:
  %v82 = add i32 %merge23, 1
  %v85 = icmp slt i32 %v82, %v1
  br i1 %v85, label %while.body.8, label %while.end.9
while.end.9:
  %v86 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.result, i32 0, i32 0
  %v87 = getelementptr [1024 x i32], ptr %v86, i32 0, i32 0
  %v88 = load i32, ptr %v87
  %v89 = call i32 @write(i32 %v88)
  %v90 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.result, i32 0, i32 0
  %v92 = sub i32 %v1, 1
  %v93 = getelementptr [1024 x i32], ptr %v90, i32 0, i32 %v92
  %v94 = load i32, ptr %v93
  %v95 = call i32 @write(i32 %v94)
  %v97 = sub i32 %v1, 1
  %v98 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.result, i32 0, i32 %v97
  %v99 = getelementptr [1024 x i32], ptr %v98, i32 0, i32 0
  %v100 = load i32, ptr %v99
  %v101 = call i32 @write(i32 %v100)
  %v103 = sub i32 %v1, 1
  %v104 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.result, i32 0, i32 %v103
  %v106 = sub i32 %v1, 1
  %v107 = getelementptr [1024 x i32], ptr %v104, i32 0, i32 %v106
  %v108 = load i32, ptr %v107
  %v109 = call i32 @write(i32 %v108)
  ret i32 0
