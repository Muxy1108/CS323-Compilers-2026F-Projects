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
  %v43 = getelementptr [1000000 x i32], ptr @spl.global.left, i32 0, i32 0
  %v46 = getelementptr i32, ptr %v43, i32 %v1
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v9, %while.body.0 ]
  %v44 = phi ptr [ %v43, %entry ], [ %v45, %while.body.0 ]
  %v9 = add i32 %merge0, 1
  store i32 %v9, ptr %v44
  %v45 = getelementptr i32, ptr %v44, i32 1
  %v47 = icmp ne ptr %v45, %v46
  br i1 %v47, label %while.body.0, label %while.end.1
while.end.1:
  %v48 = getelementptr [1000000 x i32], ptr @spl.global.right, i32 0, i32 0
  %v51 = getelementptr i32, ptr %v48, i32 %v1
  br i1 %v5, label %while.body.2, label %while.end.3
while.body.2:
  %merge3 = phi i32 [ 0, %while.end.1 ], [ %v23, %while.body.2 ]
  %v49 = phi ptr [ %v48, %while.end.1 ], [ %v50, %while.body.2 ]
  %v21 = add i32 %merge3, 2
  store i32 %v21, ptr %v49
  %v23 = add i32 %merge3, 1
  %v50 = getelementptr i32, ptr %v49, i32 1
  %v52 = icmp ne ptr %v50, %v51
  br i1 %v52, label %while.body.2, label %while.end.3
while.end.3:
  %v28 = load i32, ptr %v43
  %v29 = call i32 @write(i32 %v28)
  %v31 = load i32, ptr %v48
  %v32 = call i32 @write(i32 %v31)
  %v34 = sub i32 %v1, 1
  %v35 = getelementptr [1000000 x i32], ptr @spl.global.left, i32 0, i32 %v34
  %v36 = load i32, ptr %v35
  %v37 = call i32 @write(i32 %v36)
  %v40 = getelementptr [1000000 x i32], ptr @spl.global.right, i32 0, i32 %v34
  %v41 = load i32, ptr %v40
  %v42 = call i32 @write(i32 %v41)
  ret i32 0

}
