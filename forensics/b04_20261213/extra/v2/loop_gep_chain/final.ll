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
  %v77 = phi i32 [ 0, %entry ], [ %v84, %block.inner.75 ]
  %v78 = phi i32 [ 0, %entry ], [ %v79, %block.inner.75 ]
  %v82 = add i32 %v77, 4
  %v83 = icmp slt i32 %v82, %v1
  %v84 = select i1 %v83, i32 %v82, i32 %v1
  %v85 = icmp slt i32 %v77, %v1
  br i1 %v85, label %block.inner.75, label %while.end.1
while.end.1:
  %merge6 = phi i32 [ 0, %entry ], [ %v78, %while.body.0 ]
  %v42 = call i32 @write(i32 %merge6)
  ret i32 0
block.inner.75:
  %v80 = phi i32 [ %v77, %while.body.0 ], [ %v94, %block.body.76 ]
  %v79 = phi i32 [ %v78, %while.body.0 ], [ %v93, %block.body.76 ]
  %v87 = icmp slt i32 %v80, %v84
  br i1 %v87, label %block.body.76, label %while.body.0
block.body.76:
  %v88 = add i32 %v80, 0
  store i32 %v88, ptr %v45
  %v89 = add i32 %v80, 2
  store i32 %v89, ptr %v50
  %v90 = add i32 %v80, 4
  store i32 %v90, ptr %v55
  %v91 = add i32 %v79, %v90
  %v92 = add i32 %v91, %v89
  %v93 = add i32 %v92, %v88
  %v94 = add i32 %v80, 1
  br label %block.inner.75

}
