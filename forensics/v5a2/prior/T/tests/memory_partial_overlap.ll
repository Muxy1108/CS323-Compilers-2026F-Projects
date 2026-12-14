declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.matrix = global [2 x [4 x i32]] zeroinitializer




define i32 @spl.fn.observe(ptr %arg0, ptr %arg1, i32 %arg2) {
entry:
  %v1 = getelementptr [2 x [4 x i32]], ptr %arg0, i32 0, i32 1
  %v3 = getelementptr [4 x i32], ptr %v1, i32 0, i32 %arg2
  store i32 7, ptr %v3
  %v6 = getelementptr [4 x i32], ptr %arg1, i32 0, i32 %arg2
  %v7 = load i32, ptr %v6
  store i32 13, ptr %v3
  %v12 = mul i32 %v7, 100
  %v15 = load i32, ptr %v6
  %v16 = add i32 %v12, %v15
  ret i32 %v16

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v2 = getelementptr [2 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 0
  %v4 = getelementptr [4 x i32], ptr %v2, i32 0, i32 %v1
  store i32 5, ptr %v4
  %v13 = getelementptr [2 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 1
  %v14 = getelementptr [4 x i32], ptr %v13, i32 0, i32 %v1
  store i32 7, ptr %v14
  %v18 = load i32, ptr %v4
  store i32 13, ptr %v14
  %v21 = mul i32 %v18, 100
  %v23 = load i32, ptr %v4
  %v25 = add i32 %v21, %v23
  %v8 = call i32 @write(i32 %v25)
  store i32 7, ptr %v14
  %v33 = load i32, ptr %v14
  store i32 13, ptr %v14
  %v36 = mul i32 %v33, 100
  %v38 = load i32, ptr %v14
  %v40 = add i32 %v36, %v38
  %v12 = call i32 @write(i32 %v40)
  ret i32 0

}
