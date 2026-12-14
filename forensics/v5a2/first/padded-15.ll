declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.x = global [64 x [131 x i32]] zeroinitializer
@spl.global.y = global [64 x [131 x i32]] zeroinitializer


define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v5 = call i32 @read()
  %v10 = icmp slt i32 0, %v1
  %v67 = add i32 %v3, %v5
  %v70 = icmp slt i32 1, %v3
  br i1 %v10, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v100, %while.end.3 ]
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
  %v34 = getelementptr [64 x [131 x i32]], ptr @spl.global.x, i32 0, i32 %v20
  %v37 = mul i64 %v13, 1808407283
  %v38 = ashr i64 %v37, 35
  %v39 = trunc i64 %v38 to i32
  %v41 = sub i32 %v39, %v17
  %v42 = mul i32 %v41, 19
  %v43 = sub i32 %merge0, %v42
  %v44 = getelementptr [131 x i32], ptr %v34, i32 0, i32 %v43
  %v47 = add i32 %merge0, %merge2
  store i32 %v47, ptr %v44
  %v49 = getelementptr [64 x [131 x i32]], ptr @spl.global.y, i32 0, i32 %v32
  %v52 = mul i64 %v13, 2987803337
  %v53 = ashr i64 %v52, 36
  %v54 = trunc i64 %v53 to i32
  %v56 = sub i32 %v54, %v17
  %v57 = mul i32 %v56, 23
  %v58 = sub i32 %merge0, %v57
  %v59 = getelementptr [131 x i32], ptr %v49, i32 0, i32 %v58
  %v62 = sub i32 %merge0, %merge2
  store i32 %v62, ptr %v59
  %v85 = getelementptr [64 x [131 x i32]], ptr @spl.global.x, i32 0, i32 %v32
  br i1 %v70, label %offset.dispatch.114, label %while.end.3
while.body.2:
  %merge4 = phi i32 [ %merge2, %offset.dispatch.114 ], [ %v91, %while.body.2 ]
  %merge6 = phi i32 [ 1, %offset.dispatch.114 ], [ %v87, %while.body.2 ]
  %merge8 = phi i32 [ %v67, %offset.dispatch.114 ], [ %v95, %while.body.2 ]
  %v159 = phi ptr [ %v158, %offset.dispatch.114 ], [ %v160, %while.body.2 ]
  %v163 = phi ptr [ %v162, %offset.dispatch.114 ], [ %v164, %while.body.2 ]
  %v76 = load i32, ptr %v159
  %v77 = add i32 %merge4, %v76
  %v81 = add i32 %merge8, 2
  %v82 = getelementptr [131 x i32], ptr %v49, i32 0, i32 %v81
  %v83 = load i32, ptr %v82
  %v87 = add i32 %merge6, 1
  %v89 = load i32, ptr %v163
  %v90 = mul i32 %v83, %v89
  %v91 = add i32 %v77, %v90
  %v95 = sub i32 %merge8, 1
  %v98 = icmp slt i32 %v87, %v3
  %v160 = getelementptr i32, ptr %v159, i32 1
  %v164 = getelementptr i32, ptr %v163, i32 1
  br i1 %v98, label %while.body.2, label %while.end.3
while.end.3:
  %merge19 = phi i32 [ %merge2, %while.body.0 ], [ %v91, %while.body.2 ], [ %v128, %offset.fast.114 ]
  %v100 = add i32 %merge0, 1
  %v103 = icmp slt i32 %v100, %v1
  br i1 %v103, label %while.body.0, label %while.end.1
while.end.1:
  %merge12 = phi i32 [ 0, %entry ], [ %merge19, %while.end.3 ]
  %v105 = call i32 @write(i32 %merge12)
  %v106 = getelementptr [64 x [131 x i32]], ptr @spl.global.x, i32 0, i32 0
  %v107 = getelementptr [131 x i32], ptr %v106, i32 0, i32 0
  %v108 = load i32, ptr %v107
  %v109 = call i32 @write(i32 %v108)
  %v110 = getelementptr [64 x [131 x i32]], ptr @spl.global.y, i32 0, i32 0
  %v111 = getelementptr [131 x i32], ptr %v110, i32 0, i32 1
  %v112 = load i32, ptr %v111
  %v113 = call i32 @write(i32 %v112)
  ret i32 0
offset.dispatch.114:
  %v132 = sub i32 %v3, 2
  %v133 = icmp sle i32 %v3, 131
  %v134 = icmp sge i32 %v67, -2
  %v135 = and i1 %v133, %v134
  %v136 = icmp sle i32 %v67, 128
  %v137 = and i1 %v135, %v136
  %v138 = mul i32 %v132, -1
  %v139 = add i32 %v67, %v138
  %v140 = icmp sge i32 %v139, -2
  %v141 = and i1 %v137, %v140
  %v142 = icmp sle i32 %v3, 130
  %v143 = and i1 %v141, %v142
  %v158 = getelementptr [131 x i32], ptr %v34, i32 0, i32 1
  %v162 = getelementptr [131 x i32], ptr %v85, i32 0, i32 2
  br i1 %v143, label %offset.entry.114, label %while.body.2
offset.entry.114:
  %v147 = add i32 %v67, 2
  %v148 = getelementptr [131 x i32], ptr %v49, i32 0, i32 %v147
  %v155 = sub i32 %v3, 1
  %v156 = getelementptr i32, ptr %v158, i32 %v155
  br label %offset.fast.114
offset.fast.114:
  %v115 = phi i32 [ %merge2, %offset.entry.114 ], [ %v128, %offset.fast.114 ]
  %v145 = phi ptr [ %v158, %offset.entry.114 ], [ %v146, %offset.fast.114 ]
  %v149 = phi ptr [ %v148, %offset.entry.114 ], [ %v150, %offset.fast.114 ]
  %v153 = phi ptr [ %v162, %offset.entry.114 ], [ %v154, %offset.fast.114 ]
  %v119 = load i32, ptr %v145
  %v120 = add i32 %v115, %v119
  %v123 = load i32, ptr %v149
  %v126 = load i32, ptr %v153
  %v127 = mul i32 %v123, %v126
  %v128 = add i32 %v120, %v127
  %v146 = getelementptr i32, ptr %v145, i32 1
  %v150 = getelementptr i32, ptr %v149, i32 -1
  %v154 = getelementptr i32, ptr %v153, i32 1
  %v157 = icmp ne ptr %v146, %v156
  br i1 %v157, label %offset.fast.114, label %while.end.3

}
