declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.data = global [4 x i32] zeroinitializer


define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v5 = getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 0
  store i32 9, ptr %v5
  %v6 = getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 1
  store i32 20, ptr %v6
  %v7 = getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 2
  store i32 33, ptr %v7
  %v10 = icmp slt i32 0, %v1
  br i1 %v10, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 2147483647, %entry ], [ %v18, %while.body.0 ]
  %merge2 = phi i32 [ 0, %entry ], [ %v20, %while.body.0 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v16, %while.body.0 ]
  %v13 = sub i32 %merge1, 2147483647
  %v14 = getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 %v13
  %v15 = load i32, ptr %v14
  %v16 = add i32 %merge0, %v15
  %v18 = add i32 %merge1, 1
  %v20 = add i32 %merge2, 1
  %v23 = icmp slt i32 %v20, %v1
  br i1 %v23, label %while.body.0, label %while.end.1
while.end.1:
  %merge5 = phi i32 [ 2147483647, %entry ], [ %v18, %while.body.0 ]
  %merge4 = phi i32 [ 0, %entry ], [ %v16, %while.body.0 ]
  %v25 = call i32 @write(i32 %merge4)
  %v27 = call i32 @write(i32 %merge5)
  ret i32 0

}
