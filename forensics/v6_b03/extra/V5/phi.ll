declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.a = global [4 x i32] zeroinitializer


define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v4 = getelementptr [4 x i32], ptr @spl.global.a, i32 0, i32 0
  store i32 7, ptr %v4
  %v7 = icmp slt i32 0, %v1
  br i1 %v7, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v20, %while.body.0 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v11, %while.body.0 ]
  %v10 = load i32, ptr %v4
  %v11 = add i32 %merge0, %v10
  %v13 = lshr i32 %merge1, 31
  %v14 = add i32 %merge1, %v13
  %v15 = and i32 %v14, -2
  %v16 = sub i32 %merge1, %v15
  %v17 = getelementptr [4 x i32], ptr @spl.global.a, i32 0, i32 %v16
  store i32 %merge1, ptr %v17
  %v20 = add i32 %merge1, 1
  %v23 = icmp slt i32 %v20, %v1
  br i1 %v23, label %while.body.0, label %while.end.1
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %v11, %while.body.0 ]
  %v25 = call i32 @write(i32 %merge3)
  ret i32 0

}
