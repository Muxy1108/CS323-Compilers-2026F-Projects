declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.x = global [64 x [321 x i32]] zeroinitializer
@spl.global.y = global [64 x [321 x i32]] zeroinitializer


define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v5 = call i32 @read()
  %v10 = icmp slt i32 0, %v1
  %v67 = add i32 %v3, %v5
  %v70 = icmp slt i32 1, %v3
  %v129 = sub i32 %v3, 2
  %v130 = icmp sle i32 %v3, 321
  %v131 = icmp sge i32 %v67, 0
  %v133 = icmp sle i32 %v67, 320
  %v139 = icmp sle i32 %v3, 318
  %v132 = and i1 %v130, %v131
  %v135 = mul i32 %v129, -1
  %v134 = and i1 %v132, %v133
  %v136 = add i32 %v67, %v135
  %v137 = icmp sge i32 %v136, 0
  %v138 = and i1 %v134, %v137
  %v140 = and i1 %v138, %v139
  br i1 %v10, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v99, %while.end.3 ]
  %merge2 = phi i32 [ 0, %entry ], [ %merge19, %while.end.3 ]
  %v13 = sext i32 %merge0 to i64
  %v14 = mul i64 %v13, 2216757315
  %v15 = ashr i64 %v14, 36
  %v16 = trunc i64 %v15 to i32
  %v17 = ashr i32 %merge0, 31
  %v18 = sub i32 %v16, %v17
  %v19 = mul i32 %v18, 31
  %v20 = sub i32 %merge0, %v19
  %v24 = add i32 %merge0, %v5
  %v25 = sext i32 %v24 to i64
  %v26 = mul i64 %v25, 2216757315
  %v27 = ashr i64 %v26, 36
  %v28 = trunc i64 %v27 to i32
  %v29 = ashr i32 %v24, 31
  %v30 = sub i32 %v28, %v29
  %v31 = mul i32 %v30, 31
  %v32 = sub i32 %v24, %v31
  %v34 = getelementptr [64 x [321 x i32]], ptr @spl.global.x, i32 0, i32 %v20
  %v37 = mul i64 %v13, 1808407283
  %v38 = ashr i64 %v37, 35
  %v39 = trunc i64 %v38 to i32
  %v41 = sub i32 %v39, %v17
  %v42 = mul i32 %v41, 19
  %v43 = sub i32 %merge0, %v42
  %v44 = getelementptr [321 x i32], ptr %v34, i32 0, i32 %v43
  %v47 = add i32 %merge0, %merge2
  store i32 %v47, ptr %v44
  %v49 = getelementptr [64 x [321 x i32]], ptr @spl.global.y, i32 0, i32 %v32
  %v52 = mul i64 %v13, 2987803337
  %v53 = ashr i64 %v52, 36
  %v54 = trunc i64 %v53 to i32
  %v56 = sub i32 %v54, %v17
  %v57 = mul i32 %v56, 23
  %v58 = sub i32 %merge0, %v57
  %v59 = getelementptr [321 x i32], ptr %v49, i32 0, i32 %v58
  %v62 = sub i32 %merge0, %merge2
  store i32 %v62, ptr %v59
  %v73 = getelementptr [64 x [321 x i32]], ptr @spl.global.y, i32 0, i32 %v20
  %v79 = getelementptr [64 x [321 x i32]], ptr @spl.global.x, i32 0, i32 %v32
  br i1 %v70, label %offset.dispatch.113, label %while.end.3
offset.dispatch.113:
  %v154 = getelementptr [321 x i32], ptr %v73, i32 0, i32 1
  br i1 %v140, label %offset.entry.113, label %while.body.2
offset.entry.113:
  %v144 = getelementptr [321 x i32], ptr %v79, i32 0, i32 %v67
  %v148 = getelementptr [321 x i32], ptr %v49, i32 0, i32 4
  %v151 = sub i32 %v3, 1
  %v152 = getelementptr i32, ptr %v154, i32 %v151
  br label %offset.fast.113
offset.fast.113:
  %v113 = phi i32 [ %merge2, %offset.entry.113 ], [ %v125, %offset.fast.113 ]
  %v142 = phi ptr [ %v154, %offset.entry.113 ], [ %v143, %offset.fast.113 ]
  %v145 = phi ptr [ %v144, %offset.entry.113 ], [ %v146, %offset.fast.113 ]
  %v149 = phi ptr [ %v148, %offset.entry.113 ], [ %v150, %offset.fast.113 ]
  %v117 = load i32, ptr %v142
  %v118 = add i32 %v113, %v117
  %v120 = load i32, ptr %v145
  %v123 = load i32, ptr %v149
  %v124 = mul i32 %v120, %v123
  %v125 = add i32 %v118, %v124
  %v143 = getelementptr i32, ptr %v142, i32 1
  %v146 = getelementptr i32, ptr %v145, i32 -1
  %v150 = getelementptr i32, ptr %v149, i32 1
  %v153 = icmp ne ptr %v143, %v152
  br i1 %v153, label %offset.fast.113, label %while.end.3
while.end.3:
  %merge19 = phi i32 [ %merge2, %while.body.0 ], [ %v90, %while.body.2 ], [ %v125, %offset.fast.113 ]
  %v99 = add i32 %merge0, 1
  %v102 = icmp slt i32 %v99, %v1
  br i1 %v102, label %while.body.0, label %while.end.1
while.end.1:
  %merge12 = phi i32 [ 0, %entry ], [ %merge19, %while.end.3 ]
  %v104 = call i32 @write(i32 %merge12)
  %v105 = getelementptr [64 x [321 x i32]], ptr @spl.global.x, i32 0, i32 0
  %v106 = getelementptr [321 x i32], ptr %v105, i32 0, i32 0
  %v107 = load i32, ptr %v106
  %v108 = call i32 @write(i32 %v107)
  %v109 = getelementptr [64 x [321 x i32]], ptr @spl.global.y, i32 0, i32 0
  %v110 = getelementptr [321 x i32], ptr %v109, i32 0, i32 1
  %v111 = load i32, ptr %v110
  %v112 = call i32 @write(i32 %v111)
  ret i32 0
while.body.2:
  %merge4 = phi i32 [ %merge2, %offset.dispatch.113 ], [ %v90, %while.body.2 ]
  %merge6 = phi i32 [ 1, %offset.dispatch.113 ], [ %v92, %while.body.2 ]
  %merge8 = phi i32 [ %v67, %offset.dispatch.113 ], [ %v94, %while.body.2 ]
  %v155 = phi ptr [ %v154, %offset.dispatch.113 ], [ %v156, %while.body.2 ]
  %v76 = load i32, ptr %v155
  %v77 = add i32 %merge4, %v76
  %v81 = getelementptr [321 x i32], ptr %v79, i32 0, i32 %merge8
  %v82 = load i32, ptr %v81
  %v86 = add i32 %merge6, 3
  %v87 = getelementptr [321 x i32], ptr %v49, i32 0, i32 %v86
  %v88 = load i32, ptr %v87
  %v89 = mul i32 %v82, %v88
  %v90 = add i32 %v77, %v89
  %v92 = add i32 %merge6, 1
  %v94 = sub i32 %merge8, 1
  %v97 = icmp slt i32 %v92, %v3
  %v156 = getelementptr i32, ptr %v155, i32 1
  br i1 %v97, label %while.body.2, label %while.end.3

}
