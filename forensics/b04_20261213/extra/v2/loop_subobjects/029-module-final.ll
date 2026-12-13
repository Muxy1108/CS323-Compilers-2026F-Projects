declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

%struct.Pair = type { i32, i32 }
@spl.global.pair = global %struct.Pair zeroinitializer
@spl.global.data = global [4 x i32] zeroinitializer


define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v4 = getelementptr %struct.Pair, ptr @spl.global.pair, i32 0, i32 0
  store i32 3, ptr %v4
  %v5 = getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 0
  store i32 5, ptr %v5
  %v8 = icmp slt i32 0, %v1
  %v50 = getelementptr %struct.Pair, ptr @spl.global.pair, i32 0, i32 1
  %v54 = getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 1
  br i1 %v8, label %while.body.0, label %while.end.1
while.body.0:
  %v39 = phi i32 [ 0, %entry ], [ %v46, %block.inner.37 ]
  %v40 = phi i32 [ 0, %entry ], [ %v41, %block.inner.37 ]
  %v44 = add i32 %v39, 4
  %v45 = icmp slt i32 %v44, %v1
  %v46 = select i1 %v45, i32 %v44, i32 %v1
  %v47 = icmp slt i32 %v39, %v1
  br i1 %v47, label %block.inner.37, label %while.end.1
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %v40, %while.body.0 ]
  %v36 = call i32 @write(i32 %merge3)
  ret i32 0
block.inner.37:
  %v42 = phi i32 [ %v39, %while.body.0 ], [ %v70, %block.body.38 ]
  %v41 = phi i32 [ %v40, %while.body.0 ], [ %v69, %block.body.38 ]
  %v49 = icmp slt i32 %v42, %v46
  br i1 %v49, label %block.body.38, label %while.body.0
block.body.38:
  %v52 = load i32, ptr %v50
  %v53 = add i32 %v52, 1
  store i32 %v53, ptr %v50
  %v56 = load i32, ptr %v54
  %v57 = add i32 %v56, 1
  store i32 %v57, ptr %v54
  %v60 = add i32 %v41, 3
  %v63 = add i32 %v60, 5
  %v66 = add i32 %v63, %v53
  %v69 = add i32 %v66, %v57
  %v70 = add i32 %v42, 1
  br label %block.inner.37

}
