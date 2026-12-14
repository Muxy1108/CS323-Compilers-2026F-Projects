declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.a = global [2 x i32] zeroinitializer
@spl.global.b = global [2 x i32] zeroinitializer




define i32 @spl.fn.update(ptr %arg0, i32 %arg1) {
entry:
  %v2 = lshr i32 %arg1, 31
  %v3 = add i32 %arg1, %v2
  %v4 = and i32 %v3, -2
  %v5 = sub i32 %arg1, %v4
  %v6 = icmp ne i32 %v5, 0
  br i1 %v6, label %if.then.0, label %if.else.2
if.then.0:
  %v7 = getelementptr [2 x i32], ptr %arg0, i32 0, i32 0
  store i32 %arg1, ptr %v7
  br label %if.end.1
if.else.2:
  %v9 = getelementptr [2 x i32], ptr %arg0, i32 0, i32 1
  store i32 %arg1, ptr %v9
  br label %if.end.1
if.end.1:
  ret i32 %arg1

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v6 = icmp slt i32 0, %v1
  %v7 = getelementptr [2 x i32], ptr @spl.global.a, i32 0, i32 0
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v19, %while.body.0 ]
  %merge1 = phi i32 [ 0, %entry ], [ %v17, %while.body.0 ]
  store i32 %merge0, ptr %v7
  %v10 = call i32 @spl.fn.update(ptr @spl.global.b, i32 %merge0)
  %v13 = load i32, ptr %v7
  %v14 = add i32 %merge1, %v13
  %v16 = load i32, ptr %v7
  %v17 = add i32 %v14, %v16
  %v19 = add i32 %merge0, 1
  %v22 = icmp slt i32 %v19, %v1
  br i1 %v22, label %while.body.0, label %while.end.1
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %v17, %while.body.0 ]
  %v24 = call i32 @write(i32 %merge3)
  %v25 = getelementptr [2 x i32], ptr @spl.global.b, i32 0, i32 0
  %v26 = load i32, ptr %v25
  %v27 = call i32 @write(i32 %v26)
  %v28 = getelementptr [2 x i32], ptr @spl.global.b, i32 0, i32 1
  %v29 = load i32, ptr %v28
  %v30 = call i32 @write(i32 %v29)
  ret i32 0

}
