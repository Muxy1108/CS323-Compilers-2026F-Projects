entry:
  %v60 = alloca i32
  %v61 = alloca i32
  %v1 = call i32 @read()
  %v5 = icmp slt i32 0, %v1
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  %merge32 = phi i32 [ 0, %entry ], [ %v24, %while.end.3 ]
  %v9 = icmp slt i32 0, %v1
  br i1 %v9, label %while.body.2, label %while.end.3
while.body.2:
  %merge2 = phi i32 [ 0, %while.body.0 ], [ %v19, %while.body.2 ]
  %v11 = getelementptr [192 x [192 x i32]], ptr @spl.global.left, i32 0, i32 %merge32
  %v13 = getelementptr [192 x i32], ptr %v11, i32 0, i32 %merge2
  %v15 = mul i32 %merge32, 10
  %v17 = add i32 %v15, %merge2
  store i32 %v17, ptr %v13
  %v19 = add i32 %merge2, 1
  %v22 = icmp slt i32 %v19, %v1
  br i1 %v22, label %while.body.2, label %while.end.3
while.end.3:
  %v24 = add i32 %merge32, 1
  %v27 = icmp slt i32 %v24, %v1
  br i1 %v27, label %while.body.0, label %while.end.1
while.end.1:
  %v30 = icmp slt i32 0, %v1
  br i1 %v30, label %while.body.4, label %while.end.5
while.body.4:
  %merge33 = phi i32 [ 0, %while.end.1 ], [ %v49, %while.end.7 ]
  %v34 = icmp slt i32 0, %v1
  br i1 %v34, label %while.body.6, label %while.end.7
while.body.6:
  %merge9 = phi i32 [ 0, %while.body.4 ], [ %v44, %while.body.6 ]
  %v36 = getelementptr [192 x [192 x i32]], ptr @spl.global.right, i32 0, i32 %merge33
  %v38 = getelementptr [192 x i32], ptr %v36, i32 0, i32 %merge9
  %v41 = mul i32 %merge9, 2
  %v42 = add i32 %merge33, %v41
  store i32 %v42, ptr %v38
  %v44 = add i32 %merge9, 1
  %v47 = icmp slt i32 %v44, %v1
  br i1 %v47, label %while.body.6, label %while.end.7
while.end.7:
  %v49 = add i32 %merge33, 1
  %v52 = icmp slt i32 %v49, %v1
  br i1 %v52, label %while.body.4, label %while.end.5
while.end.5:
  %v55 = icmp slt i32 0, %v1
  br i1 %v55, label %while.body.8, label %while.end.9
while.body.8:
  %merge35 = phi i32 [ 0, %while.end.5 ], [ %v94, %while.end.11 ]
  %v59 = icmp slt i32 0, %v1
  br i1 %v59, label %while.body.10, label %while.end.11
while.body.10:
  %merge36 = phi i32 [ 0, %while.body.8 ], [ %v89, %while.end.13 ]
  store i32 0, ptr %v60
  store i32 0, ptr %v61
  %v64 = icmp slt i32 0, %v1
  br i1 %v64, label %while.body.12, label %while.end.13
while.body.12:
  %v65 = load i32, ptr %v61
  %v67 = getelementptr [192 x [192 x i32]], ptr @spl.global.left, i32 0, i32 %merge35
  %v68 = load i32, ptr %v60
  %v69 = getelementptr [192 x i32], ptr %v67, i32 0, i32 %v68
  %v70 = load i32, ptr %v69
  %v72 = getelementptr [192 x [192 x i32]], ptr @spl.global.right, i32 0, i32 %v68
  %v74 = getelementptr [192 x i32], ptr %v72, i32 0, i32 %merge36
  %v75 = load i32, ptr %v74
  %v76 = mul i32 %v70, %v75
  %v77 = add i32 %v65, %v76
  store i32 %v77, ptr %v61
  %v79 = add i32 %v68, 1
  store i32 %v79, ptr %v60
  %v82 = icmp slt i32 %v79, %v1
  br i1 %v82, label %while.body.12, label %while.end.13
while.end.13:
  %v84 = getelementptr [192 x [192 x i32]], ptr @spl.global.product, i32 0, i32 %merge35
  %v86 = getelementptr [192 x i32], ptr %v84, i32 0, i32 %merge36
  %v87 = load i32, ptr %v61
  store i32 %v87, ptr %v86
  %v89 = add i32 %merge36, 1
  %v92 = icmp slt i32 %v89, %v1
  br i1 %v92, label %while.body.10, label %while.end.11
while.end.11:
  %v94 = add i32 %merge35, 1
  %v97 = icmp slt i32 %v94, %v1
  br i1 %v97, label %while.body.8, label %while.end.9
while.end.9:
  %v98 = getelementptr [192 x [192 x i32]], ptr @spl.global.product, i32 0, i32 0
  %v99 = getelementptr [192 x i32], ptr %v98, i32 0, i32 1
  %v100 = load i32, ptr %v99
  %v101 = call i32 @write(i32 %v100)
  %v103 = sub i32 %v1, 1
  %v104 = getelementptr [192 x [192 x i32]], ptr @spl.global.product, i32 0, i32 %v103
  %v105 = getelementptr [192 x i32], ptr %v104, i32 0, i32 0
  %v106 = load i32, ptr %v105
  %v107 = call i32 @write(i32 %v106)
  %v109 = sub i32 %v1, 1
  %v110 = getelementptr [192 x [192 x i32]], ptr @spl.global.product, i32 0, i32 %v109
  %v112 = sub i32 %v1, 1
  %v113 = getelementptr [192 x i32], ptr %v110, i32 0, i32 %v112
  %v114 = load i32, ptr %v113
  %v115 = call i32 @write(i32 %v114)
  %v118 = icmp slt i32 0, 3000000
  br i1 %v118, label %while.body.14, label %while.end.15
while.body.14:
  %merge29 = phi i32 [ 0, %while.end.9 ], [ %v125, %while.body.14 ]
  %merge28 = phi i32 [ 0, %while.end.9 ], [ %v123, %while.body.14 ]
  %v122 = mul i32 %merge29, %v1
  %v123 = add i32 %merge28, %v122
  %v125 = add i32 %merge29, 1
  %v127 = icmp slt i32 %v125, 3000000
  br i1 %v127, label %while.body.14, label %while.end.15
while.end.15:
  %merge31 = phi i32 [ 0, %while.end.9 ], [ %v123, %while.body.14 ]
  %v129 = call i32 @write(i32 %merge31)
  ret i32 0
