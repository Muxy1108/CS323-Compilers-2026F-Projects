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
  %merge0 = phi i32 [ 0, %entry ], [ %v31, %partial.17 ]
  %v32 = add i32 %merge0, 1
  %v33 = icmp slt i32 %v32, %arg2
  br i1 %v33, label %partial.17, label %partial.18
while.end.1:
  ret i32 0
partial.17:
  %v20 = getelementptr [4096 x i32], ptr %arg1, i32 0, i32 %merge0
  %v21 = getelementptr [4096 x i32], ptr %arg0, i32 0, i32 %merge0
  %v22 = load i32, ptr %v21
  %v23 = mul i32 %v22, 3
  %v24 = add i32 %v23, 1
  store i32 %v24, ptr %v20
  %v26 = getelementptr [4096 x i32], ptr %arg1, i32 0, i32 %v32
  %v27 = getelementptr [4096 x i32], ptr %arg0, i32 0, i32 %v32
  %v28 = load i32, ptr %v27
  %v29 = mul i32 %v28, 3
  %v30 = add i32 %v29, 1
  store i32 %v30, ptr %v26
  %v31 = add i32 %v32, 1
  br label %while.body.0
partial.18:
  %v34 = icmp slt i32 %merge0, %arg2
  br i1 %v34, label %partial.19, label %while.end.1
partial.19:
  %v35 = getelementptr [4096 x i32], ptr %arg1, i32 0, i32 %merge0
  %v36 = getelementptr [4096 x i32], ptr %arg0, i32 0, i32 %merge0
  %v37 = load i32, ptr %v36
  %v38 = mul i32 %v37, 3
  %v39 = add i32 %v38, 1
  store i32 %v39, ptr %v35
  br label %while.end.1

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v7 = icmp slt i32 0, %v1
  br i1 %v7, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v35, %partial.29 ]
  %v36 = add i32 %merge1, 1
  %v37 = icmp slt i32 %v36, %v1
  br i1 %v37, label %partial.29, label %partial.30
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
partial.29:
  %v32 = call i32 @spl.fn.transform(ptr @spl.global.a, ptr @spl.global.b, i32 %v3)
  %v34 = call i32 @spl.fn.transform(ptr @spl.global.a, ptr @spl.global.b, i32 %v3)
  %v35 = add i32 %v36, 1
  br label %while.body.0
partial.30:
  %v38 = icmp slt i32 %merge1, %v1
  br i1 %v38, label %partial.31, label %while.end.1
partial.31:
  %v39 = call i32 @spl.fn.transform(ptr @spl.global.a, ptr @spl.global.b, i32 %v3)
  br label %while.end.1

}
