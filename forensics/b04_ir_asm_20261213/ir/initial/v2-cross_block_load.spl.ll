declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.data = global [3 x i32] zeroinitializer

define i32 @spl.fn.choose(i32 %arg0) {
entry:
  %v1 = getelementptr [3 x i32], ptr @spl.global.data, i32 0, i32 0
  store i32 3, ptr %v1
  %v3 = icmp ne i32 %arg0, 0
  br i1 %v3, label %if.then.0, label %if.end.1
if.then.0:
  %v4 = getelementptr [3 x i32], ptr @spl.global.data, i32 0, i32 0
  store i32 9, ptr %v4
  br label %if.end.1
if.end.1:
  %v5 = getelementptr [3 x i32], ptr @spl.global.data, i32 0, i32 0
  %v6 = load i32, ptr %v5
  ret i32 %v6
}


define i32 @main0() {
entry:
  %v2 = alloca i32
  %v1 = call i32 @read()
  store i32 0, ptr %v2
  %v6 = icmp slt i32 0, %v1
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  %merge13 = phi i32 [ 0, %entry ], [ %v28, %if.end.3 ]
  %v7 = getelementptr [3 x i32], ptr @spl.global.data, i32 0, i32 0
  %v8 = load i32, ptr %v2
  %v9 = add i32 %v8, 3
  store i32 %v9, ptr %v7
  %v11 = getelementptr [3 x i32], ptr @spl.global.data, i32 0, i32 0
  %v12 = load i32, ptr %v11
  %v14 = lshr i32 %v8, 31
  %v15 = add i32 %v8, %v14
  %v16 = and i32 %v15, -2
  %v17 = sub i32 %v8, %v16
  %v18 = icmp ne i32 %v17, 0
  br i1 %v18, label %if.then.2, label %if.else.4
if.then.2:
  %v19 = getelementptr [3 x i32], ptr @spl.global.data, i32 0, i32 1
  %v20 = load i32, ptr %v2
  store i32 %v20, ptr %v19
  br label %if.end.3
if.else.4:
  %v21 = getelementptr [3 x i32], ptr @spl.global.data, i32 0, i32 2
  %v22 = load i32, ptr %v2
  store i32 %v22, ptr %v21
  br label %if.end.3
if.end.3:
  %v25 = add i32 %merge13, %v12
  %v26 = getelementptr [3 x i32], ptr @spl.global.data, i32 0, i32 0
  %v27 = load i32, ptr %v26
  %v28 = add i32 %v25, %v27
  %v29 = load i32, ptr %v2
  %v30 = add i32 %v29, 1
  store i32 %v30, ptr %v2
  %v33 = icmp slt i32 %v30, %v1
  br i1 %v33, label %while.body.0, label %while.end.1
while.end.1:
  %merge7 = phi i32 [ 0, %entry ], [ %v28, %if.end.3 ]
  %v35 = call i32 @write(i32 %merge7)
  %v36 = call i32 @spl.fn.choose(i32 1)
  %v37 = call i32 @write(i32 %v36)
  %v38 = call i32 @spl.fn.choose(i32 0)
  %v39 = call i32 @write(i32 %v38)
  ret i32 0
}

