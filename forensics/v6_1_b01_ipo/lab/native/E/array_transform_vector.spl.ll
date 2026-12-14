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
  %v43 = getelementptr [4096 x i32], ptr @spl.global.source, i32 0, i32 0
  %v46 = getelementptr i32, ptr %v43, i32 4096
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v11, %while.body.0 ]
  %v44 = phi ptr [ %v43, %entry ], [ %v45, %while.body.0 ]
  store i32 %merge0, ptr %v44
  %v11 = add i32 %merge0, 1
  %v45 = getelementptr i32, ptr %v44, i32 1
  %v47 = icmp ne ptr %v45, %v46
  br i1 %v47, label %while.body.0, label %while.end.1
while.end.1:
  %v17 = icmp slt i32 0, %v1
  %v20 = icmp slt i32 0, %v3
  %v48 = getelementptr [4096 x i32], ptr @spl.global.target, i32 0, i32 0
  %v54 = getelementptr i32, ptr %v48, i32 %v3
  br i1 %v17, label %while.body.2, label %while.end.3
while.body.2:
  %merge14 = phi i32 [ 0, %while.end.1 ], [ %v34, %while.end.5 ]
  br i1 %v20, label %while.body.4, label %while.end.5
while.body.4:
  %v49 = phi ptr [ %v48, %while.body.2 ], [ %v50, %while.body.4 ]
  %v52 = phi ptr [ %v43, %while.body.2 ], [ %v53, %while.body.4 ]
  %v25 = load i32, ptr %v52
  %v26 = mul i32 %v25, 3
  %v27 = add i32 %v26, 1
  store i32 %v27, ptr %v49
  %v50 = getelementptr i32, ptr %v49, i32 1
  %v53 = getelementptr i32, ptr %v52, i32 1
  %v55 = icmp ne ptr %v50, %v54
  br i1 %v55, label %while.body.4, label %while.end.5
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
