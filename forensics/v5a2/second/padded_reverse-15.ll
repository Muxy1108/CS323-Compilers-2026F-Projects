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
  br i1 %v70, label %offset.dispatch.115, label %while.end.3
while.body.2:
  %merge4 = phi i32 [ %merge2, %offset.dispatch.115 ], [ %v92, %while.body.2 ]
  %merge6 = phi i32 [ 1, %offset.dispatch.115 ], [ %v75, %while.body.2 ]
  %merge8 = phi i32 [ %v67, %offset.dispatch.115 ], [ %v96, %while.body.2 ]
  %v163 = phi ptr [ %v162, %offset.dispatch.115 ], [ %v164, %while.body.2 ]
  %v75 = add i32 %merge6, 1
  %v77 = load i32, ptr %v163
  %v78 = add i32 %merge4, %v77
  %v82 = add i32 %merge8, 2
  %v83 = getelementptr [131 x i32], ptr %v49, i32 0, i32 %v82
  %v84 = load i32, ptr %v83
  %v85 = add i32 %v78, %v84
  %v89 = add i32 %merge6, 3
  %v90 = getelementptr [131 x i32], ptr %v34, i32 0, i32 %v89
  %v91 = load i32, ptr %v90
  %v92 = add i32 %v85, %v91
  %v96 = sub i32 %merge8, 1
  %v99 = icmp slt i32 %v75, %v3
  %v164 = getelementptr i32, ptr %v163, i32 1
  br i1 %v99, label %while.body.2, label %while.end.3
while.end.3:
  %merge19 = phi i32 [ %merge2, %while.body.0 ], [ %v92, %while.body.2 ], [ %v130, %offset.fast.115 ]
  %v101 = add i32 %merge0, 1
  %v104 = icmp slt i32 %v101, %v1
  br i1 %v104, label %while.body.0, label %while.end.1
while.end.1:
  %merge12 = phi i32 [ 0, %entry ], [ %merge19, %while.end.3 ]
  %v106 = call i32 @write(i32 %merge12)
  %v107 = getelementptr [64 x [131 x i32]], ptr @spl.global.x, i32 0, i32 0
  %v108 = getelementptr [131 x i32], ptr %v107, i32 0, i32 0
  %v109 = load i32, ptr %v108
  %v110 = call i32 @write(i32 %v109)
  %v111 = getelementptr [64 x [131 x i32]], ptr @spl.global.y, i32 0, i32 0
  %v112 = getelementptr [131 x i32], ptr %v111, i32 0, i32 1
  %v113 = load i32, ptr %v112
  %v114 = call i32 @write(i32 %v113)
  ret i32 0
offset.dispatch.115:
  %v134 = sub i32 %v3, 2
  %v135 = icmp sle i32 %v3, 130
  %v136 = icmp sge i32 %v67, -2
  %v137 = and i1 %v135, %v136
  %v138 = icmp sle i32 %v67, 128
  %v139 = and i1 %v137, %v138
  %v140 = mul i32 %v134, -1
  %v141 = add i32 %v67, %v140
  %v142 = icmp sge i32 %v141, -2
  %v143 = and i1 %v139, %v142
  %v144 = icmp sle i32 %v3, 128
  %v145 = and i1 %v143, %v144
  %v162 = getelementptr [131 x i32], ptr %v34, i32 0, i32 2
  br i1 %v145, label %offset.entry.115, label %while.body.2
offset.entry.115:
  %v150 = add i32 %v67, 2
  %v151 = getelementptr [131 x i32], ptr %v49, i32 0, i32 %v150
  %v155 = getelementptr [131 x i32], ptr %v34, i32 0, i32 4
  %v158 = sub i32 %v3, 1
  %v159 = getelementptr i32, ptr %v162, i32 %v158
  br label %offset.fast.115
offset.fast.115:
  %v116 = phi i32 [ %merge2, %offset.entry.115 ], [ %v130, %offset.fast.115 ]
  %v148 = phi ptr [ %v162, %offset.entry.115 ], [ %v149, %offset.fast.115 ]
  %v152 = phi ptr [ %v151, %offset.entry.115 ], [ %v153, %offset.fast.115 ]
  %v156 = phi ptr [ %v155, %offset.entry.115 ], [ %v157, %offset.fast.115 ]
  %v121 = load i32, ptr %v148
  %v122 = add i32 %v116, %v121
  %v125 = load i32, ptr %v152
  %v126 = add i32 %v122, %v125
  %v129 = load i32, ptr %v156
  %v130 = add i32 %v126, %v129
  %v149 = getelementptr i32, ptr %v148, i32 1
  %v153 = getelementptr i32, ptr %v152, i32 -1
  %v157 = getelementptr i32, ptr %v156, i32 1
  %v160 = icmp ne ptr %v149, %v159
  br i1 %v160, label %offset.fast.115, label %while.end.3

}
