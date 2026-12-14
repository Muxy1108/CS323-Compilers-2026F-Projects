declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.a = global [2 x i32] zeroinitializer


define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v5 = icmp slt i32 0, %v1
  %v6 = getelementptr [2 x i32], ptr @spl.global.a, i32 0, i32 0
  %v18 = getelementptr [2 x i32], ptr @spl.global.a, i32 0, i32 1
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v8, %while.body.0 ]
  %v8 = add i32 %merge0, 1
  store i32 %v8, ptr %v6
  %v11 = add i32 %merge0, 2
  store i32 %v11, ptr %v6
  %v14 = add i32 %merge0, 3
  store i32 %v14, ptr %v6
  %v17 = add i32 %merge0, 4
  store i32 %v17, ptr %v6
  %v20 = add i32 %merge0, 5
  store i32 %v20, ptr %v18
  %v23 = add i32 %merge0, 6
  store i32 %v23, ptr %v18
  %v26 = add i32 %merge0, 7
  store i32 %v26, ptr %v18
  %v29 = add i32 %merge0, 8
  store i32 %v29, ptr %v18
  %v34 = icmp slt i32 %v8, %v1
  br i1 %v34, label %while.body.0, label %while.end.1
while.end.1:
  %v36 = load i32, ptr %v6
  %v37 = call i32 @write(i32 %v36)
  %v39 = load i32, ptr %v18
  %v40 = call i32 @write(i32 %v39)
  ret i32 0

}
