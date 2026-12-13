declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.data = global [2 x i32] zeroinitializer

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v6 = icmp slt i32 0, %v1
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  %v48 = phi i32 [ 0, %entry ], [ %v55, %block.inner.46 ]
  %v49 = phi i32 [ 0, %entry ], [ %v50, %block.inner.46 ]
  %v53 = add i32 %v48, 4
  %v54 = icmp slt i32 %v53, %v1
  %v55 = select i1 %v54, i32 %v53, i32 %v1
  %v56 = icmp slt i32 %v48, %v1
  br i1 %v56, label %block.inner.46, label %while.end.1
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %v49, %while.body.0 ]
  %v39 = call i32 @write(i32 %merge3)
  %v40 = getelementptr [2 x i32], ptr @spl.global.data, i32 0, i32 0
  %v41 = load i32, ptr %v40
  %v42 = call i32 @write(i32 %v41)
  %v43 = getelementptr [2 x i32], ptr @spl.global.data, i32 0, i32 1
  %v44 = load i32, ptr %v43
  %v45 = call i32 @write(i32 %v44)
  ret i32 0
block.inner.46:
  %v51 = phi i32 [ %v48, %while.body.0 ], [ %v72, %block.body.47 ]
  %v50 = phi i32 [ %v49, %while.body.0 ], [ %v71, %block.body.47 ]
  %v58 = icmp slt i32 %v51, %v55
  br i1 %v58, label %block.body.47, label %while.body.0
block.body.47:
  %v59 = lshr i32 %v51, 31
  %v60 = add i32 %v51, %v59
  %v61 = and i32 %v60, -2
  %v62 = sub i32 %v51, %v61
  %v63 = getelementptr [2 x i32], ptr @spl.global.data, i32 0, i32 %v62
  store i32 %v51, ptr %v63
  %v65 = add i32 %v51, 10
  store i32 %v65, ptr %v63
  %v70 = add i32 %v50, %v65
  %v71 = add i32 %v70, %v65
  %v72 = add i32 %v51, 1
  br label %block.inner.46
}
