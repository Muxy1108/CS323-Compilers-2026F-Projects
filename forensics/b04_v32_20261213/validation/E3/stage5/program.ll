declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)



define i32 @main0() {
entry:
  %v4 = alloca i32
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  store i32 0, ptr %v4
  %v11 = icmp slt i32 0, %v1
  br i1 %v11, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v76, %partial.48 ]
  %v77 = add i32 %merge0, 1
  %v78 = icmp slt i32 %v77, %v1
  br i1 %v78, label %partial.48, label %partial.49
while.end.1:
  %v46 = load i32, ptr %v4
  %v47 = call i32 @write(i32 %v46)
  ret i32 0
partial.48:
  %v51 = add i32 %merge0, %v3
  %v52 = mul i32 %v51, 3
  %v59 = load i32, ptr %v4
  %v60 = add i32 %v59, %v52
  %v61 = add i32 %v60, %v52
  %v62 = add i32 %v61, 7
  %v64 = add i32 %v77, %v3
  %v65 = mul i32 %v64, 3
  %v73 = add i32 %v62, %v65
  %v74 = add i32 %v73, %v65
  %v75 = add i32 %v74, 7
  store i32 %v75, ptr %v4
  %v76 = add i32 %v77, 1
  br label %while.body.0
partial.49:
  %v79 = icmp slt i32 %merge0, %v1
  br i1 %v79, label %partial.50, label %while.end.1
partial.50:
  %v80 = add i32 %merge0, %v3
  %v81 = mul i32 %v80, 3
  %v88 = load i32, ptr %v4
  %v89 = add i32 %v88, %v81
  %v90 = add i32 %v89, %v81
  %v91 = add i32 %v90, 7
  store i32 %v91, ptr %v4
  br label %while.end.1

}
