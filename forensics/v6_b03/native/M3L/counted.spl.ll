declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)



define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v8 = icmp slt i32 0, %v1
  br i1 %v8, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v11, %while.body.0 ]
  %merge2 = phi i32 [ 0, %entry ], [ %v13, %while.body.0 ]
  %v11 = add i32 %merge0, %v3
  %v13 = add i32 %merge2, 1
  %v16 = icmp slt i32 %v13, %v1
  br i1 %v16, label %while.body.0, label %while.end.1
while.end.1:
  %merge4 = phi i32 [ 0, %entry ], [ %v11, %while.body.0 ]
  %v18 = call i32 @write(i32 %merge4)
  ret i32 0

}
