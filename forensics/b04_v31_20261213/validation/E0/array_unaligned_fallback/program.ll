declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)





define i32 @spl.fn.copy_values(ptr %arg0, ptr %arg1, i32 %arg2) {
entry:
  %v4 = icmp slt i32 0, %arg2
  %v51 = getelementptr i32, ptr %arg1, i32 %arg2
  br i1 %v4, label %while.body.0, label %while.end.1
while.body.0:
  %v23 = icmp sge i32 %arg2, 8
  br i1 %v23, label %partial.24, label %simd.tail.19
while.end.1:
  ret i32 0
partial.24:
  %v25 = ptrtoint ptr %arg0 to i64
  %v26 = ptrtoint ptr %arg1 to i64
  %v27 = icmp eq ptr %arg0, %arg1
  %v28 = icmp slt i64 %v25, %v26
  %v29 = sub i64 %v26, %v25
  %v30 = sub i64 %v25, %v26
  %v31 = select i1 %v28, i64 %v29, i64 %v30
  %v32 = icmp sge i64 %v31, 32
  %v33 = select i1 %v27, i1 true, i1 %v32
  br i1 %v33, label %partial.17, label %simd.tail.19
partial.17:
  %v20 = phi i32 [ 0, %partial.24 ], [ %v21, %partial.17 ]
  %v34 = getelementptr [64 x i32], ptr %arg1, i32 0, i32 %v20
  %v35 = getelementptr [64 x i32], ptr %arg0, i32 0, i32 %v20
  %v36 = load <8 x i32>, ptr %v35, align 4
  %v37 = mul <8 x i32> %v36, <i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3>
  %v38 = add <8 x i32> %v37, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>
  store <8 x i32> %v38, ptr %v34, align 4
  %v21 = add i32 %v20, 8
  %v39 = sub i32 %arg2, %v21
  %v40 = icmp sge i32 %v39, 8
  br i1 %v40, label %partial.17, label %simd.tail.18
simd.tail.18:
  %v41 = icmp slt i32 %v21, %arg2
  %v49 = getelementptr i32, ptr %arg1, i32 %v21
  %v53 = getelementptr i32, ptr %arg0, i32 %v21
  br i1 %v41, label %simd.tail.19, label %while.end.1
simd.tail.19:
  %v44 = phi ptr [ %arg0, %partial.24 ], [ %arg0, %while.body.0 ], [ %v53, %simd.tail.18 ], [ %v54, %simd.tail.19 ]
  %v43 = phi ptr [ %arg1, %partial.24 ], [ %arg1, %while.body.0 ], [ %v49, %simd.tail.18 ], [ %v50, %simd.tail.19 ]
  %v45 = load i32, ptr %v44
  %v46 = mul i32 %v45, 3
  %v47 = add i32 %v46, 1
  store i32 %v47, ptr %v43
  %v50 = getelementptr i32, ptr %v43, i32 1
  %v52 = icmp ne ptr %v50, %v51
  %v54 = getelementptr i32, ptr %v44, i32 1
  br i1 %v52, label %simd.tail.19, label %while.end.1

}

define i32 @main0() {
entry:
  %v2 = alloca [64 x i32]
  %v3 = alloca [64 x i32]
  %v1 = call i32 @read()
  %v29 = getelementptr [64 x i32], ptr %v2, i32 0, i32 0
  %v32 = getelementptr i32, ptr %v29, i32 64
  %v34 = getelementptr [64 x i32], ptr %v3, i32 0, i32 0
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v14, %while.body.0 ]
  %v30 = phi ptr [ %v29, %entry ], [ %v31, %while.body.0 ]
  %v35 = phi ptr [ %v34, %entry ], [ %v36, %while.body.0 ]
  %v10 = add i32 %merge0, 7
  store i32 %v10, ptr %v30
  store i32 -1, ptr %v35
  %v14 = add i32 %merge0, 1
  %v31 = getelementptr i32, ptr %v30, i64 1
  %v33 = icmp ne ptr %v31, %v32
  %v36 = getelementptr i32, ptr %v35, i64 1
  br i1 %v33, label %while.body.0, label %while.end.1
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
