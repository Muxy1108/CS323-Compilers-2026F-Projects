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
  %merge0 = phi i32 [ 0, %entry ], [ %v34, %while.body.0 ]
  %merge1 = phi i32 [ 0, %entry ], [ %v32, %while.body.0 ]
  %v9 = lshr i32 %merge0, 31
  %v10 = add i32 %merge0, %v9
  %v11 = and i32 %v10, -2
  %v12 = sub i32 %merge0, %v11
  %v14 = getelementptr [2 x i32], ptr @spl.global.data, i32 0, i32 %v12
  store i32 %merge0, ptr %v14
  %v19 = add i32 %merge0, 10
  store i32 %v19, ptr %v14
  %v23 = load i32, ptr %v14
  %v27 = load i32, ptr %v14
  %v30 = add i32 %merge1, %v23
  %v32 = add i32 %v30, %v27
  %v34 = add i32 %merge0, 1
  %v37 = icmp slt i32 %v34, %v1
  br i1 %v37, label %while.body.0, label %while.end.1
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %v32, %while.body.0 ]
  %v39 = call i32 @write(i32 %merge3)
  %v40 = getelementptr [2 x i32], ptr @spl.global.data, i32 0, i32 0
  %v41 = load i32, ptr %v40
  %v42 = call i32 @write(i32 %v41)
  %v43 = getelementptr [2 x i32], ptr @spl.global.data, i32 0, i32 1
  %v44 = load i32, ptr %v43
  %v45 = call i32 @write(i32 %v44)
  ret i32 0

}
