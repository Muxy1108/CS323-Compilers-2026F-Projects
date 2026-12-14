declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

%struct.Pair = type { i32, i32 }


define i32 @main0() {
entry:
  %v4 = alloca %struct.Pair
  %v1 = call i32 @read()
  %v5 = getelementptr %struct.Pair, ptr %v4, i32 0, i32 0
  store i32 0, ptr %v5
  %v6 = getelementptr %struct.Pair, ptr %v4, i32 0, i32 1
  store i32 1, ptr %v6
  %v9 = icmp slt i32 0, %v1
  br i1 %v9, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v26, %while.body.0 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v24, %while.body.0 ]
  %v12 = load i32, ptr %v5
  %v13 = add i32 %v12, 1
  store i32 %v13, ptr %v5
  %v16 = load i32, ptr %v6
  %v17 = add i32 %v16, 2
  store i32 %v17, ptr %v6
  %v20 = load i32, ptr %v5
  %v21 = add i32 %merge0, %v20
  %v23 = load i32, ptr %v6
  %v24 = add i32 %v21, %v23
  %v26 = add i32 %merge1, 1
  %v29 = icmp slt i32 %v26, %v1
  br i1 %v29, label %while.body.0, label %while.end.1
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %v24, %while.body.0 ]
  %v31 = call i32 @write(i32 %merge3)
  %v33 = load i32, ptr %v5
  %v34 = call i32 @write(i32 %v33)
  %v36 = load i32, ptr %v6
  %v37 = call i32 @write(i32 %v36)
  ret i32 0

}
