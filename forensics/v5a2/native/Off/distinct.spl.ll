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
  %v17 = getelementptr [4096 x i32], ptr %arg1, i32 0, i32 0
  %v20 = getelementptr [4096 x i32], ptr %arg0, i32 0, i32 0
  %v23 = getelementptr i32, ptr %v17, i32 %arg2
  br i1 %v4, label %while.body.0, label %while.end.1
while.body.0:
  %v18 = phi ptr [ %v17, %entry ], [ %v19, %while.body.0 ]
  %v21 = phi ptr [ %v20, %entry ], [ %v22, %while.body.0 ]
  %v9 = load i32, ptr %v21
  %v10 = mul i32 %v9, 3
  %v11 = add i32 %v10, 1
  store i32 %v11, ptr %v18
  %v19 = getelementptr i32, ptr %v18, i32 1
  %v22 = getelementptr i32, ptr %v21, i32 1
  %v24 = icmp ne ptr %v19, %v23
  br i1 %v24, label %while.body.0, label %while.end.1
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
  %merge1 = phi i32 [ 0, %entry ], [ %v11, %while.body.0 ]
  %v9 = call i32 @spl.fn.transform(ptr @spl.global.a, ptr @spl.global.b, i32 %v3)
  %v11 = add i32 %merge1, 1
  %v14 = icmp slt i32 %v11, %v1
  br i1 %v14, label %while.body.0, label %while.end.1
while.end.1:
  %v16 = getelementptr [4097 x i32], ptr @spl.global.a, i32 0, i32 %v3
  %v17 = load i32, ptr %v16
  %v18 = call i32 @write(i32 %v17)
  %v20 = sub i32 %v3, 1
  %v21 = getelementptr [4097 x i32], ptr @spl.global.a, i32 0, i32 %v20
  %v22 = load i32, ptr %v21
  %v23 = call i32 @write(i32 %v22)
  %v26 = getelementptr [4097 x i32], ptr @spl.global.b, i32 0, i32 %v20
  %v27 = load i32, ptr %v26
  %v28 = call i32 @write(i32 %v27)
  ret i32 0

}
