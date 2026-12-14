declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

%struct.Pair = type { i32, i32 }
@spl.global.calls = global i32 zeroinitializer




define %struct.Pair @spl.fn.makePair(i32 %arg0) {
entry:
  %v1 = load i32, ptr @spl.global.calls
  %v2 = add i32 %v1, 1
  store i32 %v2, ptr @spl.global.calls
  %v6 = add i32 %arg0, 1
  %v12 = insertvalue %struct.Pair undef, i32 %v6, 0
  %v10 = mul i32 %arg0, %arg0
  %v13 = insertvalue %struct.Pair %v12, i32 %v10, 1
  ret %struct.Pair %v13

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v6 = icmp slt i32 0, %v1
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v17, %while.body.0 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v15, %while.body.0 ]
  %v9 = call %struct.Pair @spl.fn.makePair(i32 %merge1)
  %v10 = extractvalue %struct.Pair %v9, 0
  %v11 = add i32 %merge0, %v10
  %v13 = call %struct.Pair @spl.fn.makePair(i32 %merge1)
  %v14 = extractvalue %struct.Pair %v13, 1
  %v15 = add i32 %v11, %v14
  %v17 = add i32 %merge1, 1
  %v20 = icmp slt i32 %v17, %v1
  br i1 %v20, label %while.body.0, label %while.end.1
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %v15, %while.body.0 ]
  %v22 = call i32 @write(i32 %merge3)
  %v23 = load i32, ptr @spl.global.calls
  %v24 = call i32 @write(i32 %v23)
  ret i32 0

}
