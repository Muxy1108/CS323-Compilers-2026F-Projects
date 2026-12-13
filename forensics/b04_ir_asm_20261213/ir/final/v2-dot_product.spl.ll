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
  %v97 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 0
  %v100 = getelementptr i32, ptr %v97, i32 4096
  %v102 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 0
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v14, %while.body.0 ]
  %v98 = phi ptr [ %v97, %entry ], [ %v99, %while.body.0 ]
  %v103 = phi ptr [ %v102, %entry ], [ %v104, %while.body.0 ]
  store i32 %merge0, ptr %v98
  store i32 %merge0, ptr %v103
  %v14 = add i32 %merge0, 1
  %v99 = getelementptr i32, ptr %v98, i64 1
  %v101 = icmp ne ptr %v99, %v100
  %v104 = getelementptr i32, ptr %v103, i64 1
  br i1 %v101, label %while.body.0, label %while.end.1
while.end.1:
  %v21 = icmp slt i32 0, %v1
  %v24 = icmp slt i32 0, %v3
  br i1 %v21, label %while.body.2, label %while.end.3
while.body.2:
  %merge15 = phi i32 [ 0, %while.end.1 ], [ %v40, %while.end.5 ]
  %merge17 = phi i32 [ 0, %while.end.1 ], [ %merge18, %while.end.5 ]
  br i1 %v24, label %while.body.4, label %while.end.5
while.body.4:
  %v50 = phi <8 x i32> [ <i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0>, %while.body.2 ], [ %v52, %partial.46 ]
  %v51 = phi i32 [ 0, %while.body.2 ], [ %v53, %partial.46 ]
  %v54 = sub i32 %v3, %v51
  %v55 = icmp sge i32 %v54, 8
  %v56 = ptrtoint ptr @spl.global.left to i64
  %v57 = and i64 %v56, 15
  %v58 = icmp eq i64 %v57, 0
  %v59 = ptrtoint ptr @spl.global.right to i64
  %v60 = and i64 %v59, 15
  %v61 = icmp eq i64 %v60, 0
  %v62 = and i1 %v58, %v61
  %v63 = and i1 %v55, %v62
  br i1 %v63, label %partial.46, label %partial.47
while.end.5:
  %merge18 = phi i32 [ %merge17, %while.body.2 ], [ %v69, %partial.48 ]
  %v40 = add i32 %merge15, 1
  %v43 = icmp slt i32 %v40, %v1
  br i1 %v43, label %while.body.2, label %while.end.3
while.end.3:
  %merge8 = phi i32 [ 0, %while.end.1 ], [ %merge18, %while.end.5 ]
  %v45 = call i32 @write(i32 %merge8)
  ret i32 0
partial.46:
  %v64 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 %v51
  %v65 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 %v51
  %v66 = load <8 x i32>, ptr %v64, align 16
  %v67 = load <8 x i32>, ptr %v65, align 16
  %v68 = mul <8 x i32> %v66, %v67
  %v52 = add <8 x i32> %v50, %v68
  %v53 = add i32 %v51, 8
  br label %while.body.4
partial.47:
  %v71 = extractelement <8 x i32> %v50, i32 0
  %v72 = add i32 %merge17, %v71
  %v73 = extractelement <8 x i32> %v50, i32 1
  %v74 = add i32 %v72, %v73
  %v75 = extractelement <8 x i32> %v50, i32 2
  %v76 = add i32 %v74, %v75
  %v77 = extractelement <8 x i32> %v50, i32 3
  %v78 = add i32 %v76, %v77
  %v79 = extractelement <8 x i32> %v50, i32 4
  %v80 = add i32 %v78, %v79
  %v81 = extractelement <8 x i32> %v50, i32 5
  %v82 = add i32 %v80, %v81
  %v83 = extractelement <8 x i32> %v50, i32 6
  %v84 = add i32 %v82, %v83
  %v85 = extractelement <8 x i32> %v50, i32 7
  %v86 = add i32 %v84, %v85
  br label %partial.48
partial.48:
  %v69 = phi i32 [ %v86, %partial.47 ], [ %v95, %partial.49 ]
  %v70 = phi i32 [ %v51, %partial.47 ], [ %v96, %partial.49 ]
  %v89 = icmp slt i32 %v70, %v3
  br i1 %v89, label %partial.49, label %while.end.5
partial.49:
  %v90 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 %v70
  %v91 = load i32, ptr %v90
  %v92 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 %v70
  %v93 = load i32, ptr %v92
  %v94 = mul i32 %v91, %v93
  %v95 = add i32 %v69, %v94
  %v96 = add i32 %v70, 1
  br label %partial.48

}
