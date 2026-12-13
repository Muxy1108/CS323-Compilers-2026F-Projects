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
  %v73 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 0
  %v76 = getelementptr i32, ptr %v73, i32 4096
  %v78 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 0
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v14, %while.body.0 ]
  %v74 = phi ptr [ %v73, %entry ], [ %v75, %while.body.0 ]
  %v79 = phi ptr [ %v78, %entry ], [ %v80, %while.body.0 ]
  store i32 %merge0, ptr %v74
  store i32 %merge0, ptr %v79
  %v14 = add i32 %merge0, 1
  %v75 = getelementptr i32, ptr %v74, i64 1
  %v77 = icmp ne ptr %v75, %v76
  %v80 = getelementptr i32, ptr %v79, i64 1
  br i1 %v77, label %while.body.0, label %while.end.1
while.end.1:
  %v21 = icmp slt i32 0, %v1
  %v24 = icmp slt i32 0, %v3
  br i1 %v21, label %while.body.2, label %while.end.3
while.body.2:
  %merge15 = phi i32 [ 0, %while.end.1 ], [ %v40, %while.end.5 ]
  %merge17 = phi i32 [ 0, %while.end.1 ], [ %merge18, %while.end.5 ]
  br i1 %v24, label %while.body.4, label %while.end.5
while.body.4:
  %merge4 = phi i32 [ 0, %while.body.2 ], [ %v62, %partial.46 ]
  %merge3 = phi i32 [ %merge17, %while.body.2 ], [ %v61, %partial.46 ]
  %v63 = add i32 %merge4, 1
  %v64 = icmp slt i32 %v63, %v3
  br i1 %v64, label %partial.46, label %partial.47
while.end.5:
  %merge18 = phi i32 [ %merge17, %while.body.2 ], [ %merge3, %partial.47 ], [ %v71, %partial.48 ]
  %v40 = add i32 %merge15, 1
  %v43 = icmp slt i32 %v40, %v1
  br i1 %v43, label %while.body.2, label %while.end.3
while.end.3:
  %merge8 = phi i32 [ 0, %while.end.1 ], [ %merge18, %while.end.5 ]
  %v45 = call i32 @write(i32 %merge8)
  ret i32 0
partial.46:
  %v49 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 %merge4
  %v50 = load i32, ptr %v49
  %v51 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 %merge4
  %v52 = load i32, ptr %v51
  %v53 = mul i32 %v50, %v52
  %v54 = add i32 %merge3, %v53
  %v56 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 %v63
  %v57 = load i32, ptr %v56
  %v58 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 %v63
  %v59 = load i32, ptr %v58
  %v60 = mul i32 %v57, %v59
  %v61 = add i32 %v54, %v60
  %v62 = add i32 %v63, 1
  br label %while.body.4
partial.47:
  %v65 = icmp slt i32 %merge4, %v3
  br i1 %v65, label %partial.48, label %while.end.5
partial.48:
  %v66 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 %merge4
  %v67 = load i32, ptr %v66
  %v68 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 %merge4
  %v69 = load i32, ptr %v68
  %v70 = mul i32 %v67, %v69
  %v71 = add i32 %merge3, %v70
  br label %while.end.5

}
