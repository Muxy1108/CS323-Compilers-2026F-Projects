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
  %v23 = getelementptr [6 x i32], ptr %v9, i32 0, i32 0
  %v26 = getelementptr i32, ptr %v23, i32 %v1
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v15, %while.body.0 ]
  %v24 = phi ptr [ %v23, %entry ], [ %v25, %while.body.0 ]
  %v8 = sub i32 %v1, %merge1
  %v9 = getelementptr [6 x [6 x i32]], ptr @spl.global.grid, i32 0, i32 %v8
  %v13 = add i32 %merge1, 5
  store i32 %v13, ptr %v24
  %v15 = add i32 %merge1, 1
  %v25 = getelementptr i32, ptr %v24, i32 1
  %v27 = icmp ne ptr %v25, %v26
  br i1 %v27, label %while.body.0, label %while.end.1
while.end.1:
  %v19 = getelementptr [6 x [6 x i32]], ptr @spl.global.grid, i32 0, i32 2
  %v20 = getelementptr [6 x i32], ptr %v19, i32 0, i32 1
  %v21 = load i32, ptr %v20
  %v22 = call i32 @write(i32 %v21)
  ret i32 0

}
