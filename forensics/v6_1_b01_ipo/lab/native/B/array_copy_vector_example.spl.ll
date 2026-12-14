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
  %v41 = getelementptr [4096 x i32], ptr @spl.global.source, i32 0, i32 0
  %v44 = getelementptr i32, ptr %v41, i32 4096
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v11, %while.body.0 ]
  %v42 = phi ptr [ %v41, %entry ], [ %v43, %while.body.0 ]
  store i32 %merge0, ptr %v42
  %v11 = add i32 %merge0, 1
  %v43 = getelementptr i32, ptr %v42, i32 1
  %v45 = icmp ne ptr %v43, %v44
  br i1 %v45, label %while.body.0, label %while.end.1
while.end.1:
  %v17 = icmp slt i32 0, %v1
  %v20 = icmp slt i32 0, %v3
  %v46 = getelementptr [4096 x i32], ptr @spl.global.target, i32 0, i32 0
  %v52 = getelementptr i32, ptr %v46, i32 %v3
  br i1 %v17, label %while.body.2, label %while.end.3
while.body.2:
  %merge14 = phi i32 [ 0, %while.end.1 ], [ %v32, %while.end.5 ]
  br i1 %v20, label %while.body.4, label %while.end.5
while.body.4:
  %v47 = phi ptr [ %v46, %while.body.2 ], [ %v48, %while.body.4 ]
  %v50 = phi ptr [ %v41, %while.body.2 ], [ %v51, %while.body.4 ]
  %v25 = load i32, ptr %v50
  store i32 %v25, ptr %v47
  %v48 = getelementptr i32, ptr %v47, i32 1
  %v51 = getelementptr i32, ptr %v50, i32 1
  %v53 = icmp ne ptr %v48, %v52
  br i1 %v53, label %while.body.4, label %while.end.5
while.end.5:
  %v32 = add i32 %merge14, 1
  %v35 = icmp slt i32 %v32, %v1
  br i1 %v35, label %while.body.2, label %while.end.3
while.end.3:
  %v37 = sub i32 %v3, 1
  %v38 = getelementptr [4096 x i32], ptr @spl.global.target, i32 0, i32 %v37
  %v39 = load i32, ptr %v38
  %v40 = call i32 @write(i32 %v39)
  ret i32 0

}
