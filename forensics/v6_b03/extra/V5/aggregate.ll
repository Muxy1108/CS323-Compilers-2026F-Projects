declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

%struct.Pair = type { i32, [2 x i32] }




define i32 @spl.fn.modify(ptr %arg0, i32 %arg1) {
entry:
  %v2 = icmp sgt i32 %arg1, 0
  br i1 %v2, label %if.then.0, label %if.end.1
if.then.0:
  %v3 = getelementptr [2 x i32], ptr %arg0, i32 0, i32 0
  %v4 = getelementptr [2 x i32], ptr %arg0, i32 0, i32 1
  %v5 = load i32, ptr %v4
  %v7 = add i32 %v5, %arg1
  store i32 %v7, ptr %v3
  br label %if.end.1
if.end.1:
  %v8 = getelementptr [2 x i32], ptr %arg0, i32 0, i32 0
  %v9 = load i32, ptr %v8
  ret i32 %v9

}

define i32 @main0() {
entry:
  %v2 = alloca %struct.Pair
  %v1 = call i32 @read()
  %v3 = getelementptr %struct.Pair, ptr %v2, i32 0, i32 0
  store i32 10, ptr %v3
  %v4 = getelementptr %struct.Pair, ptr %v2, i32 0, i32 1
  %v5 = getelementptr [2 x i32], ptr %v4, i32 0, i32 0
  store i32 20, ptr %v5
  %v7 = getelementptr [2 x i32], ptr %v4, i32 0, i32 1
  store i32 30, ptr %v7
  %v9 = load %struct.Pair, ptr %v2
  %v12 = getelementptr [2 x i32], ptr %v4, i32 0, i32 %v1
  %v14 = load i32, ptr %v3
  store i32 %v14, ptr %v12
  %v17 = call i32 @spl.fn.modify(ptr %v4, i32 %v1)
  %v18 = call i32 @write(i32 %v17)
  %v21 = load i32, ptr %v5
  %v22 = call i32 @write(i32 %v21)
  %v34 = extractvalue %struct.Pair %v9, 1, 0
  %v26 = call i32 @write(i32 %v34)
  %v35 = extractvalue %struct.Pair %v9, 1, 1
  %v30 = call i32 @write(i32 %v35)
  %v32 = load i32, ptr %v3
  %v33 = call i32 @write(i32 %v32)
  ret i32 0

}
