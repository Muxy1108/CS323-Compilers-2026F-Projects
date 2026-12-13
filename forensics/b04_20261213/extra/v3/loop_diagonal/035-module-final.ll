declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.matrix = global [4 x [4 x i32]] zeroinitializer


define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v5 = icmp slt i32 0, %v1
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v59, %partial.44 ]
  %v63 = add i32 %merge0, 1
  %v64 = icmp slt i32 %v63, %v1
  br i1 %v64, label %partial.44, label %partial.45
while.end.1:
  %v24 = getelementptr [4 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 0
  %v25 = getelementptr [4 x i32], ptr %v24, i32 0, i32 0
  %v26 = load i32, ptr %v25
  %v27 = call i32 @write(i32 %v26)
  %v28 = getelementptr [4 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 1
  %v29 = getelementptr [4 x i32], ptr %v28, i32 0, i32 1
  %v30 = load i32, ptr %v29
  %v31 = call i32 @write(i32 %v30)
  %v32 = getelementptr [4 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 2
  %v33 = getelementptr [4 x i32], ptr %v32, i32 0, i32 2
  %v34 = load i32, ptr %v33
  %v35 = call i32 @write(i32 %v34)
  %v37 = getelementptr [4 x i32], ptr %v32, i32 0, i32 3
  %v38 = load i32, ptr %v37
  %v39 = call i32 @write(i32 %v38)
  %v41 = getelementptr [4 x i32], ptr %v28, i32 0, i32 2
  %v42 = load i32, ptr %v41
  %v43 = call i32 @write(i32 %v42)
  ret i32 0
partial.44:
  %v47 = getelementptr [4 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 %merge0
  %v48 = getelementptr [4 x i32], ptr %v47, i32 0, i32 %merge0
  %v49 = add i32 %merge0, 10
  store i32 %v49, ptr %v48
  %v52 = getelementptr [4 x i32], ptr %v47, i32 0, i32 %v63
  %v53 = add i32 %merge0, 20
  store i32 %v53, ptr %v52
  %v55 = getelementptr [4 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 %v63
  %v56 = getelementptr [4 x i32], ptr %v55, i32 0, i32 %v63
  %v57 = add i32 %v63, 10
  store i32 %v57, ptr %v56
  %v59 = add i32 %v63, 1
  %v60 = getelementptr [4 x i32], ptr %v55, i32 0, i32 %v59
  %v61 = add i32 %v63, 20
  store i32 %v61, ptr %v60
  br label %while.body.0
partial.45:
  %v65 = icmp slt i32 %merge0, %v1
  br i1 %v65, label %partial.46, label %while.end.1
partial.46:
  %v66 = getelementptr [4 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 %merge0
  %v67 = getelementptr [4 x i32], ptr %v66, i32 0, i32 %merge0
  %v68 = add i32 %merge0, 10
  store i32 %v68, ptr %v67
  %v71 = getelementptr [4 x i32], ptr %v66, i32 0, i32 %v63
  %v72 = add i32 %merge0, 20
  store i32 %v72, ptr %v71
  br label %while.end.1

}
