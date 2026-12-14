declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.left = global [4096 x i32] zeroinitializer
@spl.global.right = global [4096 x i32] zeroinitializer


define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v46 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 0
  %v49 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 0
  %v52 = getelementptr i32, ptr %v46, i32 4096
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v14, %while.body.0 ]
  %v47 = phi ptr [ %v46, %entry ], [ %v48, %while.body.0 ]
  %v50 = phi ptr [ %v49, %entry ], [ %v51, %while.body.0 ]
  store i32 %merge0, ptr %v47
  store i32 %merge0, ptr %v50
  %v14 = add i32 %merge0, 1
  %v48 = getelementptr i32, ptr %v47, i32 1
  %v51 = getelementptr i32, ptr %v50, i32 1
  %v53 = icmp ne ptr %v48, %v52
  br i1 %v53, label %while.body.0, label %while.end.1
while.end.1:
  %v21 = icmp slt i32 0, %v1
  %v24 = icmp slt i32 0, %v3
  %v60 = getelementptr i32, ptr %v46, i32 %v3
  br i1 %v21, label %while.body.2, label %while.end.3
while.body.2:
  %merge15 = phi i32 [ 0, %while.end.1 ], [ %v40, %while.end.5 ]
  %merge17 = phi i32 [ 0, %while.end.1 ], [ %merge18, %while.end.5 ]
  br i1 %v24, label %while.body.4, label %while.end.5
while.body.4:
  %merge3 = phi i32 [ %merge17, %while.body.2 ], [ %v33, %while.body.4 ]
  %v55 = phi ptr [ %v46, %while.body.2 ], [ %v56, %while.body.4 ]
  %v58 = phi ptr [ %v49, %while.body.2 ], [ %v59, %while.body.4 ]
  %v28 = load i32, ptr %v55
  %v31 = load i32, ptr %v58
  %v32 = mul i32 %v28, %v31
  %v33 = add i32 %merge3, %v32
  %v56 = getelementptr i32, ptr %v55, i32 1
  %v59 = getelementptr i32, ptr %v58, i32 1
  %v61 = icmp ne ptr %v56, %v60
  br i1 %v61, label %while.body.4, label %while.end.5
while.end.5:
  %merge18 = phi i32 [ %merge17, %while.body.2 ], [ %v33, %while.body.4 ]
  %v40 = add i32 %merge15, 1
  %v43 = icmp slt i32 %v40, %v1
  br i1 %v43, label %while.body.2, label %while.end.3
while.end.3:
  %merge8 = phi i32 [ 0, %while.end.1 ], [ %merge18, %while.end.5 ]
  %v45 = call i32 @write(i32 %merge8)
  ret i32 0

}
