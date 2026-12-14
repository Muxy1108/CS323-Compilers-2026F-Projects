declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)







define i32 @spl.fn.extra(i32 %arg0) {
entry:
  %v2 = mul i32 %arg0, 3
  %v3 = add i32 %v2, 1
  ret i32 %v3

}

define i32 @spl.fn.constant() {
entry:
  ret i32 42

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v4 = mul i32 %v1, 3
  %v7 = call i32 @spl.fn.extra(i32 %v1)
  %v8 = add i32 %v4, %v7
  %v9 = call i32 @write(i32 %v8)
  %v10 = call i32 @spl.fn.extra(i32 4)
  %v11 = call i32 @write(i32 %v10)
  %v12 = call i32 @spl.fn.constant()
  %v13 = call i32 @write(i32 %v12)
  ret i32 0

}
