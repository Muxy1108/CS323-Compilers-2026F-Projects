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
  %v44 = getelementptr [4 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 0
  %v47 = getelementptr [4 x i32], ptr %v7, i32 0, i32 0
  %v54 = getelementptr [4 x i32], ptr %v13, i32 0, i32 1
  %v57 = getelementptr [4 x i32], ptr %v44, i32 %v1
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v15, %while.body.0 ]
  %v45 = phi ptr [ %v44, %entry ], [ %v46, %while.body.0 ]
  %v48 = phi ptr [ %v47, %entry ], [ %v49, %while.body.0 ]
  %v55 = phi ptr [ %v54, %entry ], [ %v56, %while.body.0 ]
  %v11 = add i32 %merge0, 10
  store i32 %v11, ptr %v48
  %v15 = add i32 %merge0, 1
  %v18 = add i32 %merge0, 20
  store i32 %v18, ptr %v55
  %v46 = getelementptr [4 x i32], ptr %v45, i32 1
  %v49 = getelementptr i32, ptr %v48, i32 1
  %v56 = getelementptr i32, ptr %v55, i32 1
  %v58 = icmp ne ptr %v46, %v57
  br i1 %v58, label %while.body.0, label %while.end.1
while.end.1:
  %v25 = getelementptr [4 x i32], ptr %v44, i32 0, i32 0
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

}
