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
  %v80 = getelementptr [4096 x i32], ptr @spl.global.data, i32 0, i32 0
  %v83 = getelementptr i32, ptr %v80, i32 4096
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v11, %while.body.0 ]
  %v81 = phi ptr [ %v80, %entry ], [ %v82, %while.body.0 ]
  store i32 %merge0, ptr %v81
  %v11 = add i32 %merge0, 1
  %v82 = getelementptr i32, ptr %v81, i64 1
  %v84 = icmp ne ptr %v82, %v83
  br i1 %v84, label %while.body.0, label %while.end.1
while.end.1:
  %v18 = icmp slt i32 0, %v1
  %v22 = icmp slt i32 0, %v3
  br i1 %v18, label %while.body.2, label %while.end.3
while.body.2:
  %merge15 = phi i32 [ 0, %while.end.1 ], [ %v35, %while.end.5 ]
  %merge17 = phi i32 [ 0, %while.end.1 ], [ %merge18, %while.end.5 ]
  br i1 %v22, label %while.body.4, label %while.end.5
while.body.4:
  %v49 = icmp sge i32 %v3, 8
  br i1 %v49, label %simd.init.42, label %partial.44
while.end.5:
  %merge18 = phi i32 [ %merge17, %while.body.2 ], [ %v72, %partial.43 ], [ %v77, %partial.44 ]
  %v35 = add i32 %merge15, 1
  %v38 = icmp slt i32 %v35, %v1
  br i1 %v38, label %while.body.2, label %while.end.3
while.end.3:
  %merge8 = phi i32 [ 0, %while.end.1 ], [ %merge18, %while.end.5 ]
  %v40 = call i32 @write(i32 %merge8)
  ret i32 0
simd.init.42:
  br label %partial.41
partial.41:
  %v46 = phi i32 [ 0, %simd.init.42 ], [ %v48, %partial.41 ]
  %v45 = phi <8 x i32> [ <i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0>, %simd.init.42 ], [ %v47, %partial.41 ]
  %v50 = getelementptr [4096 x i32], ptr @spl.global.data, i32 0, i32 %v46
  %v51 = load <8 x i32>, ptr %v50, align 4
  %v52 = mul <8 x i32> %v51, <i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3>
  %v47 = add <8 x i32> %v45, %v52
  %v48 = add i32 %v46, 8
  %v53 = sub i32 %v3, %v48
  %v54 = icmp sge i32 %v53, 8
  br i1 %v54, label %partial.41, label %partial.43
partial.43:
  %v57 = extractelement <8 x i32> %v47, i32 0
  %v58 = add i32 %merge17, %v57
  %v59 = extractelement <8 x i32> %v47, i32 1
  %v60 = add i32 %v58, %v59
  %v61 = extractelement <8 x i32> %v47, i32 2
  %v62 = add i32 %v60, %v61
  %v63 = extractelement <8 x i32> %v47, i32 3
  %v64 = add i32 %v62, %v63
  %v65 = extractelement <8 x i32> %v47, i32 4
  %v66 = add i32 %v64, %v65
  %v67 = extractelement <8 x i32> %v47, i32 5
  %v68 = add i32 %v66, %v67
  %v69 = extractelement <8 x i32> %v47, i32 6
  %v70 = add i32 %v68, %v69
  %v71 = extractelement <8 x i32> %v47, i32 7
  %v72 = add i32 %v70, %v71
  %v73 = icmp slt i32 %v48, %v3
  br i1 %v73, label %partial.44, label %while.end.5
partial.44:
  %v55 = phi i32 [ %merge17, %while.body.4 ], [ %v72, %partial.43 ], [ %v77, %partial.44 ]
  %v56 = phi i32 [ 0, %while.body.4 ], [ %v48, %partial.43 ], [ %v78, %partial.44 ]
  %v74 = getelementptr [4096 x i32], ptr @spl.global.data, i32 0, i32 %v56
  %v75 = load i32, ptr %v74
  %v76 = mul i32 %v75, 3
  %v77 = add i32 %v55, %v76
  %v78 = add i32 %v56, 1
  %v79 = icmp slt i32 %v78, %v3
  br i1 %v79, label %partial.44, label %while.end.5

}
