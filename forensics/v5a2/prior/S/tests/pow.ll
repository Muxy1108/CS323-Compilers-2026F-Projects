declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)



define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = mul i32 %v1, %v1
  %v4 = mul i32 %v3, %v3
  %v5 = mul i32 %v4, %v4
  %v6 = mul i32 %v5, %v5
  %v7 = mul i32 %v6, %v1
  %v8 = call i32 @write(i32 %v7)
  %v14 = mul i32 %v6, %v6
  %v15 = mul i32 %v14, %v14
  %v16 = call i32 @write(i32 %v15)
  %v18 = call i32 @__spl_pow(i32 %v1, i32 255)
  %v19 = call i32 @write(i32 %v18)
  %v20 = call i32 @write(i32 -742892767)
  %v22 = call i32 @write(i32 0)
  ret i32 0

}
