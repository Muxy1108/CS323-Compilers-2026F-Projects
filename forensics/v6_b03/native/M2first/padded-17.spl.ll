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
  %v113 = sub i32 %v3, 2
  %v114 = icmp sle i32 %v3, 321
  %v115 = icmp sge i32 %v67, 0
  %v116 = and i1 %v114, %v115
  %v117 = icmp sle i32 %v67, 320
  %v118 = and i1 %v116, %v117
  %v119 = mul i32 %v113, -1
  %v120 = add i32 %v67, %v119
  %v121 = icmp sge i32 %v120, 0
  %v122 = and i1 %v118, %v121
  %v123 = icmp sle i32 %v3, 318
  %v124 = and i1 %v122, %v123
  br i1 %v124, label %fast.entry, label %slow.entry
fast.entry:
  %v208 = sub i32 %v3, 1
  br i1 %v10, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %fast.entry ], [ %v99, %while.end.3 ]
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
  %v198 = getelementptr [321 x i32], ptr %v73, i32 0, i32 1
  %v201 = getelementptr [321 x i32], ptr %v79, i32 0, i32 %v67
  %v205 = getelementptr [321 x i32], ptr %v49, i32 0, i32 4
  %v209 = getelementptr i32, ptr %v198, i32 %v208
  br i1 %v70, label %while.body.2, label %while.end.3
while.body.2:
  %merge4 = phi i32 [ %merge2, %while.body.0 ], [ %v90, %while.body.2 ]
  %v199 = phi ptr [ %v198, %while.body.0 ], [ %v200, %while.body.2 ]
  %v202 = phi ptr [ %v201, %while.body.0 ], [ %v203, %while.body.2 ]
  %v206 = phi ptr [ %v205, %while.body.0 ], [ %v207, %while.body.2 ]
  %v76 = load i32, ptr %v199
  %v77 = add i32 %merge4, %v76
  %v82 = load i32, ptr %v202
  %v88 = load i32, ptr %v206
  %v89 = mul i32 %v82, %v88
  %v90 = add i32 %v77, %v89
  %v200 = getelementptr i32, ptr %v199, i32 1
  %v203 = getelementptr i32, ptr %v202, i32 -1
  %v207 = getelementptr i32, ptr %v206, i32 1
  %v210 = icmp ne ptr %v200, %v209
  br i1 %v210, label %while.body.2, label %while.end.3
while.end.3:
  %merge19 = phi i32 [ %merge2, %while.body.0 ], [ %v90, %while.body.2 ]
  %v99 = add i32 %merge0, 1
  %v102 = icmp slt i32 %v99, %v1
  br i1 %v102, label %while.body.0, label %while.end.1
while.end.1:
  %merge12 = phi i32 [ 0, %fast.entry ], [ %merge19, %while.end.3 ]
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
slow.entry:
  %v214 = sub i32 %v3, 1
  br i1 %v10, label %slow.while.body.0, label %slow.while.end.1
slow.while.body.0:
  %v125 = phi i32 [ 0, %slow.entry ], [ %v186, %slow.while.end.3 ]
  %v126 = phi i32 [ 0, %slow.entry ], [ %v185, %slow.while.end.3 ]
  %v127 = sext i32 %v125 to i64
  %v128 = mul i64 %v127, 2216757315
  %v129 = ashr i64 %v128, 36
  %v130 = trunc i64 %v129 to i32
  %v131 = ashr i32 %v125, 31
  %v132 = sub i32 %v130, %v131
  %v133 = mul i32 %v132, 31
  %v134 = sub i32 %v125, %v133
  %v135 = add i32 %v125, %v5
  %v136 = sext i32 %v135 to i64
  %v137 = mul i64 %v136, 2216757315
  %v138 = ashr i64 %v137, 36
  %v139 = trunc i64 %v138 to i32
  %v140 = ashr i32 %v135, 31
  %v141 = sub i32 %v139, %v140
  %v142 = mul i32 %v141, 31
  %v143 = sub i32 %v135, %v142
  %v144 = getelementptr [64 x [321 x i32]], ptr @spl.global.x, i32 0, i32 %v134
  %v146 = mul i64 %v127, 1808407283
  %v147 = ashr i64 %v146, 35
  %v148 = trunc i64 %v147 to i32
  %v150 = sub i32 %v148, %v131
  %v151 = mul i32 %v150, 19
  %v152 = sub i32 %v125, %v151
  %v153 = getelementptr [321 x i32], ptr %v144, i32 0, i32 %v152
  %v154 = add i32 %v125, %v126
  store i32 %v154, ptr %v153
  %v155 = getelementptr [64 x [321 x i32]], ptr @spl.global.y, i32 0, i32 %v143
  %v157 = mul i64 %v127, 2987803337
  %v158 = ashr i64 %v157, 36
  %v159 = trunc i64 %v158 to i32
  %v161 = sub i32 %v159, %v131
  %v162 = mul i32 %v161, 23
  %v163 = sub i32 %v125, %v162
  %v164 = getelementptr [321 x i32], ptr %v155, i32 0, i32 %v163
  %v165 = sub i32 %v125, %v126
  store i32 %v165, ptr %v164
  %v166 = getelementptr [64 x [321 x i32]], ptr @spl.global.y, i32 0, i32 %v134
  %v167 = getelementptr [64 x [321 x i32]], ptr @spl.global.x, i32 0, i32 %v143
  %v211 = getelementptr [321 x i32], ptr %v166, i32 0, i32 1
  %v215 = getelementptr i32, ptr %v211, i32 %v214
  br i1 %v70, label %slow.while.body.2, label %slow.while.end.3
slow.while.body.2:
  %v169 = phi i32 [ %v126, %slow.while.body.0 ], [ %v181, %slow.while.body.2 ]
  %v170 = phi i32 [ 1, %slow.while.body.0 ], [ %v182, %slow.while.body.2 ]
  %v171 = phi i32 [ %v67, %slow.while.body.0 ], [ %v183, %slow.while.body.2 ]
  %v212 = phi ptr [ %v211, %slow.while.body.0 ], [ %v213, %slow.while.body.2 ]
  %v173 = load i32, ptr %v212
  %v174 = add i32 %v169, %v173
  %v175 = getelementptr [321 x i32], ptr %v167, i32 0, i32 %v171
  %v176 = load i32, ptr %v175
  %v177 = add i32 %v170, 3
  %v178 = getelementptr [321 x i32], ptr %v155, i32 0, i32 %v177
  %v179 = load i32, ptr %v178
  %v180 = mul i32 %v176, %v179
  %v181 = add i32 %v174, %v180
  %v182 = add i32 %v170, 1
  %v183 = sub i32 %v171, 1
  %v213 = getelementptr i32, ptr %v212, i32 1
  %v216 = icmp ne ptr %v213, %v215
  br i1 %v216, label %slow.while.body.2, label %slow.while.end.3
slow.while.end.3:
  %v185 = phi i32 [ %v126, %slow.while.body.0 ], [ %v181, %slow.while.body.2 ]
  %v186 = add i32 %v125, 1
  %v187 = icmp slt i32 %v186, %v1
  br i1 %v187, label %slow.while.body.0, label %slow.while.end.1
slow.while.end.1:
  %v188 = phi i32 [ 0, %slow.entry ], [ %v185, %slow.while.end.3 ]
  %v189 = call i32 @write(i32 %v188)
  %v190 = getelementptr [64 x [321 x i32]], ptr @spl.global.x, i32 0, i32 0
  %v191 = getelementptr [321 x i32], ptr %v190, i32 0, i32 0
  %v192 = load i32, ptr %v191
  %v193 = call i32 @write(i32 %v192)
  %v194 = getelementptr [64 x [321 x i32]], ptr @spl.global.y, i32 0, i32 0
  %v195 = getelementptr [321 x i32], ptr %v194, i32 0, i32 1
  %v196 = load i32, ptr %v195
  %v197 = call i32 @write(i32 %v196)
  ret i32 0

}
