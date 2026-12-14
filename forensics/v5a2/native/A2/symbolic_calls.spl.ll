declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

%struct.P = type { i32, i32 }
@spl.global.a = global [512 x %struct.P] zeroinitializer
@spl.global.b = global [512 x %struct.P] zeroinitializer
@spl.global.g = global [513 x i32] zeroinitializer








define %struct.P @spl.fn.pair(i32 %arg0, i32 %arg1) {
entry:
  %v8 = insertvalue %struct.P undef, i32 %arg0, 0
  %v9 = insertvalue %struct.P %v8, i32 %arg1, 1
  ret %struct.P %v9

}

define i32 @spl.fn.mutate(ptr %arg0, i32 %arg1, i32 %arg2) {
entry:
  %v3 = getelementptr [512 x i32], ptr %arg0, i32 0, i32 %arg1
  store i32 %arg2, ptr %v3
  ret i32 %arg2

}

define i32 @spl.fn.worker(ptr %arg0, ptr %arg1, i32 %arg2, i32 %arg3) {
entry:
  %v2 = alloca i32
  store i32 0, ptr %v2
  %v6 = icmp slt i32 0, %arg2
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  %merge20 = phi i32 [ 0, %entry ], [ %v76, %if.end.3 ]
  %v8 = load i32, ptr %v2
  %v9 = mul i32 %v8, 13
  %v10 = sext i32 %v9 to i64
  %v11 = mul i64 %v10, 2151686161
  %v12 = ashr i64 %v11, 40
  %v13 = trunc i64 %v12 to i32
  %v14 = ashr i32 %v9, 31
  %v15 = sub i32 %v13, %v14
  %v16 = mul i32 %v15, 511
  %v17 = sub i32 %v9, %v16
  %v20 = add i32 %v17, 7
  %v21 = sext i32 %v20 to i64
  %v22 = mul i64 %v21, 2151686161
  %v23 = ashr i64 %v22, 40
  %v24 = trunc i64 %v23 to i32
  %v25 = ashr i32 %v20, 31
  %v26 = sub i32 %v24, %v25
  %v27 = mul i32 %v26, 511
  %v28 = sub i32 %v20, %v27
  %v30 = getelementptr [512 x i32], ptr %arg0, i32 0, i32 %v17
  %v33 = add i32 %v8, %arg3
  store i32 %v33, ptr %v30
  %v35 = lshr i32 %v8, 31
  %v36 = add i32 %v8, %v35
  %v37 = and i32 %v36, -2
  %v38 = sub i32 %v8, %v37
  %v39 = icmp eq i32 %v38, 0
  br i1 %v39, label %if.then.2, label %if.else.4
if.then.2:
  %v41 = getelementptr [512 x i32], ptr %arg0, i32 0, i32 %v28
  %v42 = load i32, ptr %v2
  %v44 = sub i32 %v42, %arg3
  store i32 %v44, ptr %v41
  br label %if.end.3
if.else.4:
  %v46 = getelementptr [512 x i32], ptr %arg0, i32 0, i32 %v28
  %v47 = load i32, ptr %v2
  %v49 = mul i32 %arg3, 2
  %v50 = add i32 %v47, %v49
  store i32 %v50, ptr %v46
  br label %if.end.3
if.end.3:
  %v52 = getelementptr [512 x i32], ptr %arg1, i32 0, i32 %v28
  %v55 = load i32, ptr %v30
  %v57 = getelementptr [512 x i32], ptr %arg0, i32 0, i32 %v28
  %v58 = load i32, ptr %v57
  %v59 = add i32 %v55, %v58
  store i32 %v59, ptr %v52
  %v63 = load i32, ptr %v30
  %v64 = add i32 %merge20, %v63
  %v67 = load i32, ptr %v52
  %v68 = add i32 %v64, %v67
  store i32 %v68, ptr %v30
  %v75 = load i32, ptr %v30
  %v76 = add i32 %v68, %v75
  %v77 = load i32, ptr %v2
  %v78 = add i32 %v77, 1
  store i32 %v78, ptr %v2
  %v81 = icmp slt i32 %v78, %arg2
  br i1 %v81, label %while.body.0, label %while.end.1
while.end.1:
  %merge13 = phi i32 [ 0, %entry ], [ %v76, %if.end.3 ]
  ret i32 %merge13

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v8 = icmp slt i32 0, %v1
  br i1 %v8, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v44, %while.body.0 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v23, %while.body.0 ]
  %v11 = sext i32 %merge0 to i64
  %v12 = mul i64 %v11, 2151686161
  %v13 = ashr i64 %v12, 40
  %v14 = trunc i64 %v13 to i32
  %v15 = ashr i32 %merge0, 31
  %v16 = sub i32 %v14, %v15
  %v17 = mul i32 %v16, 511
  %v18 = sub i32 %merge0, %v17
  %v20 = getelementptr [512 x %struct.P], ptr @spl.global.a, i32 0, i32 %v18
  %v23 = add i32 %merge0, 1
  %v71 = insertvalue %struct.P undef, i32 %merge0, 0
  %v72 = insertvalue %struct.P %v71, i32 %v23, 1
  store %struct.P %v72, ptr %v20
  %v26 = getelementptr [512 x %struct.P], ptr @spl.global.b, i32 0, i32 %v18
  %v29 = getelementptr %struct.P, ptr %v20, i32 0, i32 0
  %v30 = load i32, ptr %v29
  %v32 = mul i32 %merge0, 3
  %v74 = insertvalue %struct.P undef, i32 %v30, 0
  %v75 = insertvalue %struct.P %v74, i32 %v32, 1
  store %struct.P %v75, ptr %v26
  %v37 = getelementptr %struct.P, ptr %v26, i32 0, i32 0
  %v38 = load i32, ptr %v37
  %v39 = add i32 %merge1, %v38
  %v42 = getelementptr %struct.P, ptr %v20, i32 0, i32 1
  %v43 = load i32, ptr %v42
  %v44 = add i32 %v39, %v43
  %v49 = icmp slt i32 %v23, %v1
  br i1 %v49, label %while.body.0, label %while.end.1
while.end.1:
  %merge11 = phi i32 [ 0, %entry ], [ %v44, %while.body.0 ]
  %v51 = icmp eq i32 %v3, 0
  br i1 %v51, label %if.then.2, label %if.else.4
if.then.2:
  %v55 = call i32 @spl.fn.worker(ptr @spl.global.g, ptr @spl.global.g, i32 %v1, i32 %merge11)
  %v56 = add i32 %merge11, %v55
  br label %if.end.3
if.else.4:
  %v58 = getelementptr [513 x i32], ptr @spl.global.g, i32 0, i32 1
  %v61 = call i32 @spl.fn.worker(ptr @spl.global.g, ptr %v58, i32 %v1, i32 %merge11)
  %v62 = add i32 %merge11, %v61
  br label %if.end.3
if.end.3:
  %merge8 = phi i32 [ %v56, %if.then.2 ], [ %v62, %if.else.4 ]
  %v64 = call i32 @write(i32 %merge8)
  %v65 = getelementptr [513 x i32], ptr @spl.global.g, i32 0, i32 0
  %v66 = load i32, ptr %v65
  %v67 = call i32 @write(i32 %v66)
  %v68 = getelementptr [513 x i32], ptr @spl.global.g, i32 0, i32 511
  %v69 = load i32, ptr %v68
  %v70 = call i32 @write(i32 %v69)
  ret i32 0

}
