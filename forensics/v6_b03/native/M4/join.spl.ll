declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.a = global [2 x i32] zeroinitializer
@spl.global.global = global i32 zeroinitializer


define i32 @main0() {
entry:
  %v4 = alloca i32
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  store i32 0, ptr %v4
  %v8 = icmp slt i32 0, %v1
  %v24 = getelementptr [2 x i32], ptr @spl.global.a, i32 0, i32 0
  br i1 %v8, label %while.body.0, label %while.end.1
while.body.0:
  %merge16 = phi i32 [ 0, %entry ], [ %v26, %if.end.3 ]
  %v9 = load i32, ptr %v4
  %v10 = lshr i32 %v9, 31
  %v11 = add i32 %v9, %v10
  %v12 = and i32 %v11, -2
  %v13 = sub i32 %v9, %v12
  %v14 = icmp eq i32 %v13, 0
  br i1 %v14, label %if.then.2, label %if.else.4
if.then.2:
  %v17 = load i32, ptr %v4
  %v18 = add i32 %v3, %v17
  store i32 %v18, ptr %v24
  br label %if.end.3
if.else.4:
  %v21 = load i32, ptr %v4
  %v22 = sub i32 %v3, %v21
  store i32 %v22, ptr %v24
  br label %if.end.3
if.end.3:
  %v25 = load i32, ptr %v24
  %v26 = add i32 %merge16, %v25
  %v27 = load i32, ptr %v4
  %v28 = add i32 %v27, 1
  store i32 %v28, ptr %v4
  %v31 = icmp slt i32 %v28, %v1
  br i1 %v31, label %while.body.0, label %while.end.1
while.end.1:
  %merge8 = phi i32 [ 0, %entry ], [ %v26, %if.end.3 ]
  %v33 = call i32 @write(i32 %merge8)
  %v35 = load i32, ptr %v24
  %v36 = call i32 @write(i32 %v35)
  ret i32 0

}
