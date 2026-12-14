declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)





define i32 @spl.fn.reduce(i32 %arg0, i32 %arg1, i32 %arg2, i32 %arg3) {
entry:
  %v10 = icmp slt i32 %arg0, %arg1
  br i1 %v10, label %while.body.0, label %while.end.1
while.body.0:
  %merge2 = phi i32 [ %arg0, %entry ], [ %v15, %while.body.0 ]
  %merge0 = phi i32 [ %arg2, %entry ], [ %v13, %while.body.0 ]
  %v13 = sub i32 %merge0, %arg3
  %v15 = add i32 %merge2, 1
  %v18 = icmp slt i32 %v15, %arg1
  br i1 %v18, label %while.body.0, label %while.end.1
while.end.1:
  %merge5 = phi i32 [ %arg0, %entry ], [ %v15, %while.body.0 ]
  %merge4 = phi i32 [ %arg2, %entry ], [ %v13, %while.body.0 ]
  %v21 = add i32 %merge4, %merge5
  ret i32 %v21

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v5 = call i32 @read()
  %v7 = call i32 @read()
  %v12 = call i32 @spl.fn.reduce(i32 %v1, i32 %v3, i32 %v5, i32 %v7)
  %v13 = call i32 @write(i32 %v12)
  ret i32 0

}
