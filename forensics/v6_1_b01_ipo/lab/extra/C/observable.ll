declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.ticks = global i32 zeroinitializer




define i32 @spl.fn.visitor(i32 %arg0) {
entry:
  %v1 = load i32, ptr @spl.global.ticks
  %v2 = add i32 %v1, 1
  store i32 %v2, ptr @spl.global.ticks
  %v4 = icmp eq i32 %arg0, 0
  br i1 %v4, label %if.then.0, label %if.end.1
if.then.0:
  %v6 = call i32 @write(i32 %v2)
  ret i32 17
if.end.1:
  %v8 = mul i32 %arg0, 10
  %v9 = call i32 @write(i32 %v8)
  %v10 = call i32 @read()
  ret i32 %v10
}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @spl.fn.visitor(i32 %v1)
  %v4 = call i32 @spl.fn.visitor(i32 0)
  %v6 = call i32 @spl.fn.visitor(i32 %v1)
  %v7 = call i32 @write(i32 %v6)
  %v8 = load i32, ptr @spl.global.ticks
  %v9 = call i32 @write(i32 %v8)
  ret i32 0

}
