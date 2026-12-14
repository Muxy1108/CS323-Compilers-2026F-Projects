declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.a = global [132 x [134 x i32]] zeroinitializer
@spl.global.b = global [132 x [134 x i32]] zeroinitializer
@spl.global.c = global [132 x [134 x i32]] zeroinitializer


define i32 @main0() {
entry:
  %v11 = alloca i32
  %v15 = alloca i32
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v5 = call i32 @read()
  %v10 = icmp slt i32 0, %v1
  %v14 = icmp slt i32 1, %v3
  %v18 = icmp slt i32 1, %v5
  br i1 %v10, label %while.body.0, label %while.end.1
while.body.0:
  %merge44 = phi i32 [ 0, %entry ], [ %v112, %while.end.3 ]
  %merge51 = phi i32 [ 0, %entry ], [ %merge49, %while.end.3 ]
  store i32 1, ptr %v11
  br i1 %v14, label %while.body.2, label %while.end.3
while.body.2:
  %merge50 = phi i32 [ %merge51, %while.body.0 ], [ %merge52, %while.end.5 ]
  store i32 1, ptr %v15
  %v20 = load i32, ptr %v11
  %v95 = load i32, ptr %v11
  %v21 = sub i32 %v20, 1
  %v27 = getelementptr [132 x [134 x i32]], ptr @spl.global.a, i32 0, i32 %v20
  %v41 = add i32 %v20, 1
  %v55 = getelementptr [132 x [134 x i32]], ptr @spl.global.c, i32 0, i32 %v20
  %v96 = getelementptr [132 x [134 x i32]], ptr @spl.global.c, i32 0, i32 %v95
  %v22 = getelementptr [132 x [134 x i32]], ptr @spl.global.a, i32 0, i32 %v21
  %v42 = getelementptr [132 x [134 x i32]], ptr @spl.global.a, i32 0, i32 %v41
  br i1 %v18, label %while.body.4, label %while.end.5
while.body.4:
  %merge47 = phi i32 [ %merge50, %while.body.2 ], [ %v100, %if.end.7 ]
  %v23 = load i32, ptr %v15
  %v24 = getelementptr [134 x i32], ptr %v22, i32 0, i32 %v23
  %v25 = load i32, ptr %v24
  %v29 = sub i32 %v23, 1
  %v30 = getelementptr [134 x i32], ptr %v27, i32 0, i32 %v29
  %v31 = load i32, ptr %v30
  %v32 = add i32 %v25, %v31
  %v36 = add i32 %v23, 1
  %v37 = getelementptr [134 x i32], ptr %v27, i32 0, i32 %v36
  %v38 = load i32, ptr %v37
  %v39 = add i32 %v32, %v38
  %v44 = getelementptr [134 x i32], ptr %v42, i32 0, i32 %v23
  %v45 = load i32, ptr %v44
  %v46 = add i32 %v39, %v45
  %v48 = add i32 %v46, %merge44
  %v50 = getelementptr [132 x [134 x i32]], ptr @spl.global.b, i32 0, i32 %v23
  %v52 = getelementptr [134 x i32], ptr %v50, i32 0, i32 %v20
  store i32 %v48, ptr %v52
  %v57 = getelementptr [134 x i32], ptr %v55, i32 0, i32 %v23
  %v62 = load i32, ptr %v52
  %v63 = mul i32 %v62, 3
  store i32 %v63, ptr %v57
  %v66 = add i32 %v20, %v23
  %v67 = sext i32 %v66 to i64
  %v68 = mul i64 %v67, 2863311531
  %v69 = ashr i64 %v68, 33
  %v70 = trunc i64 %v69 to i32
  %v71 = ashr i32 %v66, 31
  %v72 = sub i32 %v70, %v71
  %v73 = mul i32 %v72, 3
  %v74 = sub i32 %v66, %v73
  %v75 = icmp eq i32 %v74, 0
  br i1 %v75, label %if.then.6, label %if.else.8
if.then.6:
  %v76 = load i32, ptr %v11
  %v77 = getelementptr [132 x [134 x i32]], ptr @spl.global.a, i32 0, i32 %v76
  %v78 = load i32, ptr %v15
  %v79 = getelementptr [134 x i32], ptr %v77, i32 0, i32 %v78
  %v81 = getelementptr [132 x [134 x i32]], ptr @spl.global.c, i32 0, i32 %v76
  %v83 = getelementptr [134 x i32], ptr %v81, i32 0, i32 %v78
  %v84 = load i32, ptr %v83
  %v86 = sub i32 %v84, %merge44
  store i32 %v86, ptr %v79
  br label %if.end.7
if.else.8:
  %v87 = load i32, ptr %v11
  %v88 = getelementptr [132 x [134 x i32]], ptr @spl.global.a, i32 0, i32 %v87
  %v89 = load i32, ptr %v15
  %v90 = getelementptr [134 x i32], ptr %v88, i32 0, i32 %v89
  %v93 = add i32 %v48, %merge47
  store i32 %v93, ptr %v90
  br label %if.end.7
if.end.7:
  %v97 = load i32, ptr %v15
  %v98 = getelementptr [134 x i32], ptr %v96, i32 0, i32 %v97
  %v99 = load i32, ptr %v98
  %v100 = add i32 %merge47, %v99
  %v102 = add i32 %v97, 1
  store i32 %v102, ptr %v15
  %v105 = icmp slt i32 %v102, %v5
  br i1 %v105, label %while.body.4, label %while.end.5
while.end.5:
  %merge52 = phi i32 [ %merge50, %while.body.2 ], [ %v100, %if.end.7 ]
  %v106 = load i32, ptr %v11
  %v107 = add i32 %v106, 1
  store i32 %v107, ptr %v11
  %v110 = icmp slt i32 %v107, %v3
  br i1 %v110, label %while.body.2, label %while.end.3
while.end.3:
  %merge49 = phi i32 [ %merge51, %while.body.0 ], [ %merge52, %while.end.5 ]
  %v112 = add i32 %merge44, 1
  %v115 = icmp slt i32 %v112, %v1
  br i1 %v115, label %while.body.0, label %while.end.1
while.end.1:
  %merge20 = phi i32 [ 0, %entry ], [ %merge49, %while.end.3 ]
  %v117 = call i32 @write(i32 %merge20)
  %v119 = sub i32 %v3, 1
  %v120 = getelementptr [132 x [134 x i32]], ptr @spl.global.a, i32 0, i32 %v119
  %v122 = sub i32 %v5, 1
  %v123 = getelementptr [134 x i32], ptr %v120, i32 0, i32 %v122
  %v124 = load i32, ptr %v123
  %v125 = call i32 @write(i32 %v124)
  ret i32 0

}
