declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

%struct.Holder = type { [4 x i32] }


define i32 @main0() {
entry:
  %v2 = call i32 @read()
  %v9 = getelementptr [4 x i32], ptr %v7, i32 0, i32 %v2
  %v10 = load i32, ptr %v9
  %v11 = call i32 @write(i32 %v10)
  ret i32 0

}
