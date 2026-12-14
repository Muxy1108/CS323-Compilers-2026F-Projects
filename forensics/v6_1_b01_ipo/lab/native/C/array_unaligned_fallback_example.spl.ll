declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)





define i32 @spl.fn.copy_values(ptr %arg0, ptr %arg1, i32 %arg2) {
entry:
  %v4 = icmp slt i32 0, %arg2
  %v17 = getelementptr [64 x i32], ptr %arg1, i32 0, i32 0
  %v20 = getelementptr [64 x i32], ptr %arg0, i32 0, i32 0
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
  %v2 = alloca [64 x i32]
  %v3 = alloca [64 x i32]
  %v1 = call i32 @read()
  %v29 = getelementptr [64 x i32], ptr %v2, i32 0, i32 0
  %v32 = getelementptr [64 x i32], ptr %v3, i32 0, i32 0
  %v35 = getelementptr i32, ptr %v29, i32 64
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v14, %while.body.0 ]
  %v30 = phi ptr [ %v29, %entry ], [ %v31, %while.body.0 ]
  %v33 = phi ptr [ %v32, %entry ], [ %v34, %while.body.0 ]
  %v10 = add i32 %merge0, 7
  store i32 %v10, ptr %v30
  store i32 -1, ptr %v33
  %v14 = add i32 %merge0, 1
  %v31 = getelementptr i32, ptr %v30, i32 1
  %v34 = getelementptr i32, ptr %v33, i32 1
  %v36 = icmp ne ptr %v31, %v35
  br i1 %v36, label %while.body.0, label %while.end.1
while.end.1:
  %v18 = getelementptr [64 x i32], ptr %v2, i32 0, i32 1
  %v19 = getelementptr [64 x i32], ptr %v3, i32 0, i32 1
  %v21 = call i32 @spl.fn.copy_values(ptr %v18, ptr %v19, i32 %v1)
  %v23 = load i32, ptr %v19
  %v24 = call i32 @write(i32 %v23)
  %v26 = getelementptr [64 x i32], ptr %v3, i32 0, i32 %v1
  %v27 = load i32, ptr %v26
  %v28 = call i32 @write(i32 %v27)
  ret i32 0

}
