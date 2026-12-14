declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

%struct.Pair = type { i32, i32 }
@spl.global.pair = global %struct.Pair zeroinitializer
@spl.global.data = global [4 x i32] zeroinitializer


define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v4 = getelementptr %struct.Pair, ptr @spl.global.pair, i32 0, i32 0
  store i32 3, ptr %v4
  %v5 = getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 0
  store i32 5, ptr %v5
  %v8 = icmp slt i32 0, %v1
  %v9 = getelementptr %struct.Pair, ptr @spl.global.pair, i32 0, i32 1
  %v13 = getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 1
  br i1 %v8, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v31, %while.body.0 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v29, %while.body.0 ]
  %v11 = load i32, ptr %v9
  %v12 = add i32 %v11, 1
  store i32 %v12, ptr %v9
  %v15 = load i32, ptr %v13
  %v16 = add i32 %v15, 1
  store i32 %v16, ptr %v13
  %v19 = load i32, ptr %v4
  %v20 = add i32 %merge0, %v19
  %v22 = load i32, ptr %v5
  %v23 = add i32 %v20, %v22
  %v25 = load i32, ptr %v9
  %v26 = add i32 %v23, %v25
  %v28 = load i32, ptr %v13
  %v29 = add i32 %v26, %v28
  %v31 = add i32 %merge1, 1
  %v34 = icmp slt i32 %v31, %v1
  br i1 %v34, label %while.body.0, label %while.end.1
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %v29, %while.body.0 ]
  %v36 = call i32 @write(i32 %merge3)
  ret i32 0

}
