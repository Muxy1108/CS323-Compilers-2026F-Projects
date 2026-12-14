declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.grid = global [6 x [6 x i32]] zeroinitializer


define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v5 = icmp slt i32 0, %v1
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v35, %partial.23 ]
  %v36 = add i32 %merge1, 1
  %v37 = icmp slt i32 %v36, %v1
  br i1 %v37, label %partial.23, label %partial.24
while.end.1:
  %v19 = getelementptr [6 x [6 x i32]], ptr @spl.global.grid, i32 0, i32 2
  %v20 = getelementptr [6 x i32], ptr %v19, i32 0, i32 1
  %v21 = load i32, ptr %v20
  %v22 = call i32 @write(i32 %v21)
  ret i32 0
partial.23:
  %v26 = sub i32 %v1, %merge1
  %v27 = getelementptr [6 x [6 x i32]], ptr @spl.global.grid, i32 0, i32 %v26
  %v28 = getelementptr [6 x i32], ptr %v27, i32 0, i32 %merge1
  %v29 = add i32 %merge1, 5
  store i32 %v29, ptr %v28
  %v31 = sub i32 %v1, %v36
  %v32 = getelementptr [6 x [6 x i32]], ptr @spl.global.grid, i32 0, i32 %v31
  %v33 = getelementptr [6 x i32], ptr %v32, i32 0, i32 %v36
  %v34 = add i32 %v36, 5
  store i32 %v34, ptr %v33
  %v35 = add i32 %v36, 1
  br label %while.body.0
partial.24:
  %v38 = icmp slt i32 %merge1, %v1
  br i1 %v38, label %partial.25, label %while.end.1
partial.25:
  %v39 = sub i32 %v1, %merge1
  %v40 = getelementptr [6 x [6 x i32]], ptr @spl.global.grid, i32 0, i32 %v39
  %v41 = getelementptr [6 x i32], ptr %v40, i32 0, i32 %merge1
  %v42 = add i32 %merge1, 5
  store i32 %v42, ptr %v41
  br label %while.end.1

}
