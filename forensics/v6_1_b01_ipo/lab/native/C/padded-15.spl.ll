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
  %v114 = sub i32 %v3, 2
  %v115 = icmp sle i32 %v3, 131
  %v116 = icmp sge i32 %v67, -2
  %v117 = and i1 %v115, %v116
  %v118 = icmp sle i32 %v67, 128
  %v119 = and i1 %v117, %v118
  %v120 = mul i32 %v114, -1
  %v121 = add i32 %v67, %v120
  %v122 = icmp sge i32 %v121, -2
  %v123 = and i1 %v119, %v122
  %v124 = icmp sle i32 %v3, 130
  %v125 = and i1 %v123, %v124
  br i1 %v125, label %fast.entry, label %slow.entry
fast.entry:
  %v203 = add i32 %v67, 2
  %v211 = sub i32 %v3, 1
  br i1 %v10, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %fast.entry ], [ %v100, %while.end.3 ]
  %merge2 = phi i32 [ 0, %fast.entry ], [ %merge19, %while.end.3 ]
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
  %v200 = getelementptr [131 x i32], ptr %v34, i32 0, i32 1
  %v204 = getelementptr [131 x i32], ptr %v49, i32 0, i32 %v203
  %v208 = getelementptr [131 x i32], ptr %v85, i32 0, i32 2
  %v212 = getelementptr i32, ptr %v200, i32 %v211
  br i1 %v70, label %while.body.2, label %while.end.3
while.body.2:
  %merge4 = phi i32 [ %merge2, %while.body.0 ], [ %v91, %while.body.2 ]
  %v201 = phi ptr [ %v200, %while.body.0 ], [ %v202, %while.body.2 ]
  %v205 = phi ptr [ %v204, %while.body.0 ], [ %v206, %while.body.2 ]
  %v209 = phi ptr [ %v208, %while.body.0 ], [ %v210, %while.body.2 ]
  %v76 = load i32, ptr %v201
  %v77 = add i32 %merge4, %v76
  %v83 = load i32, ptr %v205
  %v89 = load i32, ptr %v209
  %v90 = mul i32 %v83, %v89
  %v91 = add i32 %v77, %v90
  %v202 = getelementptr i32, ptr %v201, i32 1
  %v206 = getelementptr i32, ptr %v205, i32 -1
  %v210 = getelementptr i32, ptr %v209, i32 1
  %v213 = icmp ne ptr %v202, %v212
  br i1 %v213, label %while.body.2, label %while.end.3
while.end.3:
  %merge19 = phi i32 [ %merge2, %while.body.0 ], [ %v91, %while.body.2 ]
  %v100 = add i32 %merge0, 1
  %v103 = icmp slt i32 %v100, %v1
  br i1 %v103, label %while.body.0, label %while.end.1
while.end.1:
  %merge12 = phi i32 [ 0, %fast.entry ], [ %merge19, %while.end.3 ]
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
slow.entry:
  %v221 = sub i32 %v3, 1
  br i1 %v10, label %slow.while.body.0, label %slow.while.end.1
slow.while.body.0:
  %v126 = phi i32 [ 0, %slow.entry ], [ %v188, %slow.while.end.3 ]
  %v127 = phi i32 [ 0, %slow.entry ], [ %v187, %slow.while.end.3 ]
  %v128 = sext i32 %v126 to i64
  %v129 = mul i64 %v128, 2216757315
  %v130 = ashr i64 %v129, 36
  %v131 = trunc i64 %v130 to i32
  %v132 = ashr i32 %v126, 31
  %v133 = sub i32 %v131, %v132
  %v134 = mul i32 %v133, 31
  %v135 = sub i32 %v126, %v134
  %v136 = add i32 %v126, %v5
  %v137 = sext i32 %v136 to i64
  %v138 = mul i64 %v137, 2216757315
  %v139 = ashr i64 %v138, 36
  %v140 = trunc i64 %v139 to i32
  %v141 = ashr i32 %v136, 31
  %v142 = sub i32 %v140, %v141
  %v143 = mul i32 %v142, 31
  %v144 = sub i32 %v136, %v143
  %v145 = getelementptr [64 x [131 x i32]], ptr @spl.global.x, i32 0, i32 %v135
  %v147 = mul i64 %v128, 1808407283
  %v148 = ashr i64 %v147, 35
  %v149 = trunc i64 %v148 to i32
  %v151 = sub i32 %v149, %v132
  %v152 = mul i32 %v151, 19
  %v153 = sub i32 %v126, %v152
  %v154 = getelementptr [131 x i32], ptr %v145, i32 0, i32 %v153
  %v155 = add i32 %v126, %v127
  store i32 %v155, ptr %v154
  %v156 = getelementptr [64 x [131 x i32]], ptr @spl.global.y, i32 0, i32 %v144
  %v158 = mul i64 %v128, 2987803337
  %v159 = ashr i64 %v158, 36
  %v160 = trunc i64 %v159 to i32
  %v162 = sub i32 %v160, %v132
  %v163 = mul i32 %v162, 23
  %v164 = sub i32 %v126, %v163
  %v165 = getelementptr [131 x i32], ptr %v156, i32 0, i32 %v164
  %v166 = sub i32 %v126, %v127
  store i32 %v166, ptr %v165
  %v169 = getelementptr [64 x [131 x i32]], ptr @spl.global.x, i32 0, i32 %v144
  %v214 = getelementptr [131 x i32], ptr %v145, i32 0, i32 1
  %v218 = getelementptr [131 x i32], ptr %v169, i32 0, i32 2
  %v222 = getelementptr i32, ptr %v214, i32 %v221
  br i1 %v70, label %slow.while.body.2, label %slow.while.end.3
slow.while.body.2:
  %v170 = phi i32 [ %v127, %slow.while.body.0 ], [ %v183, %slow.while.body.2 ]
  %v172 = phi i32 [ %v67, %slow.while.body.0 ], [ %v185, %slow.while.body.2 ]
  %v215 = phi ptr [ %v214, %slow.while.body.0 ], [ %v216, %slow.while.body.2 ]
  %v219 = phi ptr [ %v218, %slow.while.body.0 ], [ %v220, %slow.while.body.2 ]
  %v174 = load i32, ptr %v215
  %v175 = add i32 %v170, %v174
  %v176 = add i32 %v172, 2
  %v177 = getelementptr [131 x i32], ptr %v156, i32 0, i32 %v176
  %v178 = load i32, ptr %v177
  %v181 = load i32, ptr %v219
  %v182 = mul i32 %v178, %v181
  %v183 = add i32 %v175, %v182
  %v185 = sub i32 %v172, 1
  %v216 = getelementptr i32, ptr %v215, i32 1
  %v220 = getelementptr i32, ptr %v219, i32 1
  %v223 = icmp ne ptr %v216, %v222
  br i1 %v223, label %slow.while.body.2, label %slow.while.end.3
slow.while.end.3:
  %v187 = phi i32 [ %v127, %slow.while.body.0 ], [ %v183, %slow.while.body.2 ]
  %v188 = add i32 %v126, 1
  %v189 = icmp slt i32 %v188, %v1
  br i1 %v189, label %slow.while.body.0, label %slow.while.end.1
slow.while.end.1:
  %v190 = phi i32 [ 0, %slow.entry ], [ %v187, %slow.while.end.3 ]
  %v191 = call i32 @write(i32 %v190)
  %v192 = getelementptr [64 x [131 x i32]], ptr @spl.global.x, i32 0, i32 0
  %v193 = getelementptr [131 x i32], ptr %v192, i32 0, i32 0
  %v194 = load i32, ptr %v193
  %v195 = call i32 @write(i32 %v194)
  %v196 = getelementptr [64 x [131 x i32]], ptr @spl.global.y, i32 0, i32 0
  %v197 = getelementptr [131 x i32], ptr %v196, i32 0, i32 1
  %v198 = load i32, ptr %v197
  %v199 = call i32 @write(i32 %v198)
  ret i32 0

}
