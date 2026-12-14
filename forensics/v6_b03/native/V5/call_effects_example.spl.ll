declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.a = global [2 x i32] zeroinitializer
@spl.global.b = global [2 x i32] zeroinitializer








define i32 @spl.fn.score(i32 %arg0) {
entry:
  %v2 = icmp sgt i32 %arg0, 0
  br i1 %v2, label %if.then.0, label %if.end.1
if.then.0:
  %v4 = getelementptr [2 x i32], ptr @spl.global.a, i32 0, i32 1
  %v5 = load i32, ptr %v4
  %v6 = add i32 %arg0, %v5
  ret i32 %v6
if.end.1:
  %v7 = getelementptr [2 x i32], ptr @spl.global.a, i32 0, i32 1
  %v8 = load i32, ptr %v7
  ret i32 %v8

}

define i32 @spl.fn.update(ptr %arg0, ptr %arg1, i32 %arg2) {
entry:
  %v2 = icmp sgt i32 %arg2, 0
  br i1 %v2, label %if.then.0, label %if.else.2
if.then.0:
  %v3 = getelementptr [2 x i32], ptr %arg1, i32 0, i32 0
  %v4 = getelementptr [2 x i32], ptr %arg0, i32 0, i32 0
  %v5 = load i32, ptr %v4
  %v7 = add i32 %v5, %arg2
  store i32 %v7, ptr %v3
  br label %if.end.1
if.else.2:
  %v8 = getelementptr [2 x i32], ptr %arg1, i32 0, i32 0
  %v9 = getelementptr [2 x i32], ptr %arg0, i32 0, i32 0
  %v10 = load i32, ptr %v9
  %v12 = sub i32 %v10, %arg2
  store i32 %v12, ptr %v8
  br label %if.end.1
if.end.1:
  %v13 = getelementptr [2 x i32], ptr %arg1, i32 0, i32 0
  %v14 = load i32, ptr %v13
  ret i32 %v14

}

define i32 @spl.fn.relay(ptr %arg0, ptr %arg1, i32 %arg2) {
entry:
  %v2 = call i32 @spl.fn.update(ptr %arg0, ptr %arg1, i32 %arg2)
  ret i32 %v2

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v4 = getelementptr [2 x i32], ptr @spl.global.a, i32 0, i32 0
  store i32 5, ptr %v4
  %v7 = icmp slt i32 0, %v1
  br i1 %v7, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v18, %while.body.0 ]
  %merge1 = phi i32 [ 0, %entry ], [ %v16, %while.body.0 ]
  %v10 = call i32 @spl.fn.score(i32 %merge0)
  %v12 = call i32 @spl.fn.relay(ptr @spl.global.a, ptr @spl.global.b, i32 %v10)
  %v15 = load i32, ptr %v4
  %v16 = add i32 %merge1, %v15
  %v18 = add i32 %merge0, 1
  %v21 = icmp slt i32 %v18, %v1
  br i1 %v21, label %while.body.0, label %while.end.1
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %v16, %while.body.0 ]
  %v24 = load i32, ptr %v4
  %v25 = call i32 @spl.fn.relay(ptr @spl.global.a, ptr @spl.global.a, i32 2)
  %v27 = call i32 @write(i32 %merge3)
  %v29 = call i32 @write(i32 %v24)
  %v31 = load i32, ptr %v4
  %v32 = call i32 @write(i32 %v31)
  %v33 = getelementptr [2 x i32], ptr @spl.global.b, i32 0, i32 0
  %v34 = load i32, ptr %v33
  %v35 = call i32 @write(i32 %v34)
  ret i32 0

}
