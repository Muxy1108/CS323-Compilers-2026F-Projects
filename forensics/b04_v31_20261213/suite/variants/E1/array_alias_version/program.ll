declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)





define i32 @spl.fn.transform(ptr %arg0, ptr %arg1, i32 %arg2) {
entry:
  %v4 = icmp slt i32 0, %arg2
  %v48 = getelementptr i32, ptr %arg1, i32 %arg2
  br i1 %v4, label %while.body.0, label %while.end.1
while.body.0:
  %v22 = icmp sge i32 %arg2, 8
  br i1 %v22, label %partial.23, label %simd.tail.18
while.end.1:
  ret i32 0
partial.23:
  %v24 = ptrtoint ptr %arg0 to i64
  %v25 = ptrtoint ptr %arg1 to i64
  %v26 = icmp eq ptr %arg0, %arg1
  %v27 = icmp slt i64 %v24, %v25
  %v28 = sub i64 %v25, %v24
  %v29 = sub i64 %v24, %v25
  %v30 = select i1 %v27, i64 %v28, i64 %v29
  %v31 = icmp sge i64 %v30, 32
  %v32 = select i1 %v26, i1 true, i1 %v31
  br i1 %v32, label %partial.16, label %simd.tail.18
partial.16:
  %v19 = phi i32 [ 0, %partial.23 ], [ %v20, %partial.16 ]
  %v33 = getelementptr [64 x i32], ptr %arg1, i32 0, i32 %v19
  %v34 = getelementptr [64 x i32], ptr %arg0, i32 0, i32 %v19
  %v35 = load <8 x i32>, ptr %v34, align 4
  %v36 = mul <8 x i32> %v35, <i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2>
  store <8 x i32> %v36, ptr %v33, align 4
  %v20 = add i32 %v19, 8
  %v37 = sub i32 %arg2, %v20
  %v38 = icmp sge i32 %v37, 8
  br i1 %v38, label %partial.16, label %simd.tail.17
simd.tail.17:
  %v39 = icmp slt i32 %v20, %arg2
  %v46 = getelementptr i32, ptr %arg1, i32 %v20
  %v50 = getelementptr i32, ptr %arg0, i32 %v20
  br i1 %v39, label %simd.tail.18, label %while.end.1
simd.tail.18:
  %v42 = phi ptr [ %arg0, %partial.23 ], [ %arg0, %while.body.0 ], [ %v50, %simd.tail.17 ], [ %v51, %simd.tail.18 ]
  %v41 = phi ptr [ %arg1, %partial.23 ], [ %arg1, %while.body.0 ], [ %v46, %simd.tail.17 ], [ %v47, %simd.tail.18 ]
  %v43 = load i32, ptr %v42
  %v44 = mul i32 %v43, 2
  store i32 %v44, ptr %v41
  %v47 = getelementptr i32, ptr %v41, i32 1
  %v49 = icmp ne ptr %v47, %v48
  %v51 = getelementptr i32, ptr %v42, i32 1
  br i1 %v49, label %simd.tail.18, label %while.end.1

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
