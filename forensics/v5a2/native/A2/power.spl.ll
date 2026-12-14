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
  %merge0 = phi i32 [ %v3, %entry ], [ %v10, %while.body.0 ]
  %merge1 = phi i32 [ 0, %entry ], [ %v17, %while.body.0 ]
  %merge2 = phi i32 [ 0, %entry ], [ %v19, %while.body.0 ]
  %v10 = add i32 %merge0, 1
  %v13 = call i32 @__spl_pow(i32 %v10, i32 32)
  %v14 = add i32 %merge1, %v13
  %v16 = call i32 @__spl_pow(i32 %v10, i32 17)
  %v17 = add i32 %v14, %v16
  %v19 = add i32 %merge2, 1
  %v22 = icmp slt i32 %v19, %v1
  br i1 %v22, label %while.body.0, label %while.end.1
while.end.1:
  %merge4 = phi i32 [ 0, %entry ], [ %v17, %while.body.0 ]
  %v24 = call i32 @write(i32 %merge4)
  ret i32 0

}
