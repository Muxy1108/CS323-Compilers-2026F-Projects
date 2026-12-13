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
  %v33 = icmp eq ptr %arg0, %arg1
  br i1 %v4, label %while.body.0, label %while.end.1
while.body.0:
  %v20 = phi i32 [ 0, %entry ], [ %v21, %partial.17 ]
  %v22 = sub i32 %arg2, %v20
  %v23 = icmp sge i32 %v22, 8
  %v24 = ptrtoint ptr %arg0 to i64
  %v25 = and i64 %v24, 15
  %v26 = icmp eq i64 %v25, 0
  %v27 = ptrtoint ptr %arg1 to i64
  %v28 = and i64 %v27, 15
  %v29 = icmp eq i64 %v28, 0
  %v30 = and i1 %v26, %v29
  %v31 = ptrtoint ptr %arg0 to i64
  %v32 = ptrtoint ptr %arg1 to i64
  %v34 = icmp slt i64 %v31, %v32
  %v35 = sub i64 %v32, %v31
  %v36 = sub i64 %v31, %v32
  %v37 = select i1 %v34, i64 %v35, i64 %v36
  %v38 = icmp sge i64 %v37, 32
  %v39 = select i1 %v33, i1 true, i1 %v38
  %v40 = and i1 %v30, %v39
  %v41 = and i1 %v23, %v40
  br i1 %v41, label %partial.17, label %partial.18
while.end.1:
  ret i32 0
partial.17:
  %v42 = getelementptr [4096 x i32], ptr %arg1, i32 0, i32 %v20
  %v43 = getelementptr [4096 x i32], ptr %arg0, i32 0, i32 %v20
  %v44 = load <8 x i32>, ptr %v43, align 16
  %v45 = mul <8 x i32> %v44, <i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3>
  %v46 = add <8 x i32> %v45, <i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1>
  store <8 x i32> %v46, ptr %v42, align 16
  %v21 = add i32 %v20, 8
  br label %while.body.0
partial.18:
  %v47 = phi i32 [ %v20, %while.body.0 ], [ %v55, %partial.19 ]
  %v49 = icmp slt i32 %v47, %arg2
  br i1 %v49, label %partial.19, label %while.end.1
partial.19:
  %v50 = getelementptr [4096 x i32], ptr %arg1, i32 0, i32 %v47
  %v51 = getelementptr [4096 x i32], ptr %arg0, i32 0, i32 %v47
  %v52 = load i32, ptr %v51
  %v53 = mul i32 %v52, 3
  %v54 = add i32 %v53, 1
  store i32 %v54, ptr %v50
  %v55 = add i32 %v47, 1
  br label %partial.18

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
