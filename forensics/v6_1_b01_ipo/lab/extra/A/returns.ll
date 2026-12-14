declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)





define i32 @spl.fn.choose(i32 %arg0, i32 %arg1) {
entry:
  %v4 = icmp slt i32 %arg0, %arg1
  br i1 %v4, label %if.then.0, label %if.end.1
if.then.0:
  %v6 = mul i32 %arg0, 2
  %v8 = add i32 %v6, %arg1
  ret i32 %v8
if.end.1:
  %v11 = mul i32 %arg1, 2
  %v12 = sub i32 %arg0, %v11
  ret i32 %v12

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v6 = call i32 @spl.fn.choose(i32 %v1, i32 %v3)
  %v7 = call i32 @write(i32 %v6)
  %v10 = call i32 @spl.fn.choose(i32 %v3, i32 %v1)
  %v11 = call i32 @write(i32 %v10)
  %v14 = call i32 @spl.fn.choose(i32 %v1, i32 %v3)
  %v17 = call i32 @spl.fn.choose(i32 %v3, i32 %v1)
  %v18 = call i32 @spl.fn.choose(i32 %v14, i32 %v17)
  %v19 = call i32 @write(i32 %v18)
  ret i32 0

}
