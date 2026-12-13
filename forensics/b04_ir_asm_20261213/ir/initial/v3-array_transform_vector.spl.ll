declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.source = global [4096 x i32] zeroinitializer
@spl.global.target = global [4096 x i32] zeroinitializer

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v6 = icmp slt i32 0, 4096
  br i1 %v6, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v11, %while.body.0 ]
  %v8 = getelementptr [4096 x i32], ptr @spl.global.source, i32 0, i32 %merge0
  store i32 %merge0, ptr %v8
  %v11 = add i32 %merge0, 1
  %v13 = icmp slt i32 %v11, 4096
  br i1 %v13, label %while.body.0, label %while.end.1
while.end.1:
  %v17 = icmp slt i32 0, %v1
  br i1 %v17, label %while.body.2, label %while.end.3
while.body.2:
  %merge14 = phi i32 [ 0, %while.end.1 ], [ %v34, %while.end.5 ]
  %v20 = icmp slt i32 0, %v3
  br i1 %v20, label %while.body.4, label %while.end.5
while.body.4:
  %merge3 = phi i32 [ 0, %while.body.2 ], [ %v29, %while.body.4 ]
  %v22 = getelementptr [4096 x i32], ptr @spl.global.target, i32 0, i32 %merge3
  %v24 = getelementptr [4096 x i32], ptr @spl.global.source, i32 0, i32 %merge3
  %v25 = load i32, ptr %v24
  %v26 = mul i32 %v25, 3
  %v27 = add i32 %v26, 1
  store i32 %v27, ptr %v22
  %v29 = add i32 %merge3, 1
  %v32 = icmp slt i32 %v29, %v3
  br i1 %v32, label %while.body.4, label %while.end.5
while.end.5:
  %v34 = add i32 %merge14, 1
  %v37 = icmp slt i32 %v34, %v1
  br i1 %v37, label %while.body.2, label %while.end.3
while.end.3:
  %v39 = sub i32 %v3, 1
  %v40 = getelementptr [4096 x i32], ptr @spl.global.target, i32 0, i32 %v39
  %v41 = load i32, ptr %v40
  %v42 = call i32 @write(i32 %v41)
  ret i32 0
}

