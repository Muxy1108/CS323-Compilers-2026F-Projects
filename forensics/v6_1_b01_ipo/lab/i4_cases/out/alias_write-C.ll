declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.g = global i32 zeroinitializer




define i32 @spl.fn.bump(i32 %arg0) {
entry:
  %v4 = icmp slt i32 0, %arg0
  br i1 %v4, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v8, %while.body.0 ]
  %v5 = load i32, ptr @spl.global.g
  %v6 = add i32 %v5, 1
  store i32 %v6, ptr @spl.global.g
  %v8 = add i32 %merge0, 1
  %v11 = icmp slt i32 %v8, %arg0
  br i1 %v11, label %while.body.0, label %while.end.1
while.end.1:
  %v12 = load i32, ptr @spl.global.g
  ret i32 %v12

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  store i32 5, ptr @spl.global.g
  %v4 = call i32 @spl.fn.bump(i32 %v1)
  %v6 = load i32, ptr @spl.global.g
  %v8 = call i32 @write(i32 %v4)
  %v10 = call i32 @write(i32 %v6)
  ret i32 0

}
