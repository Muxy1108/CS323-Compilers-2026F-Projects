declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)





define i32 @spl.fn.mark(i32 %arg0) {
entry:
  %v2 = call i32 @write(i32 %arg0)
  ret i32 %arg0

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @write(i32 %v1)
  %v33 = call i32 @write(i32 7)
  %v5 = call i32 @write(i32 0)
  %v34 = call i32 @write(i32 8)
  %v7 = call i32 @write(i32 1)
  %v35 = call i32 @write(i32 9)
  %v9 = call i32 @write(i32 0)
  %v36 = call i32 @write(i32 %v1)
  %v12 = mul i32 %v1, %v1
  %v13 = mul i32 %v12, %v12
  %v14 = mul i32 %v13, %v1
  %v15 = call i32 @write(i32 %v14)
  %v16 = call i32 @write(i32 1)
  %v17 = call i32 @write(i32 -2147483648)
  %v18 = call i32 @write(i32 2)
  %v23 = call i32 @write(i32 0)
  %v28 = call i32 @write(i32 1)
  %v30 = call i32 @read()
  %v31 = call i32 @__spl_pow(i32 %v1, i32 %v30)
  %v32 = call i32 @write(i32 %v31)
  ret i32 0

}

define i32 @spl.fn.mark.const.0(i32 %arg0) {
entry:
  %v2 = call i32 @write(i32 7)
  ret i32 7

}

define i32 @spl.fn.mark.const.1(i32 %arg0) {
entry:
  %v2 = call i32 @write(i32 8)
  ret i32 8

}

define i32 @spl.fn.mark.const.2(i32 %arg0) {
entry:
  %v2 = call i32 @write(i32 9)
  ret i32 9

}
