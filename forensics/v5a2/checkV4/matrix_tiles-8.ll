declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.left = global [64 x [64 x i32]] zeroinitializer
@spl.global.right = global [64 x [64 x i32]] zeroinitializer
@spl.global.out = global [64 x [64 x i32]] zeroinitializer


define i32 @main0() {
entry:
  %v60 = alloca i32
  %v61 = alloca i32
  %v62 = alloca i32
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v5 = call i32 @read()
  %v10 = add i32 %v3, 1
  %v14 = icmp slt i32 0, %v3
  br i1 %v14, label %while.body.0, label %while.end.1
while.body.0:
  %merge161 = phi i32 [ 0, %entry ], [ %v44, %while.end.3 ]
  %v300 = getelementptr [64 x [64 x i32]], ptr @spl.global.left, i32 0, i32 %merge161
  %v302 = mul i32 %merge161, 0
  %v304 = getelementptr [64 x [64 x i32]], ptr @spl.global.right, i32 0, i32 %merge161
  br i1 %v14, label %while.body.2, label %while.end.3
while.body.2:
  %merge2 = phi i32 [ 0, %while.body.0 ], [ %v319, %partial.297 ]
  %v320 = add i32 %merge2, 1
  %v321 = icmp slt i32 %v320, %v3
  br i1 %v321, label %partial.297, label %partial.298
while.end.3:
  %v44 = add i32 %merge161, 1
  %v47 = icmp slt i32 %v44, %v3
  br i1 %v47, label %while.body.0, label %while.end.1
while.end.1:
  %v50 = icmp slt i32 0, %v1
  br i1 %v50, label %while.body.4, label %while.end.5
while.body.4:
  %merge9 = phi i32 [ 0, %while.end.1 ], [ %v279, %matrix.i.exit.7 ]
  %merge117 = phi i32 [ 0, %while.end.1 ], [ %v277, %matrix.i.exit.7 ]
  %v51 = getelementptr [64 x [64 x i32]], ptr @spl.global.right, i32 0, i32 0
  %v54 = srem i32 %merge9, %v3
  %v55 = getelementptr [64 x i32], ptr %v51, i32 0, i32 %v54
  %v58 = sub i32 %merge9, %v5
  store i32 %v58, ptr %v55
  store i32 0, ptr %v61
  store i32 0, ptr %v62
  br i1 %v14, label %matrix.i.6, label %matrix.i.exit.7
matrix.i.6:
  %v69 = phi i32 [ 0, %while.body.4 ], [ %v68, %matrix.j.tile.exit.9 ]
  %v68 = add i32 %v69, 4
  %v71 = icmp slt i32 %v68, %v3
  %v72 = select i1 %v71, i32 %v68, i32 %v3
  %v73 = add i32 %v69, 1
  %v74 = icmp slt i32 %v73, %v72
  %v75 = select i1 %v74, i32 %v73, i32 %v69
  %v76 = add i32 %v69, 2
  %v77 = icmp slt i32 %v76, %v72
  %v78 = select i1 %v77, i32 %v76, i32 %v69
  %v79 = add i32 %v69, 3
  %v80 = icmp slt i32 %v79, %v72
  %v81 = select i1 %v80, i32 %v79, i32 %v69
  br i1 %v14, label %matrix.j.tile.8, label %matrix.j.tile.exit.9
matrix.j.tile.8:
  %v84 = phi i32 [ 0, %matrix.i.6 ], [ %v83, %matrix.scalar.j.exit.15 ]
  %v83 = add i32 %v84, 32
  %v86 = icmp slt i32 %v83, %v3
  %v87 = select i1 %v86, i32 %v83, i32 %v3
  %v88 = sub i32 %v87, %v84
  %v89 = srem i32 %v88, 8
  %v90 = sub i32 %v87, %v89
  store i32 %v84, ptr %v61
  %v91 = icmp slt i32 %v84, %v90
  br i1 %v91, label %matrix.vector.j.10, label %matrix.vector.j.exit.11
matrix.vector.j.10:
  %v93 = phi i32 [ %v84, %matrix.j.tile.8 ], [ %v92, %matrix.vector.4x8.k.exit.13 ]
  store i32 %v93, ptr %v61
  %v92 = add i32 %v93, 8
  store i32 0, ptr %v62
  %v94 = icmp slt i32 0, %v10
  br i1 %v94, label %matrix.vector.4x8.k.12, label %matrix.vector.4x8.k.exit.13
matrix.vector.4x8.k.12:
  %v96 = phi i32 [ 0, %matrix.vector.j.10 ], [ %v95, %matrix.vector.4x8.k.12 ]
  %v97 = phi <8 x i32> [ zeroinitializer, %matrix.vector.j.10 ], [ %v98, %matrix.vector.4x8.k.12 ]
  %v99 = phi <8 x i32> [ zeroinitializer, %matrix.vector.j.10 ], [ %v100, %matrix.vector.4x8.k.12 ]
  %v101 = phi <8 x i32> [ zeroinitializer, %matrix.vector.j.10 ], [ %v102, %matrix.vector.4x8.k.12 ]
  %v103 = phi <8 x i32> [ zeroinitializer, %matrix.vector.j.10 ], [ %v104, %matrix.vector.4x8.k.12 ]
  store i32 %v96, ptr %v62
  %v106 = getelementptr [64 x [64 x i32]], ptr @spl.global.right, i32 0, i32 %v96
  %v107 = load i32, ptr %v61
  %v108 = getelementptr [64 x i32], ptr %v106, i32 0, i32 %v107
  %v109 = load <8 x i32>, ptr %v108, align 4
  %v111 = getelementptr [64 x [64 x i32]], ptr @spl.global.left, i32 0, i32 %v69
  %v113 = getelementptr [64 x i32], ptr %v111, i32 0, i32 %v96
  %v114 = load i32, ptr %v113
  %v115 = insertelement <8 x i32> poison, i32 %v114, i32 0
  %v116 = shufflevector <8 x i32> %v115, <8 x i32> poison, <8 x i32> zeroinitializer
  %v117 = mul <8 x i32> %v116, %v109
  %v98 = add <8 x i32> %v97, %v117
  %v119 = getelementptr [64 x [64 x i32]], ptr @spl.global.left, i32 0, i32 %v75
  %v121 = getelementptr [64 x i32], ptr %v119, i32 0, i32 %v96
  %v122 = load i32, ptr %v121
  %v123 = insertelement <8 x i32> poison, i32 %v122, i32 0
  %v124 = shufflevector <8 x i32> %v123, <8 x i32> poison, <8 x i32> zeroinitializer
  %v125 = mul <8 x i32> %v124, %v109
  %v100 = add <8 x i32> %v99, %v125
  %v127 = getelementptr [64 x [64 x i32]], ptr @spl.global.left, i32 0, i32 %v78
  %v129 = getelementptr [64 x i32], ptr %v127, i32 0, i32 %v96
  %v130 = load i32, ptr %v129
  %v131 = insertelement <8 x i32> poison, i32 %v130, i32 0
  %v132 = shufflevector <8 x i32> %v131, <8 x i32> poison, <8 x i32> zeroinitializer
  %v133 = mul <8 x i32> %v132, %v109
  %v102 = add <8 x i32> %v101, %v133
  store i32 %v81, ptr %v60
  %v135 = getelementptr [64 x [64 x i32]], ptr @spl.global.left, i32 0, i32 %v81
  %v137 = getelementptr [64 x i32], ptr %v135, i32 0, i32 %v96
  %v138 = load i32, ptr %v137
  %v139 = insertelement <8 x i32> poison, i32 %v138, i32 0
  %v140 = shufflevector <8 x i32> %v139, <8 x i32> poison, <8 x i32> zeroinitializer
  %v141 = mul <8 x i32> %v140, %v109
  %v104 = add <8 x i32> %v103, %v141
  %v95 = add i32 %v96, 1
  %v142 = icmp slt i32 %v95, %v10
  br i1 %v142, label %matrix.vector.4x8.k.12, label %matrix.vector.4x8.k.exit.13
matrix.vector.4x8.k.exit.13:
  %v143 = phi i32 [ 0, %matrix.vector.j.10 ], [ %v95, %matrix.vector.4x8.k.12 ]
  %v144 = phi <8 x i32> [ zeroinitializer, %matrix.vector.j.10 ], [ %v98, %matrix.vector.4x8.k.12 ]
  %v145 = phi <8 x i32> [ zeroinitializer, %matrix.vector.j.10 ], [ %v100, %matrix.vector.4x8.k.12 ]
  %v146 = phi <8 x i32> [ zeroinitializer, %matrix.vector.j.10 ], [ %v102, %matrix.vector.4x8.k.12 ]
  %v147 = phi <8 x i32> [ zeroinitializer, %matrix.vector.j.10 ], [ %v104, %matrix.vector.4x8.k.12 ]
  store i32 %v143, ptr %v62
  %v149 = getelementptr [64 x [64 x i32]], ptr @spl.global.out, i32 0, i32 %v69
  %v150 = load i32, ptr %v61
  %v151 = getelementptr [64 x i32], ptr %v149, i32 0, i32 %v150
  store <8 x i32> %v144, ptr %v151, align 4
  %v153 = getelementptr [64 x [64 x i32]], ptr @spl.global.out, i32 0, i32 %v75
  %v155 = getelementptr [64 x i32], ptr %v153, i32 0, i32 %v150
  store <8 x i32> %v145, ptr %v155, align 4
  %v157 = getelementptr [64 x [64 x i32]], ptr @spl.global.out, i32 0, i32 %v78
  %v159 = getelementptr [64 x i32], ptr %v157, i32 0, i32 %v150
  store <8 x i32> %v146, ptr %v159, align 4
  store i32 %v81, ptr %v60
  %v161 = getelementptr [64 x [64 x i32]], ptr @spl.global.out, i32 0, i32 %v81
  %v163 = getelementptr [64 x i32], ptr %v161, i32 0, i32 %v150
  store <8 x i32> %v147, ptr %v163, align 4
  %v164 = icmp slt i32 %v92, %v90
  br i1 %v164, label %matrix.vector.j.10, label %matrix.vector.j.exit.11
matrix.vector.j.exit.11:
  store i32 %v90, ptr %v61
  %v166 = icmp slt i32 %v90, %v87
  br i1 %v166, label %matrix.scalar.j.14, label %matrix.scalar.j.exit.15
matrix.scalar.j.14:
  %v168 = phi i32 [ %v90, %matrix.vector.j.exit.11 ], [ %v167, %matrix.scalar.k.exit.23 ]
  store i32 %v168, ptr %v61
  %v167 = add i32 %v168, 1
  store i32 %v69, ptr %v60
  store i32 0, ptr %v62
  %v169 = icmp slt i32 0, %v10
  br i1 %v169, label %matrix.scalar.k.16, label %matrix.scalar.k.exit.17
matrix.scalar.k.16:
  %v171 = phi i32 [ 0, %matrix.scalar.j.14 ], [ %v170, %matrix.scalar.k.16 ]
  %v172 = phi i32 [ 0, %matrix.scalar.j.14 ], [ %v173, %matrix.scalar.k.16 ]
  store i32 %v171, ptr %v62
  %v174 = load i32, ptr %v60
  %v175 = getelementptr [64 x [64 x i32]], ptr @spl.global.left, i32 0, i32 %v174
  %v177 = getelementptr [64 x i32], ptr %v175, i32 0, i32 %v171
  %v178 = load i32, ptr %v177
  %v180 = getelementptr [64 x [64 x i32]], ptr @spl.global.right, i32 0, i32 %v171
  %v181 = load i32, ptr %v61
  %v182 = getelementptr [64 x i32], ptr %v180, i32 0, i32 %v181
  %v183 = load i32, ptr %v182, align 4
  %v184 = mul i32 %v178, %v183
  %v173 = add i32 %v172, %v184
  %v170 = add i32 %v171, 1
  %v185 = icmp slt i32 %v170, %v10
  br i1 %v185, label %matrix.scalar.k.16, label %matrix.scalar.k.exit.17
matrix.scalar.k.exit.17:
  %v187 = phi i32 [ 0, %matrix.scalar.j.14 ], [ %v173, %matrix.scalar.k.16 ]
  %v188 = load i32, ptr %v60
  %v189 = getelementptr [64 x [64 x i32]], ptr @spl.global.out, i32 0, i32 %v188
  %v190 = load i32, ptr %v61
  %v191 = getelementptr [64 x i32], ptr %v189, i32 0, i32 %v190
  store i32 %v187, ptr %v191
  store i32 %v75, ptr %v60
  store i32 0, ptr %v62
  br i1 %v169, label %matrix.scalar.k.18, label %matrix.scalar.k.exit.19
matrix.scalar.k.18:
  %v194 = phi i32 [ 0, %matrix.scalar.k.exit.17 ], [ %v193, %matrix.scalar.k.18 ]
  %v195 = phi i32 [ 0, %matrix.scalar.k.exit.17 ], [ %v196, %matrix.scalar.k.18 ]
  store i32 %v194, ptr %v62
  %v197 = load i32, ptr %v60
  %v198 = getelementptr [64 x [64 x i32]], ptr @spl.global.left, i32 0, i32 %v197
  %v200 = getelementptr [64 x i32], ptr %v198, i32 0, i32 %v194
  %v201 = load i32, ptr %v200
  %v203 = getelementptr [64 x [64 x i32]], ptr @spl.global.right, i32 0, i32 %v194
  %v204 = load i32, ptr %v61
  %v205 = getelementptr [64 x i32], ptr %v203, i32 0, i32 %v204
  %v206 = load i32, ptr %v205, align 4
  %v207 = mul i32 %v201, %v206
  %v196 = add i32 %v195, %v207
  %v193 = add i32 %v194, 1
  %v208 = icmp slt i32 %v193, %v10
  br i1 %v208, label %matrix.scalar.k.18, label %matrix.scalar.k.exit.19
matrix.scalar.k.exit.19:
  %v210 = phi i32 [ 0, %matrix.scalar.k.exit.17 ], [ %v196, %matrix.scalar.k.18 ]
  %v211 = load i32, ptr %v60
  %v212 = getelementptr [64 x [64 x i32]], ptr @spl.global.out, i32 0, i32 %v211
  %v213 = load i32, ptr %v61
  %v214 = getelementptr [64 x i32], ptr %v212, i32 0, i32 %v213
  store i32 %v210, ptr %v214
  store i32 %v78, ptr %v60
  store i32 0, ptr %v62
  br i1 %v169, label %matrix.scalar.k.20, label %matrix.scalar.k.exit.21
matrix.scalar.k.20:
  %v217 = phi i32 [ 0, %matrix.scalar.k.exit.19 ], [ %v216, %matrix.scalar.k.20 ]
  %v218 = phi i32 [ 0, %matrix.scalar.k.exit.19 ], [ %v219, %matrix.scalar.k.20 ]
  store i32 %v217, ptr %v62
  %v220 = load i32, ptr %v60
  %v221 = getelementptr [64 x [64 x i32]], ptr @spl.global.left, i32 0, i32 %v220
  %v223 = getelementptr [64 x i32], ptr %v221, i32 0, i32 %v217
  %v224 = load i32, ptr %v223
  %v226 = getelementptr [64 x [64 x i32]], ptr @spl.global.right, i32 0, i32 %v217
  %v227 = load i32, ptr %v61
  %v228 = getelementptr [64 x i32], ptr %v226, i32 0, i32 %v227
  %v229 = load i32, ptr %v228, align 4
  %v230 = mul i32 %v224, %v229
  %v219 = add i32 %v218, %v230
  %v216 = add i32 %v217, 1
  %v231 = icmp slt i32 %v216, %v10
  br i1 %v231, label %matrix.scalar.k.20, label %matrix.scalar.k.exit.21
matrix.scalar.k.exit.21:
  %v233 = phi i32 [ 0, %matrix.scalar.k.exit.19 ], [ %v219, %matrix.scalar.k.20 ]
  %v234 = load i32, ptr %v60
  %v235 = getelementptr [64 x [64 x i32]], ptr @spl.global.out, i32 0, i32 %v234
  %v236 = load i32, ptr %v61
  %v237 = getelementptr [64 x i32], ptr %v235, i32 0, i32 %v236
  store i32 %v233, ptr %v237
  store i32 %v81, ptr %v60
  store i32 0, ptr %v62
  br i1 %v169, label %matrix.scalar.k.22, label %matrix.scalar.k.exit.23
matrix.scalar.k.22:
  %v240 = phi i32 [ 0, %matrix.scalar.k.exit.21 ], [ %v239, %matrix.scalar.k.22 ]
  %v241 = phi i32 [ 0, %matrix.scalar.k.exit.21 ], [ %v242, %matrix.scalar.k.22 ]
  store i32 %v240, ptr %v62
  %v243 = load i32, ptr %v60
  %v244 = getelementptr [64 x [64 x i32]], ptr @spl.global.left, i32 0, i32 %v243
  %v246 = getelementptr [64 x i32], ptr %v244, i32 0, i32 %v240
  %v247 = load i32, ptr %v246
  %v249 = getelementptr [64 x [64 x i32]], ptr @spl.global.right, i32 0, i32 %v240
  %v250 = load i32, ptr %v61
  %v251 = getelementptr [64 x i32], ptr %v249, i32 0, i32 %v250
  %v252 = load i32, ptr %v251, align 4
  %v253 = mul i32 %v247, %v252
  %v242 = add i32 %v241, %v253
  %v239 = add i32 %v240, 1
  %v254 = icmp slt i32 %v239, %v10
  br i1 %v254, label %matrix.scalar.k.22, label %matrix.scalar.k.exit.23
matrix.scalar.k.exit.23:
  %v255 = phi i32 [ 0, %matrix.scalar.k.exit.21 ], [ %v239, %matrix.scalar.k.22 ]
  %v256 = phi i32 [ 0, %matrix.scalar.k.exit.21 ], [ %v242, %matrix.scalar.k.22 ]
  store i32 %v255, ptr %v62
  %v257 = load i32, ptr %v60
  %v258 = getelementptr [64 x [64 x i32]], ptr @spl.global.out, i32 0, i32 %v257
  %v259 = load i32, ptr %v61
  %v260 = getelementptr [64 x i32], ptr %v258, i32 0, i32 %v259
  store i32 %v256, ptr %v260
  %v261 = icmp slt i32 %v167, %v87
  br i1 %v261, label %matrix.scalar.j.14, label %matrix.scalar.j.exit.15
matrix.scalar.j.exit.15:
  %v262 = phi i32 [ %v90, %matrix.vector.j.exit.11 ], [ %v167, %matrix.scalar.k.exit.23 ]
  store i32 %v262, ptr %v61
  br i1 %v86, label %matrix.j.tile.8, label %matrix.j.tile.exit.9
matrix.j.tile.exit.9:
  br i1 %v71, label %matrix.i.6, label %matrix.i.exit.7
matrix.i.exit.7:
  store i32 %v3, ptr %v61
  store i32 %v10, ptr %v62
  %v269 = getelementptr [64 x [64 x i32]], ptr @spl.global.out, i32 0, i32 %v54
  %v272 = add i32 %merge9, %v5
  %v274 = srem i32 %v272, %v3
  %v275 = getelementptr [64 x i32], ptr %v269, i32 0, i32 %v274
  %v276 = load i32, ptr %v275
  %v277 = add i32 %merge117, %v276
  %v279 = add i32 %merge9, 1
  %v282 = icmp slt i32 %v279, %v1
  br i1 %v282, label %while.body.4, label %while.end.5
while.end.5:
  %merge36 = phi i32 [ 0, %while.end.1 ], [ %v277, %matrix.i.exit.7 ]
  %v284 = call i32 @write(i32 %merge36)
  %v285 = getelementptr [64 x [64 x i32]], ptr @spl.global.out, i32 0, i32 0
  %v286 = getelementptr [64 x i32], ptr %v285, i32 0, i32 0
  %v287 = load i32, ptr %v286
  %v288 = call i32 @write(i32 %v287)
  %v290 = sub i32 %v3, 1
  %v291 = getelementptr [64 x [64 x i32]], ptr @spl.global.out, i32 0, i32 %v290
  %v294 = getelementptr [64 x i32], ptr %v291, i32 0, i32 %v290
  %v295 = load i32, ptr %v294
  %v296 = call i32 @write(i32 %v295)
  ret i32 0
partial.297:
  %v301 = getelementptr [64 x i32], ptr %v300, i32 0, i32 %merge2
  %v303 = add i32 %v302, %merge2
  store i32 %v303, ptr %v301
  %v305 = getelementptr [64 x i32], ptr %v304, i32 0, i32 %merge2
  %v306 = mul i32 %merge2, 17
  %v307 = add i32 %merge161, %v306
  %v308 = add i32 %v307, 0
  store i32 %v308, ptr %v305
  %v311 = getelementptr [64 x i32], ptr %v300, i32 0, i32 %v320
  %v313 = add i32 %v302, %v320
  store i32 %v313, ptr %v311
  %v315 = getelementptr [64 x i32], ptr %v304, i32 0, i32 %v320
  %v316 = mul i32 %v320, 17
  %v317 = add i32 %merge161, %v316
  %v318 = add i32 %v317, 0
  store i32 %v318, ptr %v315
  %v319 = add i32 %v320, 1
  br label %while.body.2
partial.298:
  %v322 = icmp slt i32 %merge2, %v3
  br i1 %v322, label %partial.299, label %while.end.3
partial.299:
  %v324 = getelementptr [64 x i32], ptr %v300, i32 0, i32 %merge2
  %v326 = add i32 %v302, %merge2
  store i32 %v326, ptr %v324
  %v328 = getelementptr [64 x i32], ptr %v304, i32 0, i32 %merge2
  %v329 = mul i32 %merge2, 17
  %v330 = add i32 %merge161, %v329
  %v331 = add i32 %v330, 0
  store i32 %v331, ptr %v328
  br label %while.end.3

}
