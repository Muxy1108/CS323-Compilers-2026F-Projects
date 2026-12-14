declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)





define i32 @spl.fn.choose(i32 %arg0, i32 %arg1) {
entry:
  %v3 = icmp eq i32 %arg1, 1
  br i1 %v3, label %if.then.0, label %if.end.1
if.then.0:
  %v5 = add i32 %arg0, 7
  ret i32 %v5
if.end.1:
  %v7 = icmp eq i32 %arg1, 0
  br i1 %v7, label %if.then.2, label %if.end.3
if.then.2:
  %v9 = sub i32 %arg0, 7
  ret i32 %v9
if.end.3:
  ret i32 %arg0

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @spl.fn.choose(i32 %v1, i32 1)
  %v4 = call i32 @write(i32 %v3)
  %v6 = call i32 @spl.fn.choose(i32 %v1, i32 0)
  %v7 = call i32 @write(i32 %v6)
  %v10 = call i32 @spl.fn.choose(i32 %v1, i32 %v1)
  %v11 = call i32 @write(i32 %v10)
  ret i32 0

}
