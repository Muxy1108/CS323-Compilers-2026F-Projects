declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.data = global [8 x i32] zeroinitializer


define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v8 = icmp ne i32 0, %v1
  br i1 %v8, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v15, %while.body.0 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v13, %while.body.0 ]
  %v11 = getelementptr [8 x i32], ptr @spl.global.data, i32 0, i32 %merge1
  %v12 = load i32, ptr %v11
  %v13 = add i32 %merge0, %v12
  %v15 = add i32 %merge1, 1
  %v18 = icmp slt i32 %v15, %v3
  %v19 = zext i1 %v18 to i32
  %v20 = call i32 @write(i32 %v19)
  %v23 = icmp ne i32 %v15, %v1
  br i1 %v23, label %while.body.0, label %while.end.1
while.end.1:
  %merge4 = phi i32 [ 0, %entry ], [ %v13, %while.body.0 ]
  %v25 = call i32 @write(i32 %merge4)
  ret i32 0

}
