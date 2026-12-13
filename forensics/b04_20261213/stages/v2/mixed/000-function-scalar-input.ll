entry:
  %v53 = alloca i32
  %v54 = alloca i32
  %v55 = alloca i32
  %v1 = call i32 @read()
  %v5 = icmp slt i32 0, %v1
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  %merge54 = phi i32 [ 0, %entry ], [ %v24, %while.end.3 ]
  %v9 = icmp slt i32 0, %v1
  br i1 %v9, label %while.body.2, label %while.end.3
while.body.2:
  %merge2 = phi i32 [ 0, %while.body.0 ], [ %v19, %while.body.2 ]
  %v11 = getelementptr [192 x [192 x i32]], ptr @spl.global.left, i32 0, i32 %merge54
  %v13 = getelementptr [192 x i32], ptr %v11, i32 0, i32 %merge2
  %v15 = mul i32 %merge54, 10
  %v17 = add i32 %v15, %merge2
  store i32 %v17, ptr %v13
  %v19 = add i32 %merge2, 1
  %v22 = icmp slt i32 %v19, %v1
  br i1 %v22, label %while.body.2, label %while.end.3
while.end.3:
  %v24 = add i32 %merge54, 1
  %v27 = icmp slt i32 %v24, %v1
  br i1 %v27, label %while.body.0, label %while.end.1
while.end.1:
  %v30 = icmp slt i32 0, %v1
  br i1 %v30, label %while.body.4, label %while.end.5
while.body.4:
  %merge55 = phi i32 [ 0, %while.end.1 ], [ %v49, %while.end.7 ]
  %v34 = icmp slt i32 0, %v1
  br i1 %v34, label %while.body.6, label %while.end.7
while.body.6:
  %merge9 = phi i32 [ 0, %while.body.4 ], [ %v44, %while.body.6 ]
  %v36 = getelementptr [192 x [192 x i32]], ptr @spl.global.right, i32 0, i32 %merge55
  %v38 = getelementptr [192 x i32], ptr %v36, i32 0, i32 %merge9
  %v41 = mul i32 %merge9, 2
  %v42 = add i32 %merge55, %v41
  store i32 %v42, ptr %v38
  %v44 = add i32 %merge9, 1
  %v47 = icmp slt i32 %v44, %v1
  br i1 %v47, label %while.body.6, label %while.end.7
while.end.7:
  %v49 = add i32 %merge55, 1
  %v52 = icmp slt i32 %v49, %v1
  br i1 %v52, label %while.body.4, label %while.end.5
while.end.5:
  store i32 0, ptr %v54
  store i32 0, ptr %v55
  %v60 = icmp slt i32 0, %v1
  br i1 %v60, label %matrix.i.8, label %matrix.i.exit.9
matrix.i.8:
  %v62 = phi i32 [ 0, %while.end.5 ], [ %v61, %matrix.j.tile.exit.11 ]
  %v61 = add i32 %v62, 4
  %v63 = add i32 %v62, 4
  %v64 = icmp slt i32 %v63, %v1
  %v65 = select i1 %v64, i32 %v63, i32 %v1
  %v66 = add i32 %v62, 1
  %v67 = icmp slt i32 %v66, %v65
  %v68 = select i1 %v67, i32 %v66, i32 %v62
  %v69 = add i32 %v62, 2
  %v70 = icmp slt i32 %v69, %v65
  %v71 = select i1 %v70, i32 %v69, i32 %v62
  %v72 = add i32 %v62, 3
  %v73 = icmp slt i32 %v72, %v65
  %v74 = select i1 %v73, i32 %v72, i32 %v62
  %v75 = icmp slt i32 0, %v1
  br i1 %v75, label %matrix.j.tile.10, label %matrix.j.tile.exit.11
matrix.j.tile.10:
  %v77 = phi i32 [ 0, %matrix.i.8 ], [ %v76, %matrix.scalar.j.exit.17 ]
  %v76 = add i32 %v77, 32
  %v78 = add i32 %v77, 32
  %v79 = icmp slt i32 %v78, %v1
  %v80 = select i1 %v79, i32 %v78, i32 %v1
  %v81 = sub i32 %v80, %v77
  %v82 = srem i32 %v81, 8
  %v83 = sub i32 %v80, %v82
  store i32 %v77, ptr %v54
  %v84 = icmp slt i32 %v77, %v83
  br i1 %v84, label %matrix.vector.j.12, label %matrix.vector.j.exit.13
matrix.vector.j.12:
  %v86 = phi i32 [ %v77, %matrix.j.tile.10 ], [ %v85, %matrix.vector.4x8.k.exit.15 ]
  store i32 %v86, ptr %v54
  %v85 = add i32 %v86, 8
  store i32 0, ptr %v55
  %v87 = icmp slt i32 0, %v1
  br i1 %v87, label %matrix.vector.4x8.k.14, label %matrix.vector.4x8.k.exit.15
matrix.vector.4x8.k.14:
  %v89 = phi i32 [ 0, %matrix.vector.j.12 ], [ %v88, %matrix.vector.4x8.k.14 ]
  %v90 = phi <8 x i32> [ zeroinitializer, %matrix.vector.j.12 ], [ %v91, %matrix.vector.4x8.k.14 ]
  %v92 = phi <8 x i32> [ zeroinitializer, %matrix.vector.j.12 ], [ %v93, %matrix.vector.4x8.k.14 ]
  %v94 = phi <8 x i32> [ zeroinitializer, %matrix.vector.j.12 ], [ %v95, %matrix.vector.4x8.k.14 ]
  %v96 = phi <8 x i32> [ zeroinitializer, %matrix.vector.j.12 ], [ %v97, %matrix.vector.4x8.k.14 ]
  store i32 %v89, ptr %v55
  %v99 = getelementptr [192 x [192 x i32]], ptr @spl.global.right, i32 0, i32 %v89
  %v100 = load i32, ptr %v54
  %v101 = getelementptr [192 x i32], ptr %v99, i32 0, i32 %v100
  %v102 = load <8 x i32>, ptr %v101, align 4
  %v104 = getelementptr [192 x [192 x i32]], ptr @spl.global.left, i32 0, i32 %v62
  %v106 = getelementptr [192 x i32], ptr %v104, i32 0, i32 %v89
  %v107 = load i32, ptr %v106
  %v108 = insertelement <8 x i32> poison, i32 %v107, i32 0
  %v109 = shufflevector <8 x i32> %v108, <8 x i32> poison, <8 x i32> zeroinitializer
  %v110 = mul <8 x i32> %v109, %v102
  %v91 = add <8 x i32> %v90, %v110
  %v112 = getelementptr [192 x [192 x i32]], ptr @spl.global.left, i32 0, i32 %v68
  %v114 = getelementptr [192 x i32], ptr %v112, i32 0, i32 %v89
  %v115 = load i32, ptr %v114
  %v116 = insertelement <8 x i32> poison, i32 %v115, i32 0
  %v117 = shufflevector <8 x i32> %v116, <8 x i32> poison, <8 x i32> zeroinitializer
  %v118 = mul <8 x i32> %v117, %v102
  %v93 = add <8 x i32> %v92, %v118
  %v120 = getelementptr [192 x [192 x i32]], ptr @spl.global.left, i32 0, i32 %v71
  %v122 = getelementptr [192 x i32], ptr %v120, i32 0, i32 %v89
  %v123 = load i32, ptr %v122
  %v124 = insertelement <8 x i32> poison, i32 %v123, i32 0
  %v125 = shufflevector <8 x i32> %v124, <8 x i32> poison, <8 x i32> zeroinitializer
  %v126 = mul <8 x i32> %v125, %v102
  %v95 = add <8 x i32> %v94, %v126
  store i32 %v74, ptr %v53
  %v128 = getelementptr [192 x [192 x i32]], ptr @spl.global.left, i32 0, i32 %v74
  %v130 = getelementptr [192 x i32], ptr %v128, i32 0, i32 %v89
  %v131 = load i32, ptr %v130
  %v132 = insertelement <8 x i32> poison, i32 %v131, i32 0
  %v133 = shufflevector <8 x i32> %v132, <8 x i32> poison, <8 x i32> zeroinitializer
  %v134 = mul <8 x i32> %v133, %v102
  %v97 = add <8 x i32> %v96, %v134
  %v88 = add i32 %v89, 1
  %v135 = icmp slt i32 %v88, %v1
  br i1 %v135, label %matrix.vector.4x8.k.14, label %matrix.vector.4x8.k.exit.15
matrix.vector.4x8.k.exit.15:
  %v136 = phi i32 [ 0, %matrix.vector.j.12 ], [ %v88, %matrix.vector.4x8.k.14 ]
  %v137 = phi <8 x i32> [ zeroinitializer, %matrix.vector.j.12 ], [ %v91, %matrix.vector.4x8.k.14 ]
  %v138 = phi <8 x i32> [ zeroinitializer, %matrix.vector.j.12 ], [ %v93, %matrix.vector.4x8.k.14 ]
  %v139 = phi <8 x i32> [ zeroinitializer, %matrix.vector.j.12 ], [ %v95, %matrix.vector.4x8.k.14 ]
  %v140 = phi <8 x i32> [ zeroinitializer, %matrix.vector.j.12 ], [ %v97, %matrix.vector.4x8.k.14 ]
  store i32 %v136, ptr %v55
  %v142 = getelementptr [192 x [192 x i32]], ptr @spl.global.product, i32 0, i32 %v62
  %v143 = load i32, ptr %v54
  %v144 = getelementptr [192 x i32], ptr %v142, i32 0, i32 %v143
  store <8 x i32> %v137, ptr %v144, align 4
  %v146 = getelementptr [192 x [192 x i32]], ptr @spl.global.product, i32 0, i32 %v68
  %v148 = getelementptr [192 x i32], ptr %v146, i32 0, i32 %v143
  store <8 x i32> %v138, ptr %v148, align 4
  %v150 = getelementptr [192 x [192 x i32]], ptr @spl.global.product, i32 0, i32 %v71
  %v152 = getelementptr [192 x i32], ptr %v150, i32 0, i32 %v143
  store <8 x i32> %v139, ptr %v152, align 4
  store i32 %v74, ptr %v53
  %v154 = getelementptr [192 x [192 x i32]], ptr @spl.global.product, i32 0, i32 %v74
  %v156 = getelementptr [192 x i32], ptr %v154, i32 0, i32 %v143
  store <8 x i32> %v140, ptr %v156, align 4
  %v157 = icmp slt i32 %v85, %v83
  br i1 %v157, label %matrix.vector.j.12, label %matrix.vector.j.exit.13
matrix.vector.j.exit.13:
  %v158 = phi i32 [ %v77, %matrix.j.tile.10 ], [ %v85, %matrix.vector.4x8.k.exit.15 ]
  store i32 %v83, ptr %v54
  %v159 = icmp slt i32 %v83, %v80
  br i1 %v159, label %matrix.scalar.j.16, label %matrix.scalar.j.exit.17
matrix.scalar.j.16:
  %v161 = phi i32 [ %v83, %matrix.vector.j.exit.13 ], [ %v160, %matrix.scalar.k.exit.25 ]
  store i32 %v161, ptr %v54
  %v160 = add i32 %v161, 1
  store i32 %v62, ptr %v53
  store i32 0, ptr %v55
  %v162 = icmp slt i32 0, %v1
  br i1 %v162, label %matrix.scalar.k.18, label %matrix.scalar.k.exit.19
matrix.scalar.k.18:
  %v164 = phi i32 [ 0, %matrix.scalar.j.16 ], [ %v163, %matrix.scalar.k.18 ]
  %v165 = phi i32 [ 0, %matrix.scalar.j.16 ], [ %v166, %matrix.scalar.k.18 ]
  store i32 %v164, ptr %v55
  %v167 = load i32, ptr %v53
  %v168 = getelementptr [192 x [192 x i32]], ptr @spl.global.left, i32 0, i32 %v167
  %v170 = getelementptr [192 x i32], ptr %v168, i32 0, i32 %v164
  %v171 = load i32, ptr %v170
  %v173 = getelementptr [192 x [192 x i32]], ptr @spl.global.right, i32 0, i32 %v164
  %v174 = load i32, ptr %v54
  %v175 = getelementptr [192 x i32], ptr %v173, i32 0, i32 %v174
  %v176 = load i32, ptr %v175, align 4
  %v177 = mul i32 %v171, %v176
  %v166 = add i32 %v165, %v177
  %v163 = add i32 %v164, 1
  %v178 = icmp slt i32 %v163, %v1
  br i1 %v178, label %matrix.scalar.k.18, label %matrix.scalar.k.exit.19
matrix.scalar.k.exit.19:
  %v179 = phi i32 [ 0, %matrix.scalar.j.16 ], [ %v163, %matrix.scalar.k.18 ]
  %v180 = phi i32 [ 0, %matrix.scalar.j.16 ], [ %v166, %matrix.scalar.k.18 ]
  %v181 = load i32, ptr %v53
  %v182 = getelementptr [192 x [192 x i32]], ptr @spl.global.product, i32 0, i32 %v181
  %v183 = load i32, ptr %v54
  %v184 = getelementptr [192 x i32], ptr %v182, i32 0, i32 %v183
  store i32 %v180, ptr %v184
  store i32 %v68, ptr %v53
  store i32 0, ptr %v55
  %v185 = icmp slt i32 0, %v1
  br i1 %v185, label %matrix.scalar.k.20, label %matrix.scalar.k.exit.21
matrix.scalar.k.20:
  %v187 = phi i32 [ 0, %matrix.scalar.k.exit.19 ], [ %v186, %matrix.scalar.k.20 ]
  %v188 = phi i32 [ 0, %matrix.scalar.k.exit.19 ], [ %v189, %matrix.scalar.k.20 ]
  store i32 %v187, ptr %v55
  %v190 = load i32, ptr %v53
  %v191 = getelementptr [192 x [192 x i32]], ptr @spl.global.left, i32 0, i32 %v190
  %v193 = getelementptr [192 x i32], ptr %v191, i32 0, i32 %v187
  %v194 = load i32, ptr %v193
  %v196 = getelementptr [192 x [192 x i32]], ptr @spl.global.right, i32 0, i32 %v187
  %v197 = load i32, ptr %v54
  %v198 = getelementptr [192 x i32], ptr %v196, i32 0, i32 %v197
  %v199 = load i32, ptr %v198, align 4
  %v200 = mul i32 %v194, %v199
  %v189 = add i32 %v188, %v200
  %v186 = add i32 %v187, 1
  %v201 = icmp slt i32 %v186, %v1
  br i1 %v201, label %matrix.scalar.k.20, label %matrix.scalar.k.exit.21
matrix.scalar.k.exit.21:
  %v202 = phi i32 [ 0, %matrix.scalar.k.exit.19 ], [ %v186, %matrix.scalar.k.20 ]
  %v203 = phi i32 [ 0, %matrix.scalar.k.exit.19 ], [ %v189, %matrix.scalar.k.20 ]
  %v204 = load i32, ptr %v53
  %v205 = getelementptr [192 x [192 x i32]], ptr @spl.global.product, i32 0, i32 %v204
  %v206 = load i32, ptr %v54
  %v207 = getelementptr [192 x i32], ptr %v205, i32 0, i32 %v206
  store i32 %v203, ptr %v207
  store i32 %v71, ptr %v53
  store i32 0, ptr %v55
  %v208 = icmp slt i32 0, %v1
  br i1 %v208, label %matrix.scalar.k.22, label %matrix.scalar.k.exit.23
matrix.scalar.k.22:
  %v210 = phi i32 [ 0, %matrix.scalar.k.exit.21 ], [ %v209, %matrix.scalar.k.22 ]
  %v211 = phi i32 [ 0, %matrix.scalar.k.exit.21 ], [ %v212, %matrix.scalar.k.22 ]
  store i32 %v210, ptr %v55
  %v213 = load i32, ptr %v53
  %v214 = getelementptr [192 x [192 x i32]], ptr @spl.global.left, i32 0, i32 %v213
  %v216 = getelementptr [192 x i32], ptr %v214, i32 0, i32 %v210
  %v217 = load i32, ptr %v216
  %v219 = getelementptr [192 x [192 x i32]], ptr @spl.global.right, i32 0, i32 %v210
  %v220 = load i32, ptr %v54
  %v221 = getelementptr [192 x i32], ptr %v219, i32 0, i32 %v220
  %v222 = load i32, ptr %v221, align 4
  %v223 = mul i32 %v217, %v222
  %v212 = add i32 %v211, %v223
  %v209 = add i32 %v210, 1
  %v224 = icmp slt i32 %v209, %v1
  br i1 %v224, label %matrix.scalar.k.22, label %matrix.scalar.k.exit.23
matrix.scalar.k.exit.23:
  %v225 = phi i32 [ 0, %matrix.scalar.k.exit.21 ], [ %v209, %matrix.scalar.k.22 ]
  %v226 = phi i32 [ 0, %matrix.scalar.k.exit.21 ], [ %v212, %matrix.scalar.k.22 ]
  %v227 = load i32, ptr %v53
  %v228 = getelementptr [192 x [192 x i32]], ptr @spl.global.product, i32 0, i32 %v227
  %v229 = load i32, ptr %v54
  %v230 = getelementptr [192 x i32], ptr %v228, i32 0, i32 %v229
  store i32 %v226, ptr %v230
  store i32 %v74, ptr %v53
  store i32 0, ptr %v55
  %v231 = icmp slt i32 0, %v1
  br i1 %v231, label %matrix.scalar.k.24, label %matrix.scalar.k.exit.25
matrix.scalar.k.24:
  %v233 = phi i32 [ 0, %matrix.scalar.k.exit.23 ], [ %v232, %matrix.scalar.k.24 ]
  %v234 = phi i32 [ 0, %matrix.scalar.k.exit.23 ], [ %v235, %matrix.scalar.k.24 ]
  store i32 %v233, ptr %v55
  %v236 = load i32, ptr %v53
  %v237 = getelementptr [192 x [192 x i32]], ptr @spl.global.left, i32 0, i32 %v236
  %v239 = getelementptr [192 x i32], ptr %v237, i32 0, i32 %v233
  %v240 = load i32, ptr %v239
  %v242 = getelementptr [192 x [192 x i32]], ptr @spl.global.right, i32 0, i32 %v233
  %v243 = load i32, ptr %v54
  %v244 = getelementptr [192 x i32], ptr %v242, i32 0, i32 %v243
  %v245 = load i32, ptr %v244, align 4
  %v246 = mul i32 %v240, %v245
  %v235 = add i32 %v234, %v246
  %v232 = add i32 %v233, 1
  %v247 = icmp slt i32 %v232, %v1
  br i1 %v247, label %matrix.scalar.k.24, label %matrix.scalar.k.exit.25
matrix.scalar.k.exit.25:
  %v248 = phi i32 [ 0, %matrix.scalar.k.exit.23 ], [ %v232, %matrix.scalar.k.24 ]
  %v249 = phi i32 [ 0, %matrix.scalar.k.exit.23 ], [ %v235, %matrix.scalar.k.24 ]
  store i32 %v248, ptr %v55
  %v250 = load i32, ptr %v53
  %v251 = getelementptr [192 x [192 x i32]], ptr @spl.global.product, i32 0, i32 %v250
  %v252 = load i32, ptr %v54
  %v253 = getelementptr [192 x i32], ptr %v251, i32 0, i32 %v252
  store i32 %v249, ptr %v253
  %v254 = icmp slt i32 %v160, %v80
  br i1 %v254, label %matrix.scalar.j.16, label %matrix.scalar.j.exit.17
matrix.scalar.j.exit.17:
  %v255 = phi i32 [ %v83, %matrix.vector.j.exit.13 ], [ %v160, %matrix.scalar.k.exit.25 ]
  store i32 %v255, ptr %v54
  %v256 = icmp slt i32 %v76, %v1
  br i1 %v256, label %matrix.j.tile.10, label %matrix.j.tile.exit.11
matrix.j.tile.exit.11:
  %v257 = icmp slt i32 %v61, %v1
  br i1 %v257, label %matrix.i.8, label %matrix.i.exit.9
matrix.i.exit.9:
  store i32 %v1, ptr %v54
  store i32 %v1, ptr %v55
  %v258 = getelementptr [192 x [192 x i32]], ptr @spl.global.product, i32 0, i32 0
  %v259 = getelementptr [192 x i32], ptr %v258, i32 0, i32 1
  %v260 = load i32, ptr %v259
  %v261 = call i32 @write(i32 %v260)
  %v263 = sub i32 %v1, 1
  %v264 = getelementptr [192 x [192 x i32]], ptr @spl.global.product, i32 0, i32 %v263
  %v265 = getelementptr [192 x i32], ptr %v264, i32 0, i32 0
  %v266 = load i32, ptr %v265
  %v267 = call i32 @write(i32 %v266)
  %v269 = sub i32 %v1, 1
  %v270 = getelementptr [192 x [192 x i32]], ptr @spl.global.product, i32 0, i32 %v269
  %v272 = sub i32 %v1, 1
  %v273 = getelementptr [192 x i32], ptr %v270, i32 0, i32 %v272
  %v274 = load i32, ptr %v273
  %v275 = call i32 @write(i32 %v274)
  %v278 = icmp slt i32 0, 3000000
  br i1 %v278, label %while.body.26, label %while.end.27
while.body.26:
  %merge34 = phi i32 [ 0, %matrix.i.exit.9 ], [ %v285, %while.body.26 ]
  %merge33 = phi i32 [ 0, %matrix.i.exit.9 ], [ %v283, %while.body.26 ]
  %v282 = mul i32 %merge34, %v1
  %v283 = add i32 %merge33, %v282
  %v285 = add i32 %merge34, 1
  %v287 = icmp slt i32 %v285, 3000000
  br i1 %v287, label %while.body.26, label %while.end.27
while.end.27:
  %merge36 = phi i32 [ 0, %matrix.i.exit.9 ], [ %v283, %while.body.26 ]
  %v289 = call i32 @write(i32 %merge36)
  ret i32 0
