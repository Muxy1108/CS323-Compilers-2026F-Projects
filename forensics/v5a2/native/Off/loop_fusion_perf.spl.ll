declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)



define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v6 = icmp slt i32 0, %v1
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v12, %while.body.0 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v10, %while.body.0 ]
  %v9 = mul i32 %merge1, 3
  %v10 = add i32 %merge0, %v9
  %v12 = add i32 %merge1, 1
  %v15 = icmp slt i32 %v12, %v1
  br i1 %v15, label %while.body.0, label %while.end.1
while.end.1:
  %merge9 = phi i32 [ 0, %entry ], [ %v10, %while.body.0 ]
  br i1 %v6, label %while.body.2, label %while.end.3
while.body.2:
  %merge5 = phi i32 [ 0, %while.end.1 ], [ %v25, %while.body.2 ]
  %merge4 = phi i32 [ 0, %while.end.1 ], [ %v23, %while.body.2 ]
  %v22 = mul i32 %merge5, 5
  %v23 = add i32 %merge4, %v22
  %v25 = add i32 %merge5, 1
  %v28 = icmp slt i32 %v25, %v1
  br i1 %v28, label %while.body.2, label %while.end.3
while.end.3:
  %merge8 = phi i32 [ 0, %while.end.1 ], [ %v23, %while.body.2 ]
  %v31 = add i32 %merge9, %merge8
  %v32 = call i32 @write(i32 %v31)
  ret i32 0

}
