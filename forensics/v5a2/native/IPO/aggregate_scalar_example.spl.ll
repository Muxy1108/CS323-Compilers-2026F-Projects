declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

%struct.Pair = type { i32, i32 }




define %struct.Pair @spl.fn.pick(i32 %arg0) {
entry:
  %v1 = alloca %struct.Pair
  %v2 = getelementptr %struct.Pair, ptr %v1, i32 0, i32 1
  store i32 8, ptr %v2
  %v4 = icmp ne i32 %arg0, 0
  br i1 %v4, label %if.then.0, label %if.else.2
if.then.0:
  %v5 = getelementptr %struct.Pair, ptr %v1, i32 0, i32 0
  store i32 1, ptr %v5
  br label %if.end.1
if.else.2:
  %v6 = getelementptr %struct.Pair, ptr %v1, i32 0, i32 0
  store i32 2, ptr %v6
  br label %if.end.1
if.end.1:
  %v7 = load %struct.Pair, ptr %v1
  ret %struct.Pair %v7

}

define i32 @main0() {
entry:
  %v2 = alloca i32
  %v3 = alloca [2 x [2 x i32]]
  %v50 = alloca %struct.Pair
  %v1 = call i32 @read()
  store i32 0, ptr %v2
  %v5 = icmp sgt i32 %v1, 0
  br i1 %v5, label %if.then.0, label %if.else.2
if.then.0:
  %v6 = getelementptr [2 x [2 x i32]], ptr %v3, i32 0, i32 1
  %v7 = getelementptr [2 x i32], ptr %v6, i32 0, i32 1
  store i32 4, ptr %v7
  br label %if.end.1
if.else.2:
  %v8 = getelementptr [2 x [2 x i32]], ptr %v3, i32 0, i32 1
  %v9 = getelementptr [2 x i32], ptr %v8, i32 0, i32 1
  store i32 7, ptr %v9
  br label %if.end.1
if.end.1:
  %v10 = load i32, ptr %v2
  %v12 = icmp slt i32 %v10, %v1
  %v29 = getelementptr [2 x [2 x i32]], ptr %v3, i32 0, i32 1
  %v30 = getelementptr [2 x i32], ptr %v29, i32 0, i32 1
  br i1 %v12, label %while.body.3, label %while.end.4
while.body.3:
  %v13 = call ptr @llvm.stacksave.p0()
  %v14 = alloca %struct.Pair
  %v15 = alloca [2 x i32]
  %v16 = load i32, ptr %v2
  %v17 = lshr i32 %v16, 31
  %v18 = add i32 %v16, %v17
  %v19 = and i32 %v18, -2
  %v20 = sub i32 %v16, %v19
  %v21 = icmp ne i32 %v20, 0
  br i1 %v21, label %if.then.5, label %if.else.7
if.then.5:
  %v22 = getelementptr %struct.Pair, ptr %v14, i32 0, i32 0
  %v23 = load i32, ptr %v2
  %v24 = add i32 %v23, 2
  store i32 %v24, ptr %v22
  br label %if.end.6
if.else.7:
  %v25 = getelementptr %struct.Pair, ptr %v14, i32 0, i32 0
  %v26 = load i32, ptr %v2
  %v27 = add i32 %v26, 1
  store i32 %v27, ptr %v25
  br label %if.end.6
if.end.6:
  %v28 = getelementptr %struct.Pair, ptr %v14, i32 0, i32 1
  %v31 = load i32, ptr %v30
  store i32 %v31, ptr %v28
  %v32 = getelementptr [2 x i32], ptr %v15, i32 0, i32 0
  %v33 = getelementptr %struct.Pair, ptr %v14, i32 0, i32 0
  %v34 = load i32, ptr %v33
  store i32 %v34, ptr %v32
  %v35 = getelementptr [2 x i32], ptr %v15, i32 0, i32 1
  %v37 = load i32, ptr %v28
  store i32 %v37, ptr %v35
  %v41 = load i32, ptr %v32
  %v43 = load i32, ptr %v35
  %v44 = add i32 %v41, %v43
  store i32 %v44, ptr %v30
  %v45 = load i32, ptr %v2
  %v46 = add i32 %v45, 1
  store i32 %v46, ptr %v2
  call void @llvm.stackrestore.p0(ptr %v13)
  %v49 = icmp slt i32 %v46, %v1
  br i1 %v49, label %while.body.3, label %while.end.4
while.end.4:
  %v53 = zext i1 %v5 to i32
  %v54 = call %struct.Pair @spl.fn.pick(i32 %v53)
  store %struct.Pair %v54, ptr %v50
  %v57 = load i32, ptr %v30
  %v58 = call i32 @write(i32 %v57)
  %v59 = getelementptr %struct.Pair, ptr %v50, i32 0, i32 0
  %v60 = load i32, ptr %v59
  %v61 = getelementptr %struct.Pair, ptr %v50, i32 0, i32 1
  %v62 = load i32, ptr %v61
  %v63 = add i32 %v60, %v62
  %v64 = call i32 @write(i32 %v63)
  ret i32 0

}
