declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)





define i32 @spl.fn.sumTail(i32 %arg0, i32 %arg1) {
entry:
  %v3 = icmp eq i32 %arg0, 0
  br i1 %v3, label %if.then.0, label %if.end.1
if.then.0:
  ret i32 %arg1
if.end.1:
  %v6 = sub i32 %arg0, 1
  %v9 = add i32 %arg1, %arg0
  %v10 = call i32 @spl.fn.sumTail(i32 %v6, i32 %v9)
  ret i32 %v10

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @spl.fn.sumTail(i32 %v1, i32 0)
  %v4 = call i32 @write(i32 %v3)
  ret i32 0

}
