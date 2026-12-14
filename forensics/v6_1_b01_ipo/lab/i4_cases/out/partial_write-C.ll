declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.a = global i32 zeroinitializer
@spl.global.b = global i32 zeroinitializer




define i32 @spl.fn.fill(i32 %arg0) {
entry:
  %v4 = icmp slt i32 0, %arg0
  br i1 %v4, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v7, %while.body.0 ]
  store i32 %merge0, ptr @spl.global.b
  %v7 = add i32 %merge0, 1
  %v10 = icmp slt i32 %v7, %arg0
  br i1 %v10, label %while.body.0, label %while.end.1
while.end.1:
  %v11 = load i32, ptr @spl.global.b
  ret i32 %v11

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  store i32 11, ptr @spl.global.a
  %v4 = call i32 @spl.fn.fill(i32 %v1)
  %v6 = load i32, ptr @spl.global.a
  %v8 = call i32 @write(i32 %v4)
  %v10 = call i32 @write(i32 %v6)
  ret i32 0

}
