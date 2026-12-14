declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.g = global i32 zeroinitializer




define i32 @spl.fn.rec(i32 %arg0) {
entry:
  br label %tail.loop
tail.loop:
  %v7 = phi i32 [ %arg0, %entry ], [ %v5, %if.end.1 ]
  %v2 = icmp sle i32 %v7, 0
  br i1 %v2, label %if.then.0, label %if.end.1
if.then.0:
  %v3 = load i32, ptr @spl.global.g
  ret i32 %v3
if.end.1:
  %v5 = sub i32 %v7, 1
  br label %tail.loop

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  store i32 1, ptr @spl.global.g
  %v4 = call i32 @spl.fn.rec(i32 %v1)
  store i32 2, ptr @spl.global.g
  %v8 = call i32 @write(i32 %v4)
  %v10 = call i32 @write(i32 2)
  ret i32 0
}
