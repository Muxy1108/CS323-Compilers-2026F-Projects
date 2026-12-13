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
