declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.matrix = global [8 x [8 x i32]] zeroinitializer


define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v6 = icmp slt i32 0, %v1
  %v43 = getelementptr [8 x [8 x i32]], ptr @spl.global.matrix, i32 0, i32 0
  %v48 = getelementptr [8 x [8 x i32]], ptr @spl.global.matrix, i32 0, i32 2
  %v53 = getelementptr [8 x [8 x i32]], ptr @spl.global.matrix, i32 0, i32 4
  %v45 = getelementptr [8 x i32], ptr %v43, i32 0, i32 1
  %v50 = getelementptr [8 x i32], ptr %v48, i32 0, i32 3
  %v55 = getelementptr [8 x i32], ptr %v53, i32 0, i32 5
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  %merge11 = phi i32 [ 0, %entry ], [ %v91, %partial.75 ]
  %merge16 = phi i32 [ 0, %entry ], [ %v90, %partial.75 ]
  %v92 = add i32 %merge11, 1
  %v93 = icmp slt i32 %v92, %v1
  br i1 %v93, label %partial.75, label %partial.76
while.end.1:
  %merge6 = phi i32 [ 0, %entry ], [ %merge16, %partial.76 ], [ %v100, %partial.77 ]
  %v42 = call i32 @write(i32 %merge6)
  ret i32 0
partial.75:
  %v78 = add i32 %merge11, 0
  %v79 = add i32 %merge11, 2
  %v80 = add i32 %merge11, 4
  %v81 = add i32 %merge16, %v80
  %v82 = add i32 %v81, %v79
  %v83 = add i32 %v82, %v78
  %v85 = add i32 %v92, 0
  store i32 %v85, ptr %v45
  %v86 = add i32 %v92, 2
  store i32 %v86, ptr %v50
  %v87 = add i32 %v92, 4
  store i32 %v87, ptr %v55
  %v88 = add i32 %v83, %v87
  %v89 = add i32 %v88, %v86
  %v90 = add i32 %v89, %v85
  %v91 = add i32 %v92, 1
  br label %while.body.0
partial.76:
  %v94 = icmp slt i32 %merge11, %v1
  br i1 %v94, label %partial.77, label %while.end.1
partial.77:
  %v95 = add i32 %merge11, 0
  store i32 %v95, ptr %v45
  %v96 = add i32 %merge11, 2
  store i32 %v96, ptr %v50
  %v97 = add i32 %merge11, 4
  store i32 %v97, ptr %v55
  %v98 = add i32 %merge16, %v97
  %v99 = add i32 %v98, %v96
  %v100 = add i32 %v99, %v95
  br label %while.end.1

}
