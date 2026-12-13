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
  %v84 = getelementptr [4096 x i32], ptr @spl.global.data, i32 0, i32 0
  %v87 = getelementptr i32, ptr %v84, i32 4096
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v11, %while.body.0 ]
  %v85 = phi ptr [ %v84, %entry ], [ %v86, %while.body.0 ]
  store i32 %merge0, ptr %v85
  %v11 = add i32 %merge0, 1
  %v86 = getelementptr i32, ptr %v85, i64 1
  %v88 = icmp ne ptr %v86, %v87
  br i1 %v88, label %while.body.0, label %while.end.1
while.end.1:
  %v18 = icmp slt i32 0, %v1
  %v22 = icmp slt i32 0, %v3
  br i1 %v18, label %while.body.2, label %while.end.3
while.body.2:
  %merge15 = phi i32 [ 0, %while.end.1 ], [ %v35, %while.end.5 ]
  %merge17 = phi i32 [ 0, %while.end.1 ], [ %merge18, %while.end.5 ]
  br i1 %v22, label %while.body.4, label %while.end.5
while.body.4:
  %v45 = phi <8 x i32> [ <i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0>, %while.body.2 ], [ %v47, %partial.41 ]
  %v46 = phi i32 [ 0, %while.body.2 ], [ %v48, %partial.41 ]
  %v49 = sub i32 %v3, %v46
  %v50 = icmp sge i32 %v49, 8
  %v51 = ptrtoint ptr @spl.global.data to i64
  %v52 = and i64 %v51, 15
  %v53 = icmp eq i64 %v52, 0
  %v54 = and i1 %v50, %v53
  br i1 %v54, label %partial.41, label %partial.42
while.end.5:
  %merge18 = phi i32 [ %merge17, %while.body.2 ], [ %v58, %partial.43 ]
  %v35 = add i32 %merge15, 1
  %v38 = icmp slt i32 %v35, %v1
  br i1 %v38, label %while.body.2, label %while.end.3
while.end.3:
  %merge8 = phi i32 [ 0, %while.end.1 ], [ %merge18, %while.end.5 ]
  %v40 = call i32 @write(i32 %merge8)
  ret i32 0
partial.41:
  %v55 = getelementptr [4096 x i32], ptr @spl.global.data, i32 0, i32 %v46
  %v56 = load <8 x i32>, ptr %v55, align 16
  %v57 = mul <8 x i32> %v56, <i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3>
  %v47 = add <8 x i32> %v45, %v57
  %v48 = add i32 %v46, 8
  br label %while.body.4
partial.42:
  %v60 = extractelement <8 x i32> %v45, i32 0
  %v61 = add i32 %merge17, %v60
  %v62 = extractelement <8 x i32> %v45, i32 1
  %v63 = add i32 %v61, %v62
  %v64 = extractelement <8 x i32> %v45, i32 2
  %v65 = add i32 %v63, %v64
  %v66 = extractelement <8 x i32> %v45, i32 3
  %v67 = add i32 %v65, %v66
  %v68 = extractelement <8 x i32> %v45, i32 4
  %v69 = add i32 %v67, %v68
  %v70 = extractelement <8 x i32> %v45, i32 5
  %v71 = add i32 %v69, %v70
  %v72 = extractelement <8 x i32> %v45, i32 6
  %v73 = add i32 %v71, %v72
  %v74 = extractelement <8 x i32> %v45, i32 7
  %v75 = add i32 %v73, %v74
  br label %partial.43
partial.43:
  %v58 = phi i32 [ %v75, %partial.42 ], [ %v82, %partial.44 ]
  %v59 = phi i32 [ %v46, %partial.42 ], [ %v83, %partial.44 ]
  %v78 = icmp slt i32 %v59, %v3
  br i1 %v78, label %partial.44, label %while.end.5
partial.44:
  %v79 = getelementptr [4096 x i32], ptr @spl.global.data, i32 0, i32 %v59
  %v80 = load i32, ptr %v79
  %v81 = mul i32 %v80, 3
  %v82 = add i32 %v58, %v81
  %v83 = add i32 %v59, 1
  br label %partial.43

}
