declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.x = global [64 x [193 x i32]] zeroinitializer
@spl.global.y = global [64 x [193 x i32]] zeroinitializer


define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v5 = call i32 @read()
  %v10 = icmp slt i32 0, %v1
  %v67 = add i32 %v3, %v5
  %v70 = icmp slt i32 1, %v3
  %v133 = sub i32 %v3, 2
  %v134 = icmp sle i32 %v3, 193
  %v135 = icmp sge i32 %v67, -1
  %v137 = icmp sle i32 %v67, 191
  %v143 = icmp sle i32 %v3, 191
  %v136 = and i1 %v134, %v135
  %v139 = mul i32 %v133, -1
  %v138 = and i1 %v136, %v137
  %v140 = add i32 %v67, %v139
  %v141 = icmp sge i32 %v140, -1
  %v142 = and i1 %v138, %v141
  %v144 = and i1 %v142, %v143
  br i1 %v10, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v101, %while.end.3 ]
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
  %v34 = getelementptr [64 x [193 x i32]], ptr @spl.global.x, i32 0, i32 %v20
  %v37 = mul i64 %v13, 1808407283
  %v38 = ashr i64 %v37, 35
  %v39 = trunc i64 %v38 to i32
  %v41 = sub i32 %v39, %v17
  %v42 = mul i32 %v41, 19
  %v43 = sub i32 %merge0, %v42
  %v44 = getelementptr [193 x i32], ptr %v34, i32 0, i32 %v43
  %v47 = add i32 %merge0, %merge2
  store i32 %v47, ptr %v44
  %v49 = getelementptr [64 x [193 x i32]], ptr @spl.global.y, i32 0, i32 %v32
  %v52 = mul i64 %v13, 2987803337
  %v53 = ashr i64 %v52, 36
  %v54 = trunc i64 %v53 to i32
  %v56 = sub i32 %v54, %v17
  %v57 = mul i32 %v56, 23
  %v58 = sub i32 %merge0, %v57
  %v59 = getelementptr [193 x i32], ptr %v49, i32 0, i32 %v58
  %v62 = sub i32 %merge0, %merge2
  store i32 %v62, ptr %v59
  br i1 %v70, label %offset.dispatch.115, label %while.end.3
offset.dispatch.115:
  %v159 = getelementptr [193 x i32], ptr %v49, i32 0, i32 1
  br i1 %v144, label %offset.entry.115, label %while.body.2
offset.entry.115:
  %v148 = add i32 %v67, 1
  %v149 = getelementptr [193 x i32], ptr %v34, i32 0, i32 %v148
  %v153 = getelementptr [193 x i32], ptr %v49, i32 0, i32 3
  %v156 = sub i32 %v3, 1
  %v157 = getelementptr i32, ptr %v159, i32 %v156
  br label %offset.fast.115
offset.fast.115:
  %v115 = phi i32 [ %merge2, %offset.entry.115 ], [ %v129, %offset.fast.115 ]
  %v146 = phi ptr [ %v159, %offset.entry.115 ], [ %v147, %offset.fast.115 ]
  %v150 = phi ptr [ %v149, %offset.entry.115 ], [ %v151, %offset.fast.115 ]
  %v154 = phi ptr [ %v153, %offset.entry.115 ], [ %v155, %offset.fast.115 ]
  %v119 = load i32, ptr %v146
  %v120 = add i32 %v115, %v119
  %v123 = load i32, ptr %v150
  %v124 = add i32 %v120, %v123
  %v127 = load i32, ptr %v154
  %v128 = mul i32 2, %v127
  %v129 = add i32 %v124, %v128
  %v147 = getelementptr i32, ptr %v146, i32 1
  %v151 = getelementptr i32, ptr %v150, i32 -1
  %v155 = getelementptr i32, ptr %v154, i32 1
  %v158 = icmp ne ptr %v147, %v157
  br i1 %v158, label %offset.fast.115, label %while.end.3
while.end.3:
  %merge19 = phi i32 [ %merge2, %while.body.0 ], [ %v92, %while.body.2 ], [ %v129, %offset.fast.115 ]
  %v101 = add i32 %merge0, 1
  %v104 = icmp slt i32 %v101, %v1
  br i1 %v104, label %while.body.0, label %while.end.1
while.end.1:
  %merge12 = phi i32 [ 0, %entry ], [ %merge19, %while.end.3 ]
  %v106 = call i32 @write(i32 %merge12)
  %v107 = getelementptr [64 x [193 x i32]], ptr @spl.global.x, i32 0, i32 0
  %v108 = getelementptr [193 x i32], ptr %v107, i32 0, i32 0
  %v109 = load i32, ptr %v108
  %v110 = call i32 @write(i32 %v109)
  %v111 = getelementptr [64 x [193 x i32]], ptr @spl.global.y, i32 0, i32 0
  %v112 = getelementptr [193 x i32], ptr %v111, i32 0, i32 1
  %v113 = load i32, ptr %v112
  %v114 = call i32 @write(i32 %v113)
  ret i32 0
while.body.2:
  %merge4 = phi i32 [ %merge2, %offset.dispatch.115 ], [ %v92, %while.body.2 ]
  %merge6 = phi i32 [ 1, %offset.dispatch.115 ], [ %v94, %while.body.2 ]
  %merge8 = phi i32 [ %v67, %offset.dispatch.115 ], [ %v96, %while.body.2 ]
  %v160 = phi ptr [ %v159, %offset.dispatch.115 ], [ %v161, %while.body.2 ]
  %v76 = load i32, ptr %v160
  %v77 = add i32 %merge4, %v76
  %v81 = add i32 %merge8, 1
  %v82 = getelementptr [193 x i32], ptr %v34, i32 0, i32 %v81
  %v83 = load i32, ptr %v82
  %v84 = add i32 %v77, %v83
  %v88 = add i32 %merge6, 2
  %v89 = getelementptr [193 x i32], ptr %v49, i32 0, i32 %v88
  %v90 = load i32, ptr %v89
  %v91 = mul i32 2, %v90
  %v92 = add i32 %v84, %v91
  %v94 = add i32 %merge6, 1
  %v96 = sub i32 %merge8, 1
  %v99 = icmp slt i32 %v94, %v3
  %v161 = getelementptr i32, ptr %v160, i32 1
  br i1 %v99, label %while.body.2, label %while.end.3

}
