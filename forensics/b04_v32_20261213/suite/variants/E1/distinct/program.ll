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
  %v34 = getelementptr [4096 x i32], ptr %arg1, i32 0, i32 %v20
  %v35 = getelementptr [4096 x i32], ptr %arg0, i32 0, i32 %v20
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
