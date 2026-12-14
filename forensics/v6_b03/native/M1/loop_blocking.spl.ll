declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.left = global [1000000 x i32] zeroinitializer
@spl.global.right = global [1000000 x i32] zeroinitializer


define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v5 = icmp slt i32 0, %v1
  %v38 = getelementptr [1000000 x i32], ptr @spl.global.left, i32 0, i32 0
  %v41 = getelementptr [1000000 x i32], ptr @spl.global.right, i32 0, i32 0
  %v47 = getelementptr i32, ptr %v38, i32 %v1
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v9, %while.body.0 ]
  %v39 = phi ptr [ %v38, %entry ], [ %v40, %while.body.0 ]
  %v42 = phi ptr [ %v41, %entry ], [ %v43, %while.body.0 ]
  %v45 = phi ptr [ %v38, %entry ], [ %v46, %while.body.0 ]
  %v9 = add i32 %merge0, 1
  store i32 %v9, ptr %v39
  %v14 = load i32, ptr %v45
  %v16 = add i32 %v14, %merge0
  store i32 %v16, ptr %v42
  %v40 = getelementptr i32, ptr %v39, i32 1
  %v43 = getelementptr i32, ptr %v42, i32 1
  %v46 = getelementptr i32, ptr %v45, i32 1
  %v48 = icmp ne ptr %v40, %v47
  br i1 %v48, label %while.body.0, label %while.end.1
while.end.1:
  %v23 = load i32, ptr %v38
  %v24 = call i32 @write(i32 %v23)
  %v26 = load i32, ptr %v41
  %v27 = call i32 @write(i32 %v26)
  %v29 = sub i32 %v1, 1
  %v30 = getelementptr [1000000 x i32], ptr @spl.global.left, i32 0, i32 %v29
  %v31 = load i32, ptr %v30
  %v32 = call i32 @write(i32 %v31)
  %v35 = getelementptr [1000000 x i32], ptr @spl.global.right, i32 0, i32 %v29
  %v36 = load i32, ptr %v35
  %v37 = call i32 @write(i32 %v36)
  ret i32 0

}
