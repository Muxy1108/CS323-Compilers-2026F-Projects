declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)





define i32 @spl.fn.transform(ptr %arg0, ptr %arg1, i32 %arg2) {
entry:
  %v4 = icmp slt i32 0, %arg2
  %v16 = getelementptr [64 x i32], ptr %arg1, i32 0, i32 0
  %v19 = getelementptr [64 x i32], ptr %arg0, i32 0, i32 0
  %v22 = getelementptr i32, ptr %v16, i32 %arg2
  br i1 %v4, label %while.body.0, label %while.end.1
while.body.0:
  %v17 = phi ptr [ %v16, %entry ], [ %v18, %while.body.0 ]
  %v20 = phi ptr [ %v19, %entry ], [ %v21, %while.body.0 ]
  %v9 = load i32, ptr %v20
  %v10 = mul i32 %v9, 2
  store i32 %v10, ptr %v17
  %v18 = getelementptr i32, ptr %v17, i32 1
  %v21 = getelementptr i32, ptr %v20, i32 1
  %v23 = icmp ne ptr %v18, %v22
  br i1 %v23, label %while.body.0, label %while.end.1
while.end.1:
  ret i32 0

}

define i32 @main0() {
entry:
  %v0 = alloca [64 x i32]
  %v1 = alloca [64 x i32]
  %v3 = call i32 @read()
  %v37 = getelementptr [64 x i32], ptr %v0, i32 0, i32 0
  %v40 = getelementptr [64 x i32], ptr %v1, i32 0, i32 0
  %v43 = getelementptr i32, ptr %v37, i32 64
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v10, %while.body.0 ]
  %v38 = phi ptr [ %v37, %entry ], [ %v39, %while.body.0 ]
  %v41 = phi ptr [ %v40, %entry ], [ %v42, %while.body.0 ]
  %v10 = add i32 %merge0, 1
  store i32 %v10, ptr %v38
  store i32 0, ptr %v41
  %v39 = getelementptr i32, ptr %v38, i32 1
  %v42 = getelementptr i32, ptr %v41, i32 1
  %v44 = icmp ne ptr %v39, %v43
  br i1 %v44, label %while.body.0, label %while.end.1
while.end.1:
  %v18 = call i32 @spl.fn.transform(ptr %v0, ptr %v1, i32 %v3)
  %v20 = call i32 @spl.fn.transform(ptr %v0, ptr %v0, i32 %v3)
  %v22 = load i32, ptr %v40
  %v23 = call i32 @write(i32 %v22)
  %v25 = sub i32 %v3, 1
  %v26 = getelementptr [64 x i32], ptr %v1, i32 0, i32 %v25
  %v27 = load i32, ptr %v26
  %v28 = call i32 @write(i32 %v27)
  %v30 = load i32, ptr %v37
  %v31 = call i32 @write(i32 %v30)
  %v34 = getelementptr [64 x i32], ptr %v0, i32 0, i32 %v25
  %v35 = load i32, ptr %v34
  %v36 = call i32 @write(i32 %v35)
  ret i32 0

}
