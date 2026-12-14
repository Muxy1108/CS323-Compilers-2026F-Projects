declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.a = global [32 x [32 x [96 x i32]]] zeroinitializer
@spl.global.b = global [32 x [32 x [96 x i32]]] zeroinitializer


define i32 @main0() {
entry:
  %v17 = alloca i32
  %v24 = alloca i32
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v5 = call i32 @read()
  %v7 = call i32 @read()
  %v12 = icmp slt i32 0, %v1
  %v16 = icmp slt i32 0, %v3
  %v26 = sub i32 %v7, 1
  %v28 = icmp sge i32 %v26, 0
  %v98 = getelementptr [32 x [32 x [96 x i32]]], ptr @spl.global.a, i32 0, i32 0
  %v107 = getelementptr [32 x [96 x i32]], ptr %v98, i32 %v3
  br i1 %v12, label %while.body.0, label %while.end.1
while.body.0:
  %merge50 = phi i32 [ 0, %entry ], [ %v85, %while.end.3 ]
  %merge59 = phi i32 [ 0, %entry ], [ %merge57, %while.end.3 ]
  br i1 %v16, label %while.body.2, label %while.end.3
while.body.2:
  %merge62 = phi i32 [ %merge59, %while.body.0 ], [ %merge61, %while.end.5 ]
  %merge66 = phi i32 [ 0, %while.body.0 ], [ %v80, %while.end.5 ]
  %v99 = phi ptr [ %v98, %while.body.0 ], [ %v100, %while.end.5 ]
  %v102 = phi ptr [ %v98, %while.body.0 ], [ %v103, %while.end.5 ]
  %v105 = phi ptr [ %v98, %while.body.0 ], [ %v106, %while.end.5 ]
  store i32 0, ptr %v17
  br label %while.cond.6
while.cond.6:
  %merge61 = phi i32 [ %merge62, %while.body.2 ], [ %merge63, %while.end.9 ]
  %v18 = load i32, ptr %v17
  %v20 = icmp slt i32 %v18, %v5
  br i1 %v20, label %logic.rhs.7, label %while.end.5
logic.rhs.7:
  %v21 = load i32, ptr %v17
  %v23 = icmp sle i32 %v21, %merge66
  br i1 %v23, label %while.body.4, label %while.end.5
while.body.4:
  store i32 %v26, ptr %v24
  %v31 = load i32, ptr %v17
  %v32 = getelementptr [32 x [96 x i32]], ptr %v99, i32 0, i32 %v31
  %v38 = getelementptr [32 x [96 x i32]], ptr %v102, i32 0, i32 %v31
  %v51 = getelementptr [32 x [32 x [96 x i32]]], ptr @spl.global.b, i32 0, i32 %v31
  %v59 = getelementptr [32 x [96 x i32]], ptr %v105, i32 0, i32 %v31
  %v53 = getelementptr [32 x [96 x i32]], ptr %v51, i32 0, i32 %merge66
  br i1 %v28, label %while.body.8, label %while.end.9
while.body.8:
  %merge10 = phi i32 [ %merge61, %while.body.4 ], [ %v72, %while.body.8 ]
  %v33 = load i32, ptr %v24
  %v34 = getelementptr [96 x i32], ptr %v32, i32 0, i32 %v33
  %v40 = getelementptr [96 x i32], ptr %v38, i32 0, i32 %v33
  %v41 = load i32, ptr %v40
  %v43 = add i32 %v41, %merge66
  %v45 = add i32 %v43, %v31
  %v47 = add i32 %v45, %v33
  %v49 = add i32 %v47, %merge50
  store i32 %v49, ptr %v34
  %v55 = getelementptr [96 x i32], ptr %v53, i32 0, i32 %v33
  %v61 = getelementptr [96 x i32], ptr %v59, i32 0, i32 %v33
  %v62 = load i32, ptr %v61
  %v63 = mul i32 %v62, 3
  store i32 %v63, ptr %v55
  %v71 = load i32, ptr %v55
  %v72 = add i32 %merge10, %v71
  %v74 = sub i32 %v33, 2
  store i32 %v74, ptr %v24
  %v76 = icmp sge i32 %v74, 0
  br i1 %v76, label %while.body.8, label %while.end.9
while.end.9:
  %merge63 = phi i32 [ %merge61, %while.body.4 ], [ %v72, %while.body.8 ]
  %v77 = load i32, ptr %v17
  %v78 = add i32 %v77, 1
  store i32 %v78, ptr %v17
  br label %while.cond.6
while.end.5:
  %v80 = add i32 %merge66, 1
  %v100 = getelementptr [32 x [96 x i32]], ptr %v99, i32 1
  %v103 = getelementptr [32 x [96 x i32]], ptr %v102, i32 1
  %v106 = getelementptr [32 x [96 x i32]], ptr %v105, i32 1
  %v108 = icmp ne ptr %v100, %v107
  br i1 %v108, label %while.body.2, label %while.end.3
while.end.3:
  %merge57 = phi i32 [ %merge59, %while.body.0 ], [ %merge61, %while.end.5 ]
  %v85 = add i32 %merge50, 1
  %v88 = icmp slt i32 %v85, %v1
  br i1 %v88, label %while.body.0, label %while.end.1
while.end.1:
  %merge16 = phi i32 [ 0, %entry ], [ %merge57, %while.end.3 ]
  %v90 = call i32 @write(i32 %merge16)
  %v92 = getelementptr [32 x [96 x i32]], ptr %v98, i32 0, i32 0
  %v95 = getelementptr [96 x i32], ptr %v92, i32 0, i32 %v26
  %v96 = load i32, ptr %v95
  %v97 = call i32 @write(i32 %v96)
  ret i32 0

}
