declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)





define i32 @spl.fn.transform(ptr %arg0, ptr %arg1, i32 %arg2) {
entry:
  %v4 = icmp slt i32 0, %arg2
  %v50 = getelementptr i32, ptr %arg1, i32 %arg2
  br i1 %v4, label %while.body.0, label %while.end.1
while.body.0:
  %v23 = icmp sge i32 %arg2, 16
  br i1 %v23, label %partial.24, label %store.scalar.body.22
while.end.1:
  ret i32 0
partial.24:
  %v26 = ptrtoint ptr %arg0 to i64
  %v27 = ptrtoint ptr %arg1 to i64
  %v28 = icmp eq ptr %arg0, %arg1
  %v29 = icmp slt i64 %v26, %v27
  %v30 = sub i64 %v27, %v26
  %v31 = sub i64 %v26, %v27
  %v32 = select i1 %v29, i64 %v30, i64 %v31
  %v33 = icmp sge i64 %v32, 32
  %v34 = select i1 %v28, i1 true, i1 %v33
  br i1 %v34, label %partial.16, label %simd.tail.18
partial.16:
  %v19 = phi i32 [ 0, %partial.24 ], [ %v20, %partial.16 ]
  %v35 = getelementptr [64 x i32], ptr %arg1, i32 0, i32 %v19
  %v36 = getelementptr [64 x i32], ptr %arg0, i32 0, i32 %v19
  %v37 = load <8 x i32>, ptr %v36, align 4
  %v38 = mul <8 x i32> %v37, <i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2, i32 2>
  store <8 x i32> %v38, ptr %v35, align 4
  %v20 = add i32 %v19, 8
  %v39 = sub i32 %arg2, %v20
  %v40 = icmp sge i32 %v39, 8
  br i1 %v40, label %partial.16, label %simd.tail.17
simd.tail.17:
  %v41 = icmp slt i32 %v20, %arg2
  %v48 = getelementptr i32, ptr %arg1, i32 %v20
  %v52 = getelementptr i32, ptr %arg0, i32 %v20
  br i1 %v41, label %simd.tail.18, label %while.end.1
simd.tail.18:
  %v44 = phi ptr [ %arg0, %partial.24 ], [ %v52, %simd.tail.17 ], [ %v53, %simd.tail.18 ]
  %v43 = phi ptr [ %arg1, %partial.24 ], [ %v48, %simd.tail.17 ], [ %v49, %simd.tail.18 ]
  %v45 = load i32, ptr %v44
  %v46 = mul i32 %v45, 2
  store i32 %v46, ptr %v43
  %v49 = getelementptr i32, ptr %v43, i32 1
  %v51 = icmp ne ptr %v49, %v50
  %v53 = getelementptr i32, ptr %v44, i32 1
  br i1 %v51, label %simd.tail.18, label %while.end.1
store.scalar.body.22:
  %v57 = phi i32 [ 0, %while.body.0 ], [ %v59, %store.scalar.pair.54 ]
  %v58 = add i32 %v57, 1
  %v60 = icmp slt i32 %v58, %arg2
  br i1 %v60, label %store.scalar.pair.54, label %store.scalar.epilogue.55
store.scalar.pair.54:
  %v61 = getelementptr [64 x i32], ptr %arg1, i32 0, i32 %v57
  %v62 = getelementptr [64 x i32], ptr %arg0, i32 0, i32 %v57
  %v63 = load i32, ptr %v62
  %v64 = mul i32 %v63, 2
  store i32 %v64, ptr %v61
  %v65 = getelementptr [64 x i32], ptr %arg1, i32 0, i32 %v58
  %v66 = getelementptr [64 x i32], ptr %arg0, i32 0, i32 %v58
  %v67 = load i32, ptr %v66
  %v68 = mul i32 %v67, 2
  store i32 %v68, ptr %v65
  %v59 = add i32 %v58, 1
  br label %store.scalar.body.22
store.scalar.epilogue.55:
  %v69 = icmp slt i32 %v57, %arg2
  br i1 %v69, label %store.scalar.single.56, label %while.end.1
store.scalar.single.56:
  %v70 = getelementptr [64 x i32], ptr %arg1, i32 0, i32 %v57
  %v71 = getelementptr [64 x i32], ptr %arg0, i32 0, i32 %v57
  %v72 = load i32, ptr %v71
  %v73 = mul i32 %v72, 2
  store i32 %v73, ptr %v70
  br label %while.end.1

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
