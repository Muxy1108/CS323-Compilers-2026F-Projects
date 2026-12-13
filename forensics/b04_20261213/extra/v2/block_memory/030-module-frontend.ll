declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.data = global [4 x i32] zeroinitializer

define i32 @spl.fn.mutate(ptr %arg0, ptr %arg1) {
entry:
  %v1 = getelementptr [4 x i32], ptr %arg0, i32 0, i32 0
  %v2 = load i32, ptr %v1
  %v3 = getelementptr [4 x i32], ptr %arg1, i32 0, i32 0
  %v5 = add i32 %v2, 7
  store i32 %v5, ptr %v3
  ret i32 %v5
}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v4 = getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 0
  store i32 5, ptr %v4
  %v7 = icmp slt i32 0, %v1
  %v62 = getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 1
  br i1 %v7, label %while.body.0, label %while.end.1
while.body.0:
  %v49 = phi i32 [ 0, %entry ], [ %v56, %block.inner.47 ]
  %v50 = phi i32 [ 0, %entry ], [ %v51, %block.inner.47 ]
  %v54 = add i32 %v49, 4
  %v55 = icmp slt i32 %v54, %v1
  %v56 = select i1 %v55, i32 %v54, i32 %v1
  %v57 = icmp slt i32 %v49, %v1
  br i1 %v57, label %block.inner.47, label %while.end.1
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %v50, %while.body.0 ]
  %v35 = load i32, ptr %v4
  %v37 = call i32 @spl.fn.mutate(ptr @spl.global.data, ptr @spl.global.data)
  %v39 = call i32 @write(i32 %merge3)
  %v41 = call i32 @write(i32 %v35)
  %v43 = call i32 @write(i32 %v37)
  %v45 = load i32, ptr %v4
  %v46 = call i32 @write(i32 %v45)
  ret i32 0
block.inner.47:
  %v52 = phi i32 [ %v49, %while.body.0 ], [ %v74, %block.body.48 ]
  %v51 = phi i32 [ %v50, %while.body.0 ], [ %v73, %block.body.48 ]
  %v59 = icmp slt i32 %v52, %v56
  br i1 %v59, label %block.body.48, label %while.body.0
block.body.48:
  %v63 = add i32 %v52, 2
  store i32 %v63, ptr %v62
  %v66 = add i32 %v51, 5
  %v67 = add i32 %v66, 5
  %v70 = add i32 %v67, %v63
  %v73 = add i32 %v70, %v63
  %v74 = add i32 %v52, 1
  br label %block.inner.47
}
