declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

%struct.Pair = type { i32, i32 }


define i32 @main0() {
entry:
  %v3 = call i32 @read()
  %v6 = icmp slt i32 0, %v3
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v35, %while.body.0 ]
  %merge1 = phi i32 [ 0, %entry ], [ %v33, %while.body.0 ]
  %v7 = call ptr @llvm.stacksave.p0()
  %v8 = alloca [1024 x i32]
  %v9 = alloca %struct.Pair
  %v10 = getelementptr %struct.Pair, ptr %v9, i32 0, i32 0
  store i32 %merge0, ptr %v10
  %v12 = getelementptr %struct.Pair, ptr %v9, i32 0, i32 1
  store i32 %merge1, ptr %v12
  %v15 = ashr i32 %merge0, 31
  %v16 = and i32 %v15, 1023
  %v17 = add i32 %merge0, %v16
  %v18 = and i32 %v17, -1024
  %v19 = sub i32 %merge0, %v18
  %v20 = getelementptr [1024 x i32], ptr %v8, i32 0, i32 %v19
  %v22 = load i32, ptr %v10
  %v24 = load i32, ptr %v12
  %v25 = add i32 %v22, %v24
  store i32 %v25, ptr %v20
  %v33 = load i32, ptr %v20
  %v35 = add i32 %merge0, 1
  call void @llvm.stackrestore.p0(ptr %v7)
  %v38 = icmp slt i32 %v35, %v3
  br i1 %v38, label %while.body.0, label %while.end.1
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %v33, %while.body.0 ]
  %v40 = call i32 @write(i32 %merge3)
  ret i32 0

}
