declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)





define i32 @spl.fn.transform(ptr %arg0, ptr %arg1, i32 %arg2) {
entry:
  %v4 = icmp slt i32 0, %arg2
  %v32 = icmp eq ptr %arg0, %arg1
  br i1 %v4, label %while.body.0, label %while.end.1
while.body.0:
  %v19 = phi i32 [ 0, %entry ], [ %v20, %partial.16 ]
  %v21 = sub i32 %arg2, %v19
  %v22 = icmp sge i32 %v21, 8
  %v23 = ptrtoint ptr %arg0 to i64
  %v24 = and i64 %v23, 15
  %v25 = icmp eq i64 %v24, 0
  %v26 = ptrtoint ptr %arg1 to i64
  %v27 = and i64 %v26, 15
  %v28 = icmp eq i64 %v27, 0
  %v29 = and i1 %v25, %v28
  %v30 = ptrtoint ptr %arg0 to i64
  %v31 = ptrtoint ptr %arg1 to i64
  %v33 = icmp slt i64 %v30, %v31
  %v34 = sub i64 %v31, %v30
  %v35 = sub i64 %v30, %v31
  %v36 = select i1 %v33, i64 %v34, i64 %v35
  %v37 = icmp sge i64 %v36, 32
  %v38 = select i1 %v32, i1 true, i1 %v37
  %v39 = and i1 %v29, %v38
  %v40 = and i1 %v22, %v39
  br i1 %v40, label %partial.16, label %partial.17
while.end.1:
  ret i32 0
partial.16:
  %v41 = getelementptr [64 x i32], ptr %arg1, i32 0, i32 %v19
  %v42 = getelementptr [64 x i32], ptr %arg0, i32 0, i32 %v19
  %v43 = load <8 x i32>, ptr %v42, align 16
  %v44 = mul <8 x i32> %v43, <i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2>
  store <8 x i32> %v44, ptr %v41, align 16
  %v20 = add i32 %v19, 8
  br label %while.body.0
partial.17:
  %v45 = phi i32 [ %v19, %while.body.0 ], [ %v52, %partial.18 ]
  %v47 = icmp slt i32 %v45, %arg2
  br i1 %v47, label %partial.18, label %while.end.1
partial.18:
  %v48 = getelementptr [64 x i32], ptr %arg1, i32 0, i32 %v45
  %v49 = getelementptr [64 x i32], ptr %arg0, i32 0, i32 %v45
  %v50 = load i32, ptr %v49
  %v51 = mul i32 %v50, 2
  store i32 %v51, ptr %v48
  %v52 = add i32 %v45, 1
  br label %partial.17

}

define i32 @main0() {
entry:
  %v0 = alloca [64 x i32]
  %v1 = alloca [64 x i32]
  %v3 = call i32 @read()
  %v37 = getelementptr [64 x i32], ptr %v0, i32 0, i32 0
  %v40 = getelementptr i32, ptr %v37, i32 64
  %v42 = getelementptr [64 x i32], ptr %v1, i32 0, i32 0
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v10, %while.body.0 ]
  %v38 = phi ptr [ %v37, %entry ], [ %v39, %while.body.0 ]
  %v43 = phi ptr [ %v42, %entry ], [ %v44, %while.body.0 ]
  %v10 = add i32 %merge0, 1
  store i32 %v10, ptr %v38
  store i32 0, ptr %v43
  %v39 = getelementptr i32, ptr %v38, i64 1
  %v41 = icmp ne ptr %v39, %v40
  %v44 = getelementptr i32, ptr %v43, i64 1
  br i1 %v41, label %while.body.0, label %while.end.1
while.end.1:
  %v18 = call i32 @spl.fn.transform(ptr %v0, ptr %v1, i32 %v3)
  %v20 = call i32 @spl.fn.transform(ptr %v0, ptr %v0, i32 %v3)
  %v22 = load i32, ptr %v42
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
