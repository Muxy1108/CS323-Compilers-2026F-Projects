declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)







define i32 @spl.fn.leaf(i32 %arg0) {
entry:
  %v2 = mul i32 %arg0, 3
  %v3 = add i32 %v2, 1
  ret i32 %v3

}

define i32 @spl.fn.middle(i32 %arg0) {
entry:
  %v2 = icmp sgt i32 %arg0, 0
  br i1 %v2, label %if.then.0, label %if.end.1
if.then.0:
  %v8 = mul i32 %arg0, 3
  %v9 = add i32 %v8, 1
  ret i32 %v9
if.end.1:
  %v6 = sub i32 0, %arg0
  %v11 = mul i32 %v6, 3
  %v12 = add i32 %v11, 1
  ret i32 %v12

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @spl.fn.middle(i32 %v1)
  %v4 = call i32 @write(i32 %v3)
  %v5 = call i32 @spl.fn.middle(i32 0)
  %v6 = call i32 @write(i32 %v5)
  ret i32 0

}
