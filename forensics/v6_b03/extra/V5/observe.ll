declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.a = global [4 x i32] zeroinitializer
@spl.global.b = global [4 x i32] zeroinitializer






define i32 @spl.fn.relay(ptr %arg0, ptr %arg1, i32 %arg2) {
entry:
  %v2 = icmp sgt i32 %arg2, 0
  br i1 %v2, label %if.then.0, label %if.end.1
if.then.0:
  %v3 = getelementptr [4 x i32], ptr %arg1, i32 0, i32 0
  %v4 = getelementptr [4 x i32], ptr %arg0, i32 0, i32 0
  %v5 = load i32, ptr %v4
  %v7 = add i32 %v5, %arg2
  store i32 %v7, ptr %v3
  br label %if.end.1
if.end.1:
  %v8 = getelementptr [4 x i32], ptr %arg0, i32 0, i32 0
  %v9 = load i32, ptr %v8
  ret i32 %v9

}

define i32 @spl.fn.recur(i32 %arg0) {
entry:
  %v2 = icmp eq i32 %arg0, 0
  br i1 %v2, label %if.then.0, label %if.end.1
if.then.0:
  %v3 = getelementptr [4 x i32], ptr @spl.global.a, i32 0, i32 0
  store i32 88, ptr %v3
  %v5 = load i32, ptr %v3
  ret i32 %v5
if.end.1:
  %v7 = sub i32 %arg0, 1
  %v8 = call i32 @spl.fn.recur(i32 %v7)
  %v9 = add i32 %v8, 1
  ret i32 %v9

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v2 = getelementptr [4 x i32], ptr @spl.global.a, i32 0, i32 0
  store i32 5, ptr %v2
  %v3 = getelementptr [4 x i32], ptr @spl.global.b, i32 0, i32 0
  store i32 11, ptr %v3
  %v5 = call i32 @spl.fn.relay(ptr @spl.global.a, ptr @spl.global.b, i32 %v1)
  %v6 = call i32 @write(i32 %v5)
  %v8 = load i32, ptr %v2
  %v9 = call i32 @write(i32 %v8)
  %v11 = load i32, ptr %v3
  %v12 = call i32 @write(i32 %v11)
  %v14 = call i32 @spl.fn.relay(ptr @spl.global.a, ptr @spl.global.a, i32 %v1)
  %v15 = call i32 @write(i32 %v14)
  %v17 = load i32, ptr %v2
  %v18 = call i32 @write(i32 %v17)
  %v20 = call i32 @spl.fn.recur(i32 %v1)
  %v21 = call i32 @write(i32 %v20)
  %v23 = load i32, ptr %v2
  %v24 = call i32 @write(i32 %v23)
  ret i32 0

}
