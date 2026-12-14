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
  %merge1 = phi i32 [ 0, %entry ], [ %v25, %while.body.0 ]
  %merge2 = phi i32 [ 0, %entry ], [ %v27, %while.body.0 ]
  %v10 = add i32 %merge0, 1
  %v13 = mul i32 %v10, %v10
  %v14 = mul i32 %v13, %v13
  %v15 = mul i32 %v14, %v14
  %v16 = mul i32 %v15, %v15
  %v17 = mul i32 %v16, %v16
  %v18 = add i32 %merge1, %v17
  %v24 = mul i32 %v16, %v10
  %v25 = add i32 %v18, %v24
  %v27 = add i32 %merge2, 1
  %v30 = icmp slt i32 %v27, %v1
  br i1 %v30, label %while.body.0, label %while.end.1
while.end.1:
  %merge4 = phi i32 [ 0, %entry ], [ %v25, %while.body.0 ]
  %v32 = call i32 @write(i32 %merge4)
  ret i32 0

}
