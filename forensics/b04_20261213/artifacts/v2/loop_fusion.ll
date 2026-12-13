declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.left = global [1000000 x i32] zeroinitializer
@spl.global.right = global [1000000 x i32] zeroinitializer


define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v5 = icmp slt i32 0, %v1
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v50, %partial.43 ]
  %v52 = add i32 %merge0, 1
  %v53 = icmp slt i32 %v52, %v1
  br i1 %v53, label %partial.43, label %partial.44
while.end.1:
  br i1 %v5, label %while.body.2, label %while.end.3
while.body.2:
  %merge3 = phi i32 [ 0, %while.end.1 ], [ %v66, %partial.58 ]
  %v67 = add i32 %merge3, 1
  %v68 = icmp slt i32 %v67, %v1
  br i1 %v68, label %partial.58, label %partial.59
while.end.3:
  %v27 = getelementptr [1000000 x i32], ptr @spl.global.left, i32 0, i32 0
  %v28 = load i32, ptr %v27
  %v29 = call i32 @write(i32 %v28)
  %v30 = getelementptr [1000000 x i32], ptr @spl.global.right, i32 0, i32 0
  %v31 = load i32, ptr %v30
  %v32 = call i32 @write(i32 %v31)
  %v34 = sub i32 %v1, 1
  %v35 = getelementptr [1000000 x i32], ptr @spl.global.left, i32 0, i32 %v34
  %v36 = load i32, ptr %v35
  %v37 = call i32 @write(i32 %v36)
  %v40 = getelementptr [1000000 x i32], ptr @spl.global.right, i32 0, i32 %v34
  %v41 = load i32, ptr %v40
  %v42 = call i32 @write(i32 %v41)
  ret i32 0
partial.43:
  %v46 = getelementptr [1000000 x i32], ptr @spl.global.left, i32 0, i32 %merge0
  store i32 %v52, ptr %v46
  %v49 = getelementptr [1000000 x i32], ptr @spl.global.left, i32 0, i32 %v52
  %v50 = add i32 %v52, 1
  store i32 %v50, ptr %v49
  br label %while.body.0
partial.44:
  %v54 = icmp slt i32 %merge0, %v1
  br i1 %v54, label %partial.45, label %while.end.1
partial.45:
  %v55 = getelementptr [1000000 x i32], ptr @spl.global.left, i32 0, i32 %merge0
  store i32 %v52, ptr %v55
  br label %while.end.1
partial.58:
  %v61 = getelementptr [1000000 x i32], ptr @spl.global.right, i32 0, i32 %merge3
  %v62 = add i32 %merge3, 2
  store i32 %v62, ptr %v61
  %v64 = getelementptr [1000000 x i32], ptr @spl.global.right, i32 0, i32 %v67
  %v65 = add i32 %v67, 2
  store i32 %v65, ptr %v64
  %v66 = add i32 %v67, 1
  br label %while.body.2
partial.59:
  %v69 = icmp slt i32 %merge3, %v1
  br i1 %v69, label %partial.60, label %while.end.3
partial.60:
  %v70 = getelementptr [1000000 x i32], ptr @spl.global.right, i32 0, i32 %merge3
  %v71 = add i32 %merge3, 2
  store i32 %v71, ptr %v70
  br label %while.end.3

}
