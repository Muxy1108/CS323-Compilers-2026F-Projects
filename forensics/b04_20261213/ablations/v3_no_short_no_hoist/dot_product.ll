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
  %v89 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 0
  %v92 = getelementptr i32, ptr %v89, i32 4096
  %v94 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 0
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v14, %while.body.0 ]
  %v90 = phi ptr [ %v89, %entry ], [ %v91, %while.body.0 ]
  %v95 = phi ptr [ %v94, %entry ], [ %v96, %while.body.0 ]
  store i32 %merge0, ptr %v90
  store i32 %merge0, ptr %v95
  %v14 = add i32 %merge0, 1
  %v91 = getelementptr i32, ptr %v90, i64 1
  %v93 = icmp ne ptr %v91, %v92
  %v96 = getelementptr i32, ptr %v95, i64 1
  br i1 %v93, label %while.body.0, label %while.end.1
while.end.1:
  %v21 = icmp slt i32 0, %v1
  %v24 = icmp slt i32 0, %v3
  br i1 %v21, label %while.body.2, label %while.end.3
while.body.2:
  %merge15 = phi i32 [ 0, %while.end.1 ], [ %v40, %while.end.5 ]
  %merge17 = phi i32 [ 0, %while.end.1 ], [ %merge18, %while.end.5 ]
  br i1 %v24, label %while.body.4, label %while.end.5
while.body.4:
  %v54 = icmp sge i32 %v3, 8
  br i1 %v54, label %simd.init.47, label %partial.49
while.end.5:
  %merge18 = phi i32 [ %merge17, %while.body.2 ], [ %v79, %partial.48 ], [ %v86, %partial.49 ]
  %v40 = add i32 %merge15, 1
  %v43 = icmp slt i32 %v40, %v1
  br i1 %v43, label %while.body.2, label %while.end.3
while.end.3:
  %merge8 = phi i32 [ 0, %while.end.1 ], [ %merge18, %while.end.5 ]
  %v45 = call i32 @write(i32 %merge8)
  ret i32 0
simd.init.47:
  br label %partial.46
partial.46:
  %v51 = phi i32 [ 0, %simd.init.47 ], [ %v53, %partial.46 ]
  %v50 = phi <8 x i32> [ <i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0>, %simd.init.47 ], [ %v52, %partial.46 ]
  %v55 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 %v51
  %v56 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 %v51
  %v57 = load <8 x i32>, ptr %v55, align 4
  %v58 = load <8 x i32>, ptr %v56, align 4
  %v59 = mul <8 x i32> %v57, %v58
  %v52 = add <8 x i32> %v50, %v59
  %v53 = add i32 %v51, 8
  %v60 = sub i32 %v3, %v53
  %v61 = icmp sge i32 %v60, 8
  br i1 %v61, label %partial.46, label %partial.48
partial.48:
  %v64 = extractelement <8 x i32> %v52, i32 0
  %v65 = add i32 %merge17, %v64
  %v66 = extractelement <8 x i32> %v52, i32 1
  %v67 = add i32 %v65, %v66
  %v68 = extractelement <8 x i32> %v52, i32 2
  %v69 = add i32 %v67, %v68
  %v70 = extractelement <8 x i32> %v52, i32 3
  %v71 = add i32 %v69, %v70
  %v72 = extractelement <8 x i32> %v52, i32 4
  %v73 = add i32 %v71, %v72
  %v74 = extractelement <8 x i32> %v52, i32 5
  %v75 = add i32 %v73, %v74
  %v76 = extractelement <8 x i32> %v52, i32 6
  %v77 = add i32 %v75, %v76
  %v78 = extractelement <8 x i32> %v52, i32 7
  %v79 = add i32 %v77, %v78
  %v80 = icmp slt i32 %v53, %v3
  br i1 %v80, label %partial.49, label %while.end.5
partial.49:
  %v62 = phi i32 [ %merge17, %while.body.4 ], [ %v79, %partial.48 ], [ %v86, %partial.49 ]
  %v63 = phi i32 [ 0, %while.body.4 ], [ %v53, %partial.48 ], [ %v87, %partial.49 ]
  %v81 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 %v63
  %v82 = load i32, ptr %v81
  %v83 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 %v63
  %v84 = load i32, ptr %v83
  %v85 = mul i32 %v82, %v84
  %v86 = add i32 %v62, %v85
  %v87 = add i32 %v63, 1
  %v88 = icmp slt i32 %v87, %v3
  br i1 %v88, label %partial.49, label %while.end.5

}
