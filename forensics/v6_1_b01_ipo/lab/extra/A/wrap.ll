declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)





define i32 @spl.fn.step(i32 %arg0, i32 %arg1) {
entry:
  %v3 = icmp slt i32 %arg0, 0
  br i1 %v3, label %if.then.0, label %if.end.1
if.then.0:
  %v6 = sub i32 %arg0, %arg1
  ret i32 %v6
if.end.1:
  %v9 = add i32 %arg0, %arg1
  ret i32 %v9

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v4 = call i32 @spl.fn.step(i32 %v1, i32 1)
  %v6 = call i32 @write(i32 %v4)
  %v8 = call i32 @spl.fn.step(i32 %v4, i32 1)
  %v9 = call i32 @write(i32 %v8)
  %v10 = call i32 @spl.fn.step(i32 -1, i32 -1)
  %v11 = call i32 @write(i32 %v10)
  ret i32 0

}
