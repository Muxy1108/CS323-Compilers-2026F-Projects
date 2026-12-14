declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

%struct.Cell = type { i32, i32 }
@spl.global.g = global [16 x i32] zeroinitializer
@spl.global.h = global [16 x i32] zeroinitializer






define i32 @spl.fn.touch(ptr %arg0, i32 %arg1, i32 %arg2) {
entry:
  %v3 = lshr i32 %arg2, 31
  %v4 = add i32 %arg2, %v3
  %v5 = and i32 %v4, -2
  %v6 = sub i32 %arg2, %v5
  %v7 = icmp eq i32 %v6, 0
  br i1 %v7, label %if.then.0, label %if.else.2
if.then.0:
  %v9 = getelementptr [16 x i32], ptr %arg0, i32 0, i32 %arg1
  store i32 %arg2, ptr %v9
  br label %if.end.1
if.else.2:
  %v11 = getelementptr [16 x i32], ptr %arg0, i32 0, i32 0
  store i32 %arg2, ptr %v11
  br label %if.end.1
if.end.1:
  %v13 = getelementptr [16 x i32], ptr %arg0, i32 0, i32 0
  %v14 = load i32, ptr %v13
  ret i32 %v14

}

define i32 @spl.fn.run(ptr %arg0, ptr %arg1, i32 %arg2, i32 %arg3) {
entry:
  %v2 = alloca i32
  %v3 = alloca i32
  store i32 0, ptr %v2
  store i32 %arg3, ptr %v3
  %v7 = icmp slt i32 0, %arg2
  %v62 = getelementptr [16 x i32], ptr @spl.global.g, i32 0, i32 1
  %v97 = getelementptr [16 x i32], ptr @spl.global.h, i32 0, i32 0
  br i1 %v7, label %while.body.0, label %while.end.1
while.body.0:
  %v8 = call ptr @llvm.stacksave.p0()
  %v9 = alloca %struct.Cell
  %v11 = load i32, ptr %v2
  %v12 = ashr i32 %v11, 31
  %v13 = and i32 %v12, 15
  %v14 = add i32 %v11, %v13
  %v15 = and i32 %v14, -16
  %v16 = sub i32 %v11, %v15
  %v20 = add i32 %v11, %arg3
  %v21 = ashr i32 %v20, 31
  %v22 = and i32 %v21, 15
  %v23 = add i32 %v20, %v22
  %v24 = and i32 %v23, -16
  %v25 = sub i32 %v20, %v24
  %v26 = getelementptr %struct.Cell, ptr %v9, i32 0, i32 0
  %v27 = load i32, ptr %v3
  %v28 = add i32 %v27, 1
  store i32 %v28, ptr %v26
  %v29 = getelementptr %struct.Cell, ptr %v9, i32 0, i32 1
  %v31 = add i32 %v27, 2
  store i32 %v31, ptr %v29
  %v33 = getelementptr [16 x i32], ptr %arg0, i32 0, i32 %v16
  %v35 = load i32, ptr %v26
  store i32 %v35, ptr %v33
  %v37 = sext i32 %v11 to i64
  %v38 = mul i64 %v37, 2863311531
  %v39 = ashr i64 %v38, 33
  %v40 = trunc i64 %v39 to i32
  %v42 = sub i32 %v40, %v12
  %v43 = mul i32 %v42, 3
  %v44 = sub i32 %v11, %v43
  %v45 = icmp eq i32 %v44, 0
  br i1 %v45, label %if.then.2, label %if.else.4
if.then.2:
  %v47 = getelementptr [16 x i32], ptr %arg1, i32 0, i32 %v25
  %v49 = load i32, ptr %v29
  store i32 %v49, ptr %v47
  br label %if.end.3
if.else.4:
  %v51 = getelementptr [16 x i32], ptr %arg1, i32 0, i32 %v16
  %v52 = load i32, ptr %v2
  store i32 %v52, ptr %v51
  br label %if.end.3
if.end.3:
  %v55 = load i32, ptr %v33
  %v57 = getelementptr [16 x i32], ptr %arg1, i32 0, i32 %v25
  %v58 = load i32, ptr %v57
  %v59 = add i32 %v55, %v58
  %v60 = load i32, ptr %v3
  %v61 = add i32 %v59, %v60
  store i32 %v61, ptr %v3
  %v63 = load i32, ptr %v2
  store i32 %v63, ptr %v62
  %v65 = lshr i32 %v63, 31
  %v66 = add i32 %v63, %v65
  %v67 = and i32 %v66, -2
  %v68 = sub i32 %v63, %v67
  %v69 = icmp eq i32 %v68, 0
  br i1 %v69, label %if.then.5, label %if.else.7
if.then.5:
  %v71 = load i32, ptr %v3
  store i32 %v71, ptr %v97
  br label %if.end.6
if.else.7:
  %v73 = load i32, ptr %v3
  %v74 = add i32 %v73, 3
  store i32 %v74, ptr %v97
  br label %if.end.6
if.end.6:
  %v76 = load i32, ptr %v3
  %v77 = mul i32 %v76, 3
  store i32 %v77, ptr %v62
  %v80 = load i32, ptr %v2
  store i32 %v80, ptr %v33
  %v84 = add i32 %v80, 1
  store i32 %v84, ptr %v33
  %v88 = call i32 @spl.fn.touch(ptr %arg1, i32 %v25, i32 %v76)
  %v89 = add i32 %v76, %v88
  %v92 = load i32, ptr %v33
  %v93 = add i32 %v89, %v92
  %v95 = load i32, ptr %v62
  %v96 = add i32 %v93, %v95
  %v98 = load i32, ptr %v97
  %v99 = add i32 %v96, %v98
  store i32 %v99, ptr %v3
  store i32 %v84, ptr %v2
  call void @llvm.stackrestore.p0(ptr %v8)
  %v104 = icmp slt i32 %v84, %arg2
  br i1 %v104, label %while.body.0, label %while.end.1
while.end.1:
  %v105 = load i32, ptr %v3
  ret i32 %v105

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v6 = call i32 @spl.fn.run(ptr @spl.global.g, ptr @spl.global.g, i32 %v1, i32 %v3)
  %v7 = call i32 @write(i32 %v6)
  %v10 = call i32 @spl.fn.run(ptr @spl.global.g, ptr @spl.global.h, i32 %v1, i32 %v3)
  %v11 = call i32 @write(i32 %v10)
  %v14 = call i32 @spl.fn.run(ptr @spl.global.h, ptr @spl.global.g, i32 %v1, i32 %v3)
  %v15 = call i32 @write(i32 %v14)
  ret i32 0

}
