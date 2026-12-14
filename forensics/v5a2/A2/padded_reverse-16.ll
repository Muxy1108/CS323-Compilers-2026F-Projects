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
  %v115 = sub i32 %v3, 2
  %v116 = icmp sle i32 %v3, 193
  %v117 = icmp sge i32 %v67, -1
  %v118 = and i1 %v116, %v117
  %v119 = icmp sle i32 %v67, 191
  %v120 = and i1 %v118, %v119
  %v121 = mul i32 %v115, -1
  %v122 = add i32 %v67, %v121
  %v123 = icmp sge i32 %v122, -1
  %v124 = and i1 %v120, %v123
  %v125 = icmp sle i32 %v3, 191
  %v126 = and i1 %v124, %v125
  br i1 %v126, label %fast.entry, label %slow.entry
fast.entry:
  %v205 = add i32 %v67, 1
  %v213 = sub i32 %v3, 1
  br i1 %v10, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %fast.entry ], [ %v101, %while.end.3 ]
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
  %v202 = getelementptr [193 x i32], ptr %v49, i32 0, i32 1
  %v206 = getelementptr [193 x i32], ptr %v34, i32 0, i32 %v205
  %v210 = getelementptr [193 x i32], ptr %v49, i32 0, i32 3
  %v214 = getelementptr i32, ptr %v202, i32 %v213
  br i1 %v70, label %while.body.2, label %while.end.3
while.body.2:
  %merge4 = phi i32 [ %merge2, %while.body.0 ], [ %v92, %while.body.2 ]
  %v203 = phi ptr [ %v202, %while.body.0 ], [ %v204, %while.body.2 ]
  %v207 = phi ptr [ %v206, %while.body.0 ], [ %v208, %while.body.2 ]
  %v211 = phi ptr [ %v210, %while.body.0 ], [ %v212, %while.body.2 ]
  %v76 = load i32, ptr %v203
  %v77 = add i32 %merge4, %v76
  %v83 = load i32, ptr %v207
  %v84 = add i32 %v77, %v83
  %v90 = load i32, ptr %v211
  %v91 = mul i32 2, %v90
  %v92 = add i32 %v84, %v91
  %v204 = getelementptr i32, ptr %v203, i32 1
  %v208 = getelementptr i32, ptr %v207, i32 -1
  %v212 = getelementptr i32, ptr %v211, i32 1
  %v215 = icmp ne ptr %v204, %v214
  br i1 %v215, label %while.body.2, label %while.end.3
while.end.3:
  %merge19 = phi i32 [ %merge2, %while.body.0 ], [ %v92, %while.body.2 ]
  %v101 = add i32 %merge0, 1
  %v104 = icmp slt i32 %v101, %v1
  br i1 %v104, label %while.body.0, label %while.end.1
while.end.1:
  %merge12 = phi i32 [ 0, %fast.entry ], [ %merge19, %while.end.3 ]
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
slow.entry:
  %v219 = sub i32 %v3, 1
  br i1 %v10, label %slow.while.body.0, label %slow.while.end.1
slow.while.body.0:
  %v127 = phi i32 [ 0, %slow.entry ], [ %v190, %slow.while.end.3 ]
  %v128 = phi i32 [ 0, %slow.entry ], [ %v189, %slow.while.end.3 ]
  %v129 = sext i32 %v127 to i64
  %v130 = mul i64 %v129, 2216757315
  %v131 = ashr i64 %v130, 36
  %v132 = trunc i64 %v131 to i32
  %v133 = ashr i32 %v127, 31
  %v134 = sub i32 %v132, %v133
  %v135 = mul i32 %v134, 31
  %v136 = sub i32 %v127, %v135
  %v137 = add i32 %v127, %v5
  %v138 = sext i32 %v137 to i64
  %v139 = mul i64 %v138, 2216757315
  %v140 = ashr i64 %v139, 36
  %v141 = trunc i64 %v140 to i32
  %v142 = ashr i32 %v137, 31
  %v143 = sub i32 %v141, %v142
  %v144 = mul i32 %v143, 31
  %v145 = sub i32 %v137, %v144
  %v146 = getelementptr [64 x [193 x i32]], ptr @spl.global.x, i32 0, i32 %v136
  %v148 = mul i64 %v129, 1808407283
  %v149 = ashr i64 %v148, 35
  %v150 = trunc i64 %v149 to i32
  %v152 = sub i32 %v150, %v133
  %v153 = mul i32 %v152, 19
  %v154 = sub i32 %v127, %v153
  %v155 = getelementptr [193 x i32], ptr %v146, i32 0, i32 %v154
  %v156 = add i32 %v127, %v128
  store i32 %v156, ptr %v155
  %v157 = getelementptr [64 x [193 x i32]], ptr @spl.global.y, i32 0, i32 %v145
  %v159 = mul i64 %v129, 2987803337
  %v160 = ashr i64 %v159, 36
  %v161 = trunc i64 %v160 to i32
  %v163 = sub i32 %v161, %v133
  %v164 = mul i32 %v163, 23
  %v165 = sub i32 %v127, %v164
  %v166 = getelementptr [193 x i32], ptr %v157, i32 0, i32 %v165
  %v167 = sub i32 %v127, %v128
  store i32 %v167, ptr %v166
  %v216 = getelementptr [193 x i32], ptr %v157, i32 0, i32 1
  %v220 = getelementptr i32, ptr %v216, i32 %v219
  br i1 %v70, label %slow.while.body.2, label %slow.while.end.3
slow.while.body.2:
  %v171 = phi i32 [ %v128, %slow.while.body.0 ], [ %v185, %slow.while.body.2 ]
  %v172 = phi i32 [ 1, %slow.while.body.0 ], [ %v186, %slow.while.body.2 ]
  %v173 = phi i32 [ %v67, %slow.while.body.0 ], [ %v187, %slow.while.body.2 ]
  %v217 = phi ptr [ %v216, %slow.while.body.0 ], [ %v218, %slow.while.body.2 ]
  %v175 = load i32, ptr %v217
  %v176 = add i32 %v171, %v175
  %v177 = add i32 %v173, 1
  %v178 = getelementptr [193 x i32], ptr %v146, i32 0, i32 %v177
  %v179 = load i32, ptr %v178
  %v180 = add i32 %v176, %v179
  %v181 = add i32 %v172, 2
  %v182 = getelementptr [193 x i32], ptr %v157, i32 0, i32 %v181
  %v183 = load i32, ptr %v182
  %v184 = mul i32 2, %v183
  %v185 = add i32 %v180, %v184
  %v186 = add i32 %v172, 1
  %v187 = sub i32 %v173, 1
  %v218 = getelementptr i32, ptr %v217, i32 1
  %v221 = icmp ne ptr %v218, %v220
  br i1 %v221, label %slow.while.body.2, label %slow.while.end.3
slow.while.end.3:
  %v189 = phi i32 [ %v128, %slow.while.body.0 ], [ %v185, %slow.while.body.2 ]
  %v190 = add i32 %v127, 1
  %v191 = icmp slt i32 %v190, %v1
  br i1 %v191, label %slow.while.body.0, label %slow.while.end.1
slow.while.end.1:
  %v192 = phi i32 [ 0, %slow.entry ], [ %v189, %slow.while.end.3 ]
  %v193 = call i32 @write(i32 %v192)
  %v194 = getelementptr [64 x [193 x i32]], ptr @spl.global.x, i32 0, i32 0
  %v195 = getelementptr [193 x i32], ptr %v194, i32 0, i32 0
  %v196 = load i32, ptr %v195
  %v197 = call i32 @write(i32 %v196)
  %v198 = getelementptr [64 x [193 x i32]], ptr @spl.global.y, i32 0, i32 0
  %v199 = getelementptr [193 x i32], ptr %v198, i32 0, i32 1
  %v200 = load i32, ptr %v199
  %v201 = call i32 @write(i32 %v200)
  ret i32 0

}
