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
  %merge0 = phi i32 [ 0, %entry ], [ %v49, %partial.38 ]
  %v55 = add i32 %merge0, 1
  %v56 = icmp slt i32 %v55, %v1
  br i1 %v56, label %partial.38, label %partial.39
while.end.1:
  %v22 = getelementptr [1000000 x i32], ptr @spl.global.left, i32 0, i32 0
  %v23 = load i32, ptr %v22
  %v24 = call i32 @write(i32 %v23)
  %v25 = getelementptr [1000000 x i32], ptr @spl.global.right, i32 0, i32 0
  %v26 = load i32, ptr %v25
  %v27 = call i32 @write(i32 %v26)
  %v29 = sub i32 %v1, 1
  %v30 = getelementptr [1000000 x i32], ptr @spl.global.left, i32 0, i32 %v29
  %v31 = load i32, ptr %v30
  %v32 = call i32 @write(i32 %v31)
  %v35 = getelementptr [1000000 x i32], ptr @spl.global.right, i32 0, i32 %v29
  %v36 = load i32, ptr %v35
  %v37 = call i32 @write(i32 %v36)
  ret i32 0
partial.38:
  %v41 = getelementptr [1000000 x i32], ptr @spl.global.left, i32 0, i32 %merge0
  store i32 %v55, ptr %v41
  %v43 = getelementptr [1000000 x i32], ptr @spl.global.right, i32 0, i32 %merge0
  %v46 = add i32 %v55, %merge0
  store i32 %v46, ptr %v43
  %v48 = getelementptr [1000000 x i32], ptr @spl.global.left, i32 0, i32 %v55
  %v49 = add i32 %v55, 1
  store i32 %v49, ptr %v48
  %v50 = getelementptr [1000000 x i32], ptr @spl.global.right, i32 0, i32 %v55
  %v53 = add i32 %v49, %v55
  store i32 %v53, ptr %v50
  br label %while.body.0
partial.39:
  %v57 = icmp slt i32 %merge0, %v1
  br i1 %v57, label %partial.40, label %while.end.1
partial.40:
  %v58 = getelementptr [1000000 x i32], ptr @spl.global.left, i32 0, i32 %merge0
  store i32 %v55, ptr %v58
  %v60 = getelementptr [1000000 x i32], ptr @spl.global.right, i32 0, i32 %merge0
  %v63 = add i32 %v55, %merge0
  store i32 %v63, ptr %v60
  br label %while.end.1

}
