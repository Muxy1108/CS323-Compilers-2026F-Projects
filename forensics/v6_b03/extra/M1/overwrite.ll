declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.a = global [2 x i32] zeroinitializer




define i32 @spl.fn.test(i32 %arg0) {
entry:
  %v1 = getelementptr [2 x i32], ptr @spl.global.a, i32 0, i32 0
  %v3 = add i32 %arg0, 100
  store i32 %v3, ptr %v1
  %v5 = icmp eq i32 %arg0, 0
  br i1 %v5, label %if.then.0, label %if.end.1
if.then.0:
  %v7 = load i32, ptr %v1
  ret i32 %v7
if.end.1:
  %v9 = icmp eq i32 %arg0, 1
  br i1 %v9, label %if.then.2, label %if.end.3
if.then.2:
  %v10 = getelementptr [2 x i32], ptr @spl.global.a, i32 0, i32 1
  %v12 = load i32, ptr %v1
  store i32 %v12, ptr %v10
  br label %if.end.3
if.end.3:
  store i32 0, ptr %v1
  %v15 = icmp sgt i32 %arg0, 1
  br i1 %v15, label %if.then.4, label %if.end.5
if.then.4:
  store i32 30, ptr %v1
  br label %if.end.5
if.end.5:
  %v18 = load i32, ptr %v1
  %v19 = getelementptr [2 x i32], ptr @spl.global.a, i32 0, i32 1
  %v20 = load i32, ptr %v19
  %v21 = add i32 %v18, %v20
  ret i32 %v21

}

define i32 @main0() {
entry:
  %v0 = call i32 @spl.fn.test(i32 0)
  %v1 = call i32 @write(i32 %v0)
  %v2 = call i32 @spl.fn.test(i32 1)
  %v3 = call i32 @write(i32 %v2)
  %v4 = call i32 @spl.fn.test(i32 2)
  %v5 = call i32 @write(i32 %v4)
  ret i32 0

}
