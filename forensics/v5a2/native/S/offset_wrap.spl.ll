declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.a = global [128 x i32] zeroinitializer


define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v10 = icmp slt i32 0, %v1
  br i1 %v10, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ %v3, %entry ], [ %v25, %while.body.0 ]
  %merge2 = phi i32 [ 0, %entry ], [ %v27, %while.body.0 ]
  %merge3 = phi i32 [ 0, %entry ], [ %v23, %while.body.0 ]
  %v14 = sub i32 %merge0, %v3
  %v16 = getelementptr [128 x i32], ptr @spl.global.a, i32 0, i32 %v14
  %v18 = mul i32 %merge2, 3
  store i32 %v18, ptr %v16
  %v22 = load i32, ptr %v16
  %v23 = add i32 %merge3, %v22
  %v25 = add i32 %merge0, 1
  %v27 = add i32 %merge2, 1
  %v30 = icmp slt i32 %v27, %v1
  br i1 %v30, label %while.body.0, label %while.end.1
while.end.1:
  %merge6 = phi i32 [ %v3, %entry ], [ %v25, %while.body.0 ]
  %merge5 = phi i32 [ 0, %entry ], [ %v23, %while.body.0 ]
  %v32 = call i32 @write(i32 %merge5)
  %v34 = call i32 @write(i32 %merge6)
  ret i32 0

}
