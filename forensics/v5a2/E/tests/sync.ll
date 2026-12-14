declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.a = global [32 x i32] zeroinitializer


define i32 @main0() {
entry:
  %v4 = call i32 @read()
  %v44 = sub i32 %v4, 2
  %v45 = icmp sle i32 %v4, 31
  %v47 = and i1 %v45, 1
  %v49 = and i1 %v47, 1
  %v50 = mul i32 %v44, -1
  %v51 = add i32 15, %v50
  %v52 = icmp sge i32 %v51, 1
  %v53 = and i1 %v49, %v52
  %v55 = and i1 %v53, 1
  %v57 = and i1 %v55, 1
  %v58 = mul i32 %v44, 2
  %v59 = add i32 1, %v58
  %v60 = icmp sle i32 %v59, 31
  %v61 = and i1 %v57, %v60
  br i1 %v61, label %fast.entry, label %slow.entry
fast.entry:
  %v102 = getelementptr [32 x i32], ptr @spl.global.a, i32 0, i32 0
  %v105 = getelementptr i32, ptr %v102, i32 32
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %fast.entry ], [ %v12, %while.body.0 ]
  %v103 = phi ptr [ %v102, %fast.entry ], [ %v104, %while.body.0 ]
  store i32 %merge0, ptr %v103
  %v12 = add i32 %merge0, 1
  %v104 = getelementptr i32, ptr %v103, i32 1
  %v106 = icmp ne ptr %v104, %v105
  br i1 %v106, label %while.body.0, label %while.end.1
while.end.1:
  %v17 = icmp slt i32 1, %v4
  %v89 = getelementptr [32 x i32], ptr @spl.global.a, i32 0, i32 2
  %v93 = getelementptr [32 x i32], ptr @spl.global.a, i32 0, i32 14
  %v96 = getelementptr [32 x i32], ptr @spl.global.a, i32 0, i32 1
  %v99 = sub i32 %v4, 1
  %v100 = getelementptr i32, ptr %v89, i32 %v99
  br i1 %v17, label %while.body.2, label %while.end.3
while.body.2:
  %merge2 = phi i32 [ 0, %while.end.1 ], [ %v32, %while.body.2 ]
  %v90 = phi ptr [ %v89, %while.end.1 ], [ %v91, %while.body.2 ]
  %v94 = phi ptr [ %v93, %while.end.1 ], [ %v95, %while.body.2 ]
  %v97 = phi ptr [ %v96, %while.end.1 ], [ %v98, %while.body.2 ]
  %v22 = load i32, ptr %v90
  %v23 = add i32 %merge2, %v22
  %v27 = load i32, ptr %v94
  %v28 = add i32 %v23, %v27
  %v31 = load i32, ptr %v97
  %v32 = add i32 %v28, %v31
  %v91 = getelementptr i32, ptr %v90, i32 1
  %v95 = getelementptr i32, ptr %v94, i32 -1
  %v98 = getelementptr i32, ptr %v97, i32 2
  %v101 = icmp ne ptr %v91, %v100
  br i1 %v101, label %while.body.2, label %while.end.3
while.end.3:
  %merge7 = phi i32 [ 0, %while.end.1 ], [ %v32, %while.body.2 ]
  %v43 = call i32 @write(i32 %merge7)
  ret i32 0
slow.entry:
  %v107 = getelementptr [32 x i32], ptr @spl.global.a, i32 0, i32 0
  %v110 = getelementptr i32, ptr %v107, i32 32
  br label %slow.while.body.0
slow.while.body.0:
  %v62 = phi i32 [ 0, %slow.entry ], [ %v64, %slow.while.body.0 ]
  %v108 = phi ptr [ %v107, %slow.entry ], [ %v109, %slow.while.body.0 ]
  store i32 %v62, ptr %v108
  %v64 = add i32 %v62, 1
  %v109 = getelementptr i32, ptr %v108, i32 1
  %v111 = icmp ne ptr %v109, %v110
  br i1 %v111, label %slow.while.body.0, label %slow.while.end.1
slow.while.end.1:
  %v66 = icmp slt i32 1, %v4
  %v113 = getelementptr [32 x i32], ptr @spl.global.a, i32 0, i32 2
  %v116 = sub i32 %v4, 1
  %v117 = getelementptr i32, ptr %v113, i32 %v116
  br i1 %v66, label %slow.while.body.2, label %slow.while.end.3
slow.while.body.2:
  %v68 = phi i32 [ 15, %slow.while.end.1 ], [ %v75, %slow.while.body.2 ]
  %v69 = phi i32 [ 1, %slow.while.end.1 ], [ %v84, %slow.while.body.2 ]
  %v70 = phi i32 [ 0, %slow.while.end.1 ], [ %v81, %slow.while.body.2 ]
  %v114 = phi ptr [ %v113, %slow.while.end.1 ], [ %v115, %slow.while.body.2 ]
  %v73 = load i32, ptr %v114
  %v74 = add i32 %v70, %v73
  %v75 = sub i32 %v68, 1
  %v76 = getelementptr [32 x i32], ptr @spl.global.a, i32 0, i32 %v75
  %v77 = load i32, ptr %v76
  %v78 = add i32 %v74, %v77
  %v79 = getelementptr [32 x i32], ptr @spl.global.a, i32 0, i32 %v69
  %v80 = load i32, ptr %v79
  %v81 = add i32 %v78, %v80
  %v84 = add i32 %v69, 2
  %v115 = getelementptr i32, ptr %v114, i32 1
  %v118 = icmp ne ptr %v115, %v117
  br i1 %v118, label %slow.while.body.2, label %slow.while.end.3
slow.while.end.3:
  %v86 = phi i32 [ 0, %slow.while.end.1 ], [ %v81, %slow.while.body.2 ]
  %v87 = call i32 @write(i32 %v86)
  ret i32 0

}
