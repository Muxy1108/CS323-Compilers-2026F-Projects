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
  %v6 = icmp slt i32 0, %v1
  %v7 = getelementptr [3 x i32], ptr @spl.global.a, i32 0, i32 0
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  %merge12 = phi i32 [ 0, %entry ], [ %v28, %if.end.3 ]
  %v8 = load i32, ptr %v2
  store i32 %v8, ptr %v7
  %v10 = lshr i32 %v8, 31
  %v11 = add i32 %v8, %v10
  %v12 = and i32 %v11, -2
  %v13 = sub i32 %v8, %v12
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
  %v21 = load i32, ptr %v7
  %v22 = add i32 %merge12, %v21
  %v24 = load i32, ptr %v7
  %v25 = add i32 %v22, %v24
  %v27 = load i32, ptr %v7
  %v28 = add i32 %v25, %v27
  %v29 = load i32, ptr %v2
  %v30 = add i32 %v29, 1
  store i32 %v30, ptr %v2
  %v33 = icmp slt i32 %v30, %v1
  br i1 %v33, label %while.body.0, label %while.end.1
while.end.1:
  %merge6 = phi i32 [ 0, %entry ], [ %v28, %if.end.3 ]
  %v35 = call i32 @write(i32 %merge6)
  %v36 = getelementptr [3 x i32], ptr @spl.global.a, i32 0, i32 1
  %v37 = load i32, ptr %v36
  %v38 = call i32 @write(i32 %v37)
  %v39 = getelementptr [3 x i32], ptr @spl.global.a, i32 0, i32 2
  %v40 = load i32, ptr %v39
  %v41 = call i32 @write(i32 %v40)
  ret i32 0

}
