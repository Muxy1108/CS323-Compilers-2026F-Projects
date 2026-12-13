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
  %v22 = sub i32 %arg1, %arg0
  %v23 = mul i32 %v22, %arg3
  %v13 = sub i32 %arg2, %v23
  %v15 = add i32 %arg1, 0
  br label %while.end.1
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
  %v14 = icmp slt i32 %v1, %v3
  br i1 %v14, label %inline.22, label %inline.23
inline.22:
  %v15 = sub i32 %v3, %v1
  %v16 = mul i32 %v15, %v7
  %v17 = sub i32 %v5, %v16
  %v18 = add i32 %v3, 0
  br label %inline.23
inline.23:
  %v19 = phi i32 [ %v1, %entry ], [ %v18, %inline.22 ]
  %v20 = phi i32 [ %v5, %entry ], [ %v17, %inline.22 ]
  %v21 = add i32 %v20, %v19
  %v13 = call i32 @write(i32 %v21)
  ret i32 0

}
