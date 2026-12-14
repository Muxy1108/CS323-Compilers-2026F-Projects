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
  %merge0 = phi i32 [ 0, %entry ], [ %v42, %while.body.0 ]
  %v15 = add i32 %merge0, %v3
  %v16 = mul i32 %v15, 3
  %v34 = load i32, ptr %v4
  %v36 = add i32 %v34, %v16
  %v38 = add i32 %v36, %v16
  %v40 = add i32 %v38, 7
  store i32 %v40, ptr %v4
  %v42 = add i32 %merge0, 1
  %v45 = icmp slt i32 %v42, %v1
  br i1 %v45, label %while.body.0, label %while.end.1
while.end.1:
  %v46 = load i32, ptr %v4
  %v47 = call i32 @write(i32 %v46)
  ret i32 0

}
