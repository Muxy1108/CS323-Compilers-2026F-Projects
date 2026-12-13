declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)





define i32 @spl.fn.extra(i32 %arg0) {
entry:
  %v2 = mul i32 %arg0, 3
  %v3 = add i32 %v2, 1
  ret i32 %v3

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v6 = icmp slt i32 0, %v1
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v26, %partial.18 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v25, %partial.18 ]
  %v27 = add i32 %merge1, 1
  %v28 = icmp slt i32 %v27, %v1
  br i1 %v28, label %partial.18, label %partial.19
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %merge0, %partial.19 ], [ %v31, %partial.20 ]
  %v17 = call i32 @write(i32 %merge3)
  ret i32 0
partial.18:
  %v32 = mul i32 %merge1, 3
  %v33 = add i32 %v32, 1
  %v22 = add i32 %merge0, %v33
  %v34 = mul i32 %v27, 3
  %v35 = add i32 %v34, 1
  %v25 = add i32 %v22, %v35
  %v26 = add i32 %v27, 1
  br label %while.body.0
partial.19:
  %v29 = icmp slt i32 %merge1, %v1
  br i1 %v29, label %partial.20, label %while.end.1
partial.20:
  %v36 = mul i32 %merge1, 3
  %v37 = add i32 %v36, 1
  %v31 = add i32 %merge0, %v37
  br label %while.end.1

}
