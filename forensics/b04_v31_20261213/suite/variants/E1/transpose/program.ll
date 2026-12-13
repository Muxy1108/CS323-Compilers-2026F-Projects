declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.a = global [1024 x [1024 x i32]] zeroinitializer
@spl.global.b = global [1024 x [1024 x i32]] zeroinitializer


define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v5 = icmp slt i32 0, %v1
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  %merge14 = phi i32 [ 0, %entry ], [ %v23, %while.end.3 ]
  %v62 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.a, i32 0, i32 %merge14
  br i1 %v5, label %while.body.2, label %while.end.3
while.body.2:
  %merge2 = phi i32 [ 0, %while.body.0 ], [ %v69, %partial.59 ]
  %v70 = add i32 %merge2, 1
  %v71 = icmp slt i32 %v70, %v1
  br i1 %v71, label %partial.59, label %partial.60
while.end.3:
  %v23 = add i32 %merge14, 1
  %v26 = icmp slt i32 %v23, %v1
  br i1 %v26, label %while.body.0, label %while.end.1
while.end.1:
  br i1 %v5, label %while.body.4, label %while.end.5
while.body.4:
  %merge15 = phi i32 [ 0, %while.end.1 ], [ %v49, %while.end.7 ]
  %v82 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.a, i32 0, i32 %merge15
  br i1 %v5, label %while.body.6, label %while.end.7
while.body.6:
  %merge8 = phi i32 [ 0, %while.body.4 ], [ %v91, %partial.77 ]
  %v92 = add i32 %merge8, 1
  %v93 = icmp slt i32 %v92, %v1
  br i1 %v93, label %partial.77, label %partial.78
while.end.7:
  %v49 = add i32 %merge15, 1
  %v52 = icmp slt i32 %v49, %v1
  br i1 %v52, label %while.body.4, label %while.end.5
while.end.5:
  %v54 = sub i32 %v1, 1
  %v55 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.b, i32 0, i32 %v54
  %v56 = getelementptr [1024 x i32], ptr %v55, i32 0, i32 0
  %v57 = load i32, ptr %v56
  %v58 = call i32 @write(i32 %v57)
  ret i32 0
partial.59:
  %v63 = getelementptr [1024 x i32], ptr %v62, i32 0, i32 %merge2
  %v64 = add i32 %merge14, %merge2
  store i32 %v64, ptr %v63
  %v67 = getelementptr [1024 x i32], ptr %v62, i32 0, i32 %v70
  %v68 = add i32 %merge14, %v70
  store i32 %v68, ptr %v67
  %v69 = add i32 %v70, 1
  br label %while.body.2
partial.60:
  %v72 = icmp slt i32 %merge2, %v1
  br i1 %v72, label %partial.61, label %while.end.3
partial.61:
  %v74 = getelementptr [1024 x i32], ptr %v62, i32 0, i32 %merge2
  %v75 = add i32 %merge14, %merge2
  store i32 %v75, ptr %v74
  br label %while.end.3
partial.77:
  %v80 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.b, i32 0, i32 %merge8
  %v81 = getelementptr [1024 x i32], ptr %v80, i32 0, i32 %merge15
  %v83 = getelementptr [1024 x i32], ptr %v82, i32 0, i32 %merge8
  %v84 = load i32, ptr %v83
  store i32 %v84, ptr %v81
  %v86 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.b, i32 0, i32 %v92
  %v87 = getelementptr [1024 x i32], ptr %v86, i32 0, i32 %merge15
  %v89 = getelementptr [1024 x i32], ptr %v82, i32 0, i32 %v92
  %v90 = load i32, ptr %v89
  store i32 %v90, ptr %v87
  %v91 = add i32 %v92, 1
  br label %while.body.6
partial.78:
  %v94 = icmp slt i32 %merge8, %v1
  br i1 %v94, label %partial.79, label %while.end.7
partial.79:
  %v95 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.b, i32 0, i32 %merge8
  %v96 = getelementptr [1024 x i32], ptr %v95, i32 0, i32 %merge15
  %v98 = getelementptr [1024 x i32], ptr %v82, i32 0, i32 %merge8
  %v99 = load i32, ptr %v98
  store i32 %v99, ptr %v96
  br label %while.end.7

}
