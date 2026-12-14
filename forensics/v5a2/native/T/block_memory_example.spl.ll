declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.data = global [4 x i32] zeroinitializer




define i32 @spl.fn.mutate(ptr %arg0, ptr %arg1) {
entry:
  %v1 = getelementptr [4 x i32], ptr %arg0, i32 0, i32 0
  %v2 = load i32, ptr %v1
  %v3 = getelementptr [4 x i32], ptr %arg1, i32 0, i32 0
  %v5 = add i32 %v2, 7
  store i32 %v5, ptr %v3
  %v7 = load i32, ptr %v1
  ret i32 %v7

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v4 = getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 0
  store i32 5, ptr %v4
  %v7 = icmp slt i32 0, %v1
  %v11 = getelementptr [4 x i32], ptr @spl.global.data, i32 0, i32 1
  br i1 %v7, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v29, %while.body.0 ]
  %merge1 = phi i32 [ 0, %entry ], [ %v27, %while.body.0 ]
  %v10 = load i32, ptr %v4
  %v13 = add i32 %merge0, 2
  store i32 %v13, ptr %v11
  %v16 = load i32, ptr %v4
  %v19 = add i32 %merge1, %v10
  %v21 = add i32 %v19, %v16
  %v23 = load i32, ptr %v11
  %v24 = add i32 %v21, %v23
  %v26 = load i32, ptr %v11
  %v27 = add i32 %v24, %v26
  %v29 = add i32 %merge0, 1
  %v32 = icmp slt i32 %v29, %v1
  br i1 %v32, label %while.body.0, label %while.end.1
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %v27, %while.body.0 ]
  %v35 = load i32, ptr %v4
  %v48 = load i32, ptr %v4
  %v51 = add i32 %v48, 7
  store i32 %v51, ptr %v4
  %v55 = load i32, ptr %v4
  %v39 = call i32 @write(i32 %merge3)
  %v41 = call i32 @write(i32 %v35)
  %v43 = call i32 @write(i32 %v55)
  %v45 = load i32, ptr %v4
  %v46 = call i32 @write(i32 %v45)
  ret i32 0

}
