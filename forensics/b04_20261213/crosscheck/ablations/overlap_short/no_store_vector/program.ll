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
  %v33 = getelementptr [4097 x i32], ptr @spl.global.a, i32 0, i32 1
  br i1 %v7, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v38, %partial.30 ]
  %v39 = add i32 %merge1, 1
  %v40 = icmp slt i32 %v39, %v1
  br i1 %v40, label %partial.30, label %partial.31
while.end.1:
  %v17 = getelementptr [4097 x i32], ptr @spl.global.a, i32 0, i32 %v3
  %v18 = load i32, ptr %v17
  %v19 = call i32 @write(i32 %v18)
  %v21 = sub i32 %v3, 1
  %v22 = getelementptr [4097 x i32], ptr @spl.global.a, i32 0, i32 %v21
  %v23 = load i32, ptr %v22
  %v24 = call i32 @write(i32 %v23)
  %v27 = getelementptr [4097 x i32], ptr @spl.global.b, i32 0, i32 %v21
  %v28 = load i32, ptr %v27
  %v29 = call i32 @write(i32 %v28)
  ret i32 0
partial.30:
  %v34 = call i32 @spl.fn.transform(ptr @spl.global.a, ptr %v33, i32 %v3)
  %v37 = call i32 @spl.fn.transform(ptr @spl.global.a, ptr %v33, i32 %v3)
  %v38 = add i32 %v39, 1
  br label %while.body.0
partial.31:
  %v41 = icmp slt i32 %merge1, %v1
  br i1 %v41, label %partial.32, label %while.end.1
partial.32:
  %v43 = call i32 @spl.fn.transform(ptr @spl.global.a, ptr %v33, i32 %v3)
  br label %while.end.1

}
