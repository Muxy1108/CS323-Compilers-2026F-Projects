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
  %v53 = getelementptr i32, ptr %arg1, i32 %arg2
  br i1 %v4, label %while.body.0, label %while.end.1
while.body.0:
  %v24 = icmp sge i32 %arg2, 16
  br i1 %v24, label %partial.25, label %store.scalar.body.23
while.end.1:
  ret i32 0
partial.25:
  %v27 = ptrtoint ptr %arg0 to i64
  %v28 = ptrtoint ptr %arg1 to i64
  %v29 = icmp eq ptr %arg0, %arg1
  %v30 = icmp slt i64 %v27, %v28
  %v31 = sub i64 %v28, %v27
  %v32 = sub i64 %v27, %v28
  %v33 = select i1 %v30, i64 %v31, i64 %v32
  %v34 = icmp sge i64 %v33, 32
  %v35 = select i1 %v29, i1 true, i1 %v34
  br i1 %v35, label %partial.17, label %simd.tail.19
partial.17:
  %v20 = phi i32 [ 0, %partial.25 ], [ %v21, %partial.17 ]
  %v36 = getelementptr [4096 x i32], ptr %arg1, i32 0, i32 %v20
  %v37 = getelementptr [4096 x i32], ptr %arg0, i32 0, i32 %v20
  %v38 = load <8 x i32>, ptr %v37, align 4
  %v39 = mul <8 x i32> %v38, <i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3>
  %v40 = add <8 x i32> %v39, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>
  store <8 x i32> %v40, ptr %v36, align 4
  %v21 = add i32 %v20, 8
  %v41 = sub i32 %arg2, %v21
  %v42 = icmp sge i32 %v41, 8
  br i1 %v42, label %partial.17, label %simd.tail.18
simd.tail.18:
  %v43 = icmp slt i32 %v21, %arg2
  %v51 = getelementptr i32, ptr %arg1, i32 %v21
  %v55 = getelementptr i32, ptr %arg0, i32 %v21
  br i1 %v43, label %simd.tail.19, label %while.end.1
simd.tail.19:
  %v46 = phi ptr [ %arg0, %partial.25 ], [ %v55, %simd.tail.18 ], [ %v56, %simd.tail.19 ]
  %v45 = phi ptr [ %arg1, %partial.25 ], [ %v51, %simd.tail.18 ], [ %v52, %simd.tail.19 ]
  %v47 = load i32, ptr %v46
  %v48 = mul i32 %v47, 3
  %v49 = add i32 %v48, 1
  store i32 %v49, ptr %v45
  %v52 = getelementptr i32, ptr %v45, i32 1
  %v54 = icmp ne ptr %v52, %v53
  %v56 = getelementptr i32, ptr %v46, i32 1
  br i1 %v54, label %simd.tail.19, label %while.end.1
store.scalar.body.23:
  %v60 = phi i32 [ 0, %while.body.0 ], [ %v62, %store.scalar.pair.57 ]
  %v61 = add i32 %v60, 1
  %v63 = icmp slt i32 %v61, %arg2
  br i1 %v63, label %store.scalar.pair.57, label %store.scalar.epilogue.58
store.scalar.pair.57:
  %v64 = getelementptr [4096 x i32], ptr %arg1, i32 0, i32 %v60
  %v65 = getelementptr [4096 x i32], ptr %arg0, i32 0, i32 %v60
  %v66 = load i32, ptr %v65
  %v67 = mul i32 %v66, 3
  %v68 = add i32 %v67, 1
  store i32 %v68, ptr %v64
  %v69 = getelementptr [4096 x i32], ptr %arg1, i32 0, i32 %v61
  %v70 = getelementptr [4096 x i32], ptr %arg0, i32 0, i32 %v61
  %v71 = load i32, ptr %v70
  %v72 = mul i32 %v71, 3
  %v73 = add i32 %v72, 1
  store i32 %v73, ptr %v69
  %v62 = add i32 %v61, 1
  br label %store.scalar.body.23
store.scalar.epilogue.58:
  %v74 = icmp slt i32 %v60, %arg2
  br i1 %v74, label %store.scalar.single.59, label %while.end.1
store.scalar.single.59:
  %v75 = getelementptr [4096 x i32], ptr %arg1, i32 0, i32 %v60
  %v76 = getelementptr [4096 x i32], ptr %arg0, i32 0, i32 %v60
  %v77 = load i32, ptr %v76
  %v78 = mul i32 %v77, 3
  %v79 = add i32 %v78, 1
  store i32 %v79, ptr %v75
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
