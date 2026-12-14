declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.a = global [3 x i32] zeroinitializer


define i32 @main0() {
entry:
  %v2 = alloca i32
  %v1 = call i32 @read()
  store i32 0, ptr %v2
  %v5 = icmp slt i32 0, %v1
  %v6 = getelementptr [3 x i32], ptr @spl.global.a, i32 0, i32 0
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  %v7 = load i32, ptr %v2
  %v8 = add i32 %v7, 1
  store i32 %v8, ptr %v6
  %v10 = lshr i32 %v7, 31
  %v11 = add i32 %v7, %v10
  %v12 = and i32 %v11, -2
  %v13 = sub i32 %v7, %v12
  %v14 = icmp ne i32 %v13, 0
  br i1 %v14, label %if.then.2, label %if.else.4
if.then.2:
  %v15 = getelementptr [3 x i32], ptr @spl.global.a, i32 0, i32 1
  %v16 = load i32, ptr %v2
  store i32 %v16, ptr %v15
  br label %if.end.3
if.else.4:
  %v17 = getelementptr [3 x i32], ptr @spl.global.a, i32 0, i32 2
  %v18 = load i32, ptr %v2
  store i32 %v18, ptr %v17
  br label %if.end.3
if.end.3:
  %v20 = load i32, ptr %v2
  %v21 = add i32 %v20, 3
  store i32 %v21, ptr %v6
  %v23 = add i32 %v20, 1
  store i32 %v23, ptr %v2
  %v26 = icmp slt i32 %v23, %v1
  br i1 %v26, label %while.body.0, label %while.end.1
while.end.1:
  %v28 = load i32, ptr %v6
  %v29 = call i32 @write(i32 %v28)
  %v30 = getelementptr [3 x i32], ptr @spl.global.a, i32 0, i32 1
  %v31 = load i32, ptr %v30
  %v32 = call i32 @write(i32 %v31)
  %v33 = getelementptr [3 x i32], ptr @spl.global.a, i32 0, i32 2
  %v34 = load i32, ptr %v33
  %v35 = call i32 @write(i32 %v34)
  ret i32 0

}
