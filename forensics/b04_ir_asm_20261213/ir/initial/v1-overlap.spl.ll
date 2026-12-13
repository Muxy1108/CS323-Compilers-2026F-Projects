declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.a = global [4097 x i32] zeroinitializer
@spl.global.b = global [4097 x i32] zeroinitializer

define i32 @spl.fn.transform(ptr %arg0, ptr %arg1, i32 %arg2) {
entry:
  %v4 = icmp slt i32 0, %arg2
  br i1 %v4, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v13, %while.body.0 ]
  %v6 = getelementptr [4096 x i32], ptr %arg1, i32 0, i32 %merge0
  %v8 = getelementptr [4096 x i32], ptr %arg0, i32 0, i32 %merge0
  %v9 = load i32, ptr %v8
  %v10 = mul i32 %v9, 3
  %v11 = add i32 %v10, 1
  store i32 %v11, ptr %v6
  %v13 = add i32 %merge0, 1
  %v16 = icmp slt i32 %v13, %arg2
  br i1 %v16, label %while.body.0, label %while.end.1
while.end.1:
  ret i32 0
}


define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v7 = icmp slt i32 0, %v1
  br i1 %v7, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v12, %while.body.0 ]
  %v8 = getelementptr [4097 x i32], ptr @spl.global.a, i32 0, i32 1
  %v10 = call i32 @spl.fn.transform(ptr @spl.global.a, ptr %v8, i32 %v3)
  %v12 = add i32 %merge1, 1
  %v15 = icmp slt i32 %v12, %v1
  br i1 %v15, label %while.body.0, label %while.end.1
while.end.1:
  %v17 = getelementptr [4097 x i32], ptr @spl.global.a, i32 0, i32 %v3
  %v18 = load i32, ptr %v17
  %v19 = call i32 @write(i32 %v18)
  %v21 = sub i32 %v3, 1
  %v22 = getelementptr [4097 x i32], ptr @spl.global.a, i32 0, i32 %v21
  %v23 = load i32, ptr %v22
  %v24 = call i32 @write(i32 %v23)
  %v26 = sub i32 %v3, 1
  %v27 = getelementptr [4097 x i32], ptr @spl.global.b, i32 0, i32 %v26
  %v28 = load i32, ptr %v27
  %v29 = call i32 @write(i32 %v28)
  ret i32 0
}

