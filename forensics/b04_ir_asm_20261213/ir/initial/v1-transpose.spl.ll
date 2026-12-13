declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.a = global [1024 x [1024 x i32]] zeroinitializer
@spl.global.b = global [1024 x [1024 x i32]] zeroinitializer

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v5 = icmp slt i32 0, %v1
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  %merge14 = phi i32 [ 0, %entry ], [ %v23, %while.end.3 ]
  %v9 = icmp slt i32 0, %v1
  br i1 %v9, label %while.body.2, label %while.end.3
while.body.2:
  %merge2 = phi i32 [ 0, %while.body.0 ], [ %v18, %while.body.2 ]
  %v11 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.a, i32 0, i32 %merge14
  %v13 = getelementptr [1024 x i32], ptr %v11, i32 0, i32 %merge2
  %v16 = add i32 %merge14, %merge2
  store i32 %v16, ptr %v13
  %v18 = add i32 %merge2, 1
  %v21 = icmp slt i32 %v18, %v1
  br i1 %v21, label %while.body.2, label %while.end.3
while.end.3:
  %v23 = add i32 %merge14, 1
  %v26 = icmp slt i32 %v23, %v1
  br i1 %v26, label %while.body.0, label %while.end.1
while.end.1:
  %v29 = icmp slt i32 0, %v1
  br i1 %v29, label %while.body.4, label %while.end.5
while.body.4:
  %merge15 = phi i32 [ 0, %while.end.1 ], [ %v49, %while.end.7 ]
  %v33 = icmp slt i32 0, %v1
  br i1 %v33, label %while.body.6, label %while.end.7
while.body.6:
  %merge8 = phi i32 [ 0, %while.body.4 ], [ %v44, %while.body.6 ]
  %v35 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.b, i32 0, i32 %merge8
  %v37 = getelementptr [1024 x i32], ptr %v35, i32 0, i32 %merge15
  %v39 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.a, i32 0, i32 %merge15
  %v41 = getelementptr [1024 x i32], ptr %v39, i32 0, i32 %merge8
  %v42 = load i32, ptr %v41
  store i32 %v42, ptr %v37
  %v44 = add i32 %merge8, 1
  %v47 = icmp slt i32 %v44, %v1
  br i1 %v47, label %while.body.6, label %while.end.7
while.end.7:
  %v49 = add i32 %merge15, 1
  %v52 = icmp slt i32 %v49, %v1
  br i1 %v52, label %while.body.4, label %while.end.5
while.end.5:
  %v54 = sub i32 %v1, 1
  %v55 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.b, i32 0, i32 %v54
  %v56 = getelementptr [1024 x i32], ptr %v55, i32 0, i32 0
  %v57 = load i32, ptr %v56
  %v58 = call i32 @write(i32 %v57)
  ret i32 0
}

