declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.data = global [4096 x i32] zeroinitializer


define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v41 = getelementptr [4096 x i32], ptr @spl.global.data, i32 0, i32 0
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
  %v18 = icmp slt i32 0, %v1
  %v22 = icmp slt i32 0, %v3
  %v49 = getelementptr i32, ptr %v41, i32 %v3
  br i1 %v18, label %while.body.2, label %while.end.3
while.body.2:
  %merge15 = phi i32 [ 0, %while.end.1 ], [ %v35, %while.end.5 ]
  %merge17 = phi i32 [ 0, %while.end.1 ], [ %merge18, %while.end.5 ]
  br i1 %v22, label %while.body.4, label %while.end.5
while.body.4:
  %merge3 = phi i32 [ %merge17, %while.body.2 ], [ %v28, %while.body.4 ]
  %v47 = phi ptr [ %v41, %while.body.2 ], [ %v48, %while.body.4 ]
  %v26 = load i32, ptr %v47
  %v27 = mul i32 %v26, 3
  %v28 = add i32 %merge3, %v27
  %v48 = getelementptr i32, ptr %v47, i32 1
  %v50 = icmp ne ptr %v48, %v49
  br i1 %v50, label %while.body.4, label %while.end.5
while.end.5:
  %merge18 = phi i32 [ %merge17, %while.body.2 ], [ %v28, %while.body.4 ]
  %v35 = add i32 %merge15, 1
  %v38 = icmp slt i32 %v35, %v1
  br i1 %v38, label %while.body.2, label %while.end.3
while.end.3:
  %merge8 = phi i32 [ 0, %while.end.1 ], [ %merge18, %while.end.5 ]
  %v40 = call i32 @write(i32 %merge8)
  ret i32 0

}
