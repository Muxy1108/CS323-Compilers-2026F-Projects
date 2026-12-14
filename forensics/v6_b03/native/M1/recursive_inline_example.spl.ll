declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)





define i32 @spl.fn.recursive(i32 %arg0) {
entry:
  %v2 = icmp eq i32 %arg0, 0
  br i1 %v2, label %if.then.0, label %if.end.1
if.then.0:
  ret i32 1
if.end.1:
  %v5 = sub i32 %arg0, 1
  %v6 = call i32 @spl.fn.recursive(i32 %v5)
  %v7 = add i32 %arg0, %v6
  ret i32 %v7

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @spl.fn.recursive(i32 %v1)
  %v4 = call i32 @write(i32 %v3)
  %v5 = call i32 @spl.fn.recursive(i32 4)
  %v6 = call i32 @write(i32 %v5)
  ret i32 0

}
