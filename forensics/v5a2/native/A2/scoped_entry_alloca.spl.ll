declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)



define i32 @main0() {
entry:
  %v1 = call i32 @read()
  br label %scope.0
scope.0:
  %v2 = call ptr @llvm.stacksave.p0()
  %v3 = alloca [4096 x i32]
  %v5 = getelementptr [4096 x i32], ptr %v3, i32 0, i32 %v1
  store i32 17, ptr %v5
  %v7 = icmp eq i32 %v1, 0
  br i1 %v7, label %if.then.1, label %if.end.2
if.then.1:
  %v8 = getelementptr [4096 x i32], ptr %v3, i32 0, i32 0
  %v9 = load i32, ptr %v8
  %v10 = call i32 @write(i32 %v9)
  ret i32 0
if.end.2:
  %v13 = load i32, ptr %v5
  %v14 = call i32 @write(i32 %v13)
  call void @llvm.stackrestore.p0(ptr %v2)
  %v15 = call ptr @llvm.stacksave.p0()
  %v16 = alloca [4096 x i32]
  %v18 = getelementptr [4096 x i32], ptr %v16, i32 0, i32 %v1
  store i32 23, ptr %v18
  %v21 = load i32, ptr %v18
  %v22 = call i32 @write(i32 %v21)
  call void @llvm.stackrestore.p0(ptr %v15)
  ret i32 0

}
