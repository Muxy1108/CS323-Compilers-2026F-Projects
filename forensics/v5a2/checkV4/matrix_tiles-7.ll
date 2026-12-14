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
  %v57 = alloca i32
  %v58 = alloca i32
  %v59 = alloca i32
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v5 = call i32 @read()
  %v11 = icmp slt i32 0, %v3
  br i1 %v11, label %while.body.0, label %while.end.1
while.body.0:
  %merge138 = phi i32 [ 0, %entry ], [ %v41, %while.end.3 ]
  %v297 = getelementptr [64 x [64 x i32]], ptr @spl.global.left, i32 0, i32 %merge138
  %v299 = mul i32 %merge138, 0
  %v301 = getelementptr [64 x [64 x i32]], ptr @spl.global.right, i32 0, i32 %merge138
  br i1 %v11, label %while.body.2, label %while.end.3
while.body.2:
  %merge2 = phi i32 [ 0, %while.body.0 ], [ %v316, %partial.294 ]
  %v317 = add i32 %merge2, 1
  %v318 = icmp slt i32 %v317, %v3
  br i1 %v318, label %partial.294, label %partial.295
while.end.3:
  %v41 = add i32 %merge138, 1
  %v44 = icmp slt i32 %v41, %v3
  br i1 %v44, label %while.body.0, label %while.end.1
while.end.1:
  %v47 = icmp slt i32 0, %v1
  br i1 %v47, label %while.body.4, label %while.end.5
while.body.4:
  %merge9 = phi i32 [ 0, %while.end.1 ], [ %v276, %matrix.i.exit.7 ]
  %merge116 = phi i32 [ 0, %while.end.1 ], [ %v274, %matrix.i.exit.7 ]
  %v50 = srem i32 %merge9, %v3
  %v51 = getelementptr [64 x [64 x i32]], ptr @spl.global.left, i32 0, i32 %v50
  %v52 = getelementptr [64 x i32], ptr %v51, i32 0, i32 0
  %v55 = add i32 %merge9, %v5
  store i32 %v55, ptr %v52
  store i32 0, ptr %v58
  store i32 0, ptr %v59
  %v64 = icmp slt i32 2, %v3
  br i1 %v64, label %matrix.i.6, label %matrix.i.exit.7
matrix.i.6:
  %v66 = phi i32 [ 2, %while.body.4 ], [ %v65, %matrix.j.tile.exit.9 ]
  %v65 = add i32 %v66, 4
  %v68 = icmp slt i32 %v65, %v3
  %v69 = select i1 %v68, i32 %v65, i32 %v3
  %v70 = add i32 %v66, 1
  %v71 = icmp slt i32 %v70, %v69
  %v72 = select i1 %v71, i32 %v70, i32 %v66
  %v73 = add i32 %v66, 2
  %v74 = icmp slt i32 %v73, %v69
  %v75 = select i1 %v74, i32 %v73, i32 %v66
  %v76 = add i32 %v66, 3
  %v77 = icmp slt i32 %v76, %v69
  %v78 = select i1 %v77, i32 %v76, i32 %v66
  br i1 %v11, label %matrix.j.tile.8, label %matrix.j.tile.exit.9
matrix.j.tile.8:
  %v81 = phi i32 [ 0, %matrix.i.6 ], [ %v80, %matrix.scalar.j.exit.15 ]
  %v80 = add i32 %v81, 32
  %v83 = icmp slt i32 %v80, %v3
  %v84 = select i1 %v83, i32 %v80, i32 %v3
  %v85 = sub i32 %v84, %v81
  %v86 = srem i32 %v85, 8
  %v87 = sub i32 %v84, %v86
  store i32 %v81, ptr %v58
  %v88 = icmp slt i32 %v81, %v87
  br i1 %v88, label %matrix.vector.j.10, label %matrix.vector.j.exit.11
matrix.vector.j.10:
  %v90 = phi i32 [ %v81, %matrix.j.tile.8 ], [ %v89, %matrix.vector.4x8.k.exit.13 ]
  store i32 %v90, ptr %v58
  %v89 = add i32 %v90, 8
  store i32 0, ptr %v59
  br i1 %v11, label %matrix.vector.4x8.k.12, label %matrix.vector.4x8.k.exit.13
matrix.vector.4x8.k.12:
  %v93 = phi i32 [ 0, %matrix.vector.j.10 ], [ %v92, %matrix.vector.4x8.k.12 ]
  %v94 = phi <8 x i32> [ zeroinitializer, %matrix.vector.j.10 ], [ %v95, %matrix.vector.4x8.k.12 ]
  %v96 = phi <8 x i32> [ zeroinitializer, %matrix.vector.j.10 ], [ %v97, %matrix.vector.4x8.k.12 ]
  %v98 = phi <8 x i32> [ zeroinitializer, %matrix.vector.j.10 ], [ %v99, %matrix.vector.4x8.k.12 ]
  %v100 = phi <8 x i32> [ zeroinitializer, %matrix.vector.j.10 ], [ %v101, %matrix.vector.4x8.k.12 ]
  store i32 %v93, ptr %v59
  %v103 = getelementptr [64 x [64 x i32]], ptr @spl.global.right, i32 0, i32 %v93
  %v104 = load i32, ptr %v58
  %v105 = getelementptr [64 x i32], ptr %v103, i32 0, i32 %v104
  %v106 = load <8 x i32>, ptr %v105, align 4
  %v108 = getelementptr [64 x [64 x i32]], ptr @spl.global.left, i32 0, i32 %v66
  %v110 = getelementptr [64 x i32], ptr %v108, i32 0, i32 %v93
  %v111 = load i32, ptr %v110
  %v112 = insertelement <8 x i32> poison, i32 %v111, i32 0
  %v113 = shufflevector <8 x i32> %v112, <8 x i32> poison, <8 x i32> zeroinitializer
  %v114 = mul <8 x i32> %v113, %v106
  %v95 = add <8 x i32> %v94, %v114
  %v116 = getelementptr [64 x [64 x i32]], ptr @spl.global.left, i32 0, i32 %v72
  %v118 = getelementptr [64 x i32], ptr %v116, i32 0, i32 %v93
  %v119 = load i32, ptr %v118
  %v120 = insertelement <8 x i32> poison, i32 %v119, i32 0
  %v121 = shufflevector <8 x i32> %v120, <8 x i32> poison, <8 x i32> zeroinitializer
  %v122 = mul <8 x i32> %v121, %v106
  %v97 = add <8 x i32> %v96, %v122
  %v124 = getelementptr [64 x [64 x i32]], ptr @spl.global.left, i32 0, i32 %v75
  %v126 = getelementptr [64 x i32], ptr %v124, i32 0, i32 %v93
  %v127 = load i32, ptr %v126
  %v128 = insertelement <8 x i32> poison, i32 %v127, i32 0
  %v129 = shufflevector <8 x i32> %v128, <8 x i32> poison, <8 x i32> zeroinitializer
  %v130 = mul <8 x i32> %v129, %v106
  %v99 = add <8 x i32> %v98, %v130
  store i32 %v78, ptr %v57
  %v132 = getelementptr [64 x [64 x i32]], ptr @spl.global.left, i32 0, i32 %v78
  %v134 = getelementptr [64 x i32], ptr %v132, i32 0, i32 %v93
  %v135 = load i32, ptr %v134
  %v136 = insertelement <8 x i32> poison, i32 %v135, i32 0
  %v137 = shufflevector <8 x i32> %v136, <8 x i32> poison, <8 x i32> zeroinitializer
  %v138 = mul <8 x i32> %v137, %v106
  %v101 = add <8 x i32> %v100, %v138
  %v92 = add i32 %v93, 1
  %v139 = icmp slt i32 %v92, %v3
  br i1 %v139, label %matrix.vector.4x8.k.12, label %matrix.vector.4x8.k.exit.13
matrix.vector.4x8.k.exit.13:
  %v140 = phi i32 [ 0, %matrix.vector.j.10 ], [ %v92, %matrix.vector.4x8.k.12 ]
  %v141 = phi <8 x i32> [ zeroinitializer, %matrix.vector.j.10 ], [ %v95, %matrix.vector.4x8.k.12 ]
  %v142 = phi <8 x i32> [ zeroinitializer, %matrix.vector.j.10 ], [ %v97, %matrix.vector.4x8.k.12 ]
  %v143 = phi <8 x i32> [ zeroinitializer, %matrix.vector.j.10 ], [ %v99, %matrix.vector.4x8.k.12 ]
  %v144 = phi <8 x i32> [ zeroinitializer, %matrix.vector.j.10 ], [ %v101, %matrix.vector.4x8.k.12 ]
  store i32 %v140, ptr %v59
  %v146 = getelementptr [64 x [64 x i32]], ptr @spl.global.out, i32 0, i32 %v66
  %v147 = load i32, ptr %v58
  %v148 = getelementptr [64 x i32], ptr %v146, i32 0, i32 %v147
  store <8 x i32> %v141, ptr %v148, align 4
  %v150 = getelementptr [64 x [64 x i32]], ptr @spl.global.out, i32 0, i32 %v72
  %v152 = getelementptr [64 x i32], ptr %v150, i32 0, i32 %v147
  store <8 x i32> %v142, ptr %v152, align 4
  %v154 = getelementptr [64 x [64 x i32]], ptr @spl.global.out, i32 0, i32 %v75
  %v156 = getelementptr [64 x i32], ptr %v154, i32 0, i32 %v147
  store <8 x i32> %v143, ptr %v156, align 4
  store i32 %v78, ptr %v57
  %v158 = getelementptr [64 x [64 x i32]], ptr @spl.global.out, i32 0, i32 %v78
  %v160 = getelementptr [64 x i32], ptr %v158, i32 0, i32 %v147
  store <8 x i32> %v144, ptr %v160, align 4
  %v161 = icmp slt i32 %v89, %v87
  br i1 %v161, label %matrix.vector.j.10, label %matrix.vector.j.exit.11
matrix.vector.j.exit.11:
  store i32 %v87, ptr %v58
  %v163 = icmp slt i32 %v87, %v84
  br i1 %v163, label %matrix.scalar.j.14, label %matrix.scalar.j.exit.15
matrix.scalar.j.14:
  %v165 = phi i32 [ %v87, %matrix.vector.j.exit.11 ], [ %v164, %matrix.scalar.k.exit.23 ]
  store i32 %v165, ptr %v58
  %v164 = add i32 %v165, 1
  store i32 %v66, ptr %v57
  store i32 0, ptr %v59
  br i1 %v11, label %matrix.scalar.k.16, label %matrix.scalar.k.exit.17
matrix.scalar.k.16:
  %v168 = phi i32 [ 0, %matrix.scalar.j.14 ], [ %v167, %matrix.scalar.k.16 ]
  %v169 = phi i32 [ 0, %matrix.scalar.j.14 ], [ %v170, %matrix.scalar.k.16 ]
  store i32 %v168, ptr %v59
  %v171 = load i32, ptr %v57
  %v172 = getelementptr [64 x [64 x i32]], ptr @spl.global.left, i32 0, i32 %v171
  %v174 = getelementptr [64 x i32], ptr %v172, i32 0, i32 %v168
  %v175 = load i32, ptr %v174
  %v177 = getelementptr [64 x [64 x i32]], ptr @spl.global.right, i32 0, i32 %v168
  %v178 = load i32, ptr %v58
  %v179 = getelementptr [64 x i32], ptr %v177, i32 0, i32 %v178
  %v180 = load i32, ptr %v179, align 4
  %v181 = mul i32 %v175, %v180
  %v170 = add i32 %v169, %v181
  %v167 = add i32 %v168, 1
  %v182 = icmp slt i32 %v167, %v3
  br i1 %v182, label %matrix.scalar.k.16, label %matrix.scalar.k.exit.17
matrix.scalar.k.exit.17:
  %v184 = phi i32 [ 0, %matrix.scalar.j.14 ], [ %v170, %matrix.scalar.k.16 ]
  %v185 = load i32, ptr %v57
  %v186 = getelementptr [64 x [64 x i32]], ptr @spl.global.out, i32 0, i32 %v185
  %v187 = load i32, ptr %v58
  %v188 = getelementptr [64 x i32], ptr %v186, i32 0, i32 %v187
  store i32 %v184, ptr %v188
  store i32 %v72, ptr %v57
  store i32 0, ptr %v59
  br i1 %v11, label %matrix.scalar.k.18, label %matrix.scalar.k.exit.19
matrix.scalar.k.18:
  %v191 = phi i32 [ 0, %matrix.scalar.k.exit.17 ], [ %v190, %matrix.scalar.k.18 ]
  %v192 = phi i32 [ 0, %matrix.scalar.k.exit.17 ], [ %v193, %matrix.scalar.k.18 ]
  store i32 %v191, ptr %v59
  %v194 = load i32, ptr %v57
  %v195 = getelementptr [64 x [64 x i32]], ptr @spl.global.left, i32 0, i32 %v194
  %v197 = getelementptr [64 x i32], ptr %v195, i32 0, i32 %v191
  %v198 = load i32, ptr %v197
  %v200 = getelementptr [64 x [64 x i32]], ptr @spl.global.right, i32 0, i32 %v191
  %v201 = load i32, ptr %v58
  %v202 = getelementptr [64 x i32], ptr %v200, i32 0, i32 %v201
  %v203 = load i32, ptr %v202, align 4
  %v204 = mul i32 %v198, %v203
  %v193 = add i32 %v192, %v204
  %v190 = add i32 %v191, 1
  %v205 = icmp slt i32 %v190, %v3
  br i1 %v205, label %matrix.scalar.k.18, label %matrix.scalar.k.exit.19
matrix.scalar.k.exit.19:
  %v207 = phi i32 [ 0, %matrix.scalar.k.exit.17 ], [ %v193, %matrix.scalar.k.18 ]
  %v208 = load i32, ptr %v57
  %v209 = getelementptr [64 x [64 x i32]], ptr @spl.global.out, i32 0, i32 %v208
  %v210 = load i32, ptr %v58
  %v211 = getelementptr [64 x i32], ptr %v209, i32 0, i32 %v210
  store i32 %v207, ptr %v211
  store i32 %v75, ptr %v57
  store i32 0, ptr %v59
  br i1 %v11, label %matrix.scalar.k.20, label %matrix.scalar.k.exit.21
matrix.scalar.k.20:
  %v214 = phi i32 [ 0, %matrix.scalar.k.exit.19 ], [ %v213, %matrix.scalar.k.20 ]
  %v215 = phi i32 [ 0, %matrix.scalar.k.exit.19 ], [ %v216, %matrix.scalar.k.20 ]
  store i32 %v214, ptr %v59
  %v217 = load i32, ptr %v57
  %v218 = getelementptr [64 x [64 x i32]], ptr @spl.global.left, i32 0, i32 %v217
  %v220 = getelementptr [64 x i32], ptr %v218, i32 0, i32 %v214
  %v221 = load i32, ptr %v220
  %v223 = getelementptr [64 x [64 x i32]], ptr @spl.global.right, i32 0, i32 %v214
  %v224 = load i32, ptr %v58
  %v225 = getelementptr [64 x i32], ptr %v223, i32 0, i32 %v224
  %v226 = load i32, ptr %v225, align 4
  %v227 = mul i32 %v221, %v226
  %v216 = add i32 %v215, %v227
  %v213 = add i32 %v214, 1
  %v228 = icmp slt i32 %v213, %v3
  br i1 %v228, label %matrix.scalar.k.20, label %matrix.scalar.k.exit.21
matrix.scalar.k.exit.21:
  %v230 = phi i32 [ 0, %matrix.scalar.k.exit.19 ], [ %v216, %matrix.scalar.k.20 ]
  %v231 = load i32, ptr %v57
  %v232 = getelementptr [64 x [64 x i32]], ptr @spl.global.out, i32 0, i32 %v231
  %v233 = load i32, ptr %v58
  %v234 = getelementptr [64 x i32], ptr %v232, i32 0, i32 %v233
  store i32 %v230, ptr %v234
  store i32 %v78, ptr %v57
  store i32 0, ptr %v59
  br i1 %v11, label %matrix.scalar.k.22, label %matrix.scalar.k.exit.23
matrix.scalar.k.22:
  %v237 = phi i32 [ 0, %matrix.scalar.k.exit.21 ], [ %v236, %matrix.scalar.k.22 ]
  %v238 = phi i32 [ 0, %matrix.scalar.k.exit.21 ], [ %v239, %matrix.scalar.k.22 ]
  store i32 %v237, ptr %v59
  %v240 = load i32, ptr %v57
  %v241 = getelementptr [64 x [64 x i32]], ptr @spl.global.left, i32 0, i32 %v240
  %v243 = getelementptr [64 x i32], ptr %v241, i32 0, i32 %v237
  %v244 = load i32, ptr %v243
  %v246 = getelementptr [64 x [64 x i32]], ptr @spl.global.right, i32 0, i32 %v237
  %v247 = load i32, ptr %v58
  %v248 = getelementptr [64 x i32], ptr %v246, i32 0, i32 %v247
  %v249 = load i32, ptr %v248, align 4
  %v250 = mul i32 %v244, %v249
  %v239 = add i32 %v238, %v250
  %v236 = add i32 %v237, 1
  %v251 = icmp slt i32 %v236, %v3
  br i1 %v251, label %matrix.scalar.k.22, label %matrix.scalar.k.exit.23
matrix.scalar.k.exit.23:
  %v252 = phi i32 [ 0, %matrix.scalar.k.exit.21 ], [ %v236, %matrix.scalar.k.22 ]
  %v253 = phi i32 [ 0, %matrix.scalar.k.exit.21 ], [ %v239, %matrix.scalar.k.22 ]
  store i32 %v252, ptr %v59
  %v254 = load i32, ptr %v57
  %v255 = getelementptr [64 x [64 x i32]], ptr @spl.global.out, i32 0, i32 %v254
  %v256 = load i32, ptr %v58
  %v257 = getelementptr [64 x i32], ptr %v255, i32 0, i32 %v256
  store i32 %v253, ptr %v257
  %v258 = icmp slt i32 %v164, %v84
  br i1 %v258, label %matrix.scalar.j.14, label %matrix.scalar.j.exit.15
matrix.scalar.j.exit.15:
  %v259 = phi i32 [ %v87, %matrix.vector.j.exit.11 ], [ %v164, %matrix.scalar.k.exit.23 ]
  store i32 %v259, ptr %v58
  br i1 %v83, label %matrix.j.tile.8, label %matrix.j.tile.exit.9
matrix.j.tile.exit.9:
  br i1 %v68, label %matrix.i.6, label %matrix.i.exit.7
matrix.i.exit.7:
  store i32 %v3, ptr %v58
  store i32 %v3, ptr %v59
  %v266 = getelementptr [64 x [64 x i32]], ptr @spl.global.out, i32 0, i32 %v50
  %v271 = srem i32 %v55, %v3
  %v272 = getelementptr [64 x i32], ptr %v266, i32 0, i32 %v271
  %v273 = load i32, ptr %v272
  %v274 = add i32 %merge116, %v273
  %v276 = add i32 %merge9, 1
  %v279 = icmp slt i32 %v276, %v1
  br i1 %v279, label %while.body.4, label %while.end.5
while.end.5:
  %merge35 = phi i32 [ 0, %while.end.1 ], [ %v274, %matrix.i.exit.7 ]
  %v281 = call i32 @write(i32 %merge35)
  %v282 = getelementptr [64 x [64 x i32]], ptr @spl.global.out, i32 0, i32 0
  %v283 = getelementptr [64 x i32], ptr %v282, i32 0, i32 0
  %v284 = load i32, ptr %v283
  %v285 = call i32 @write(i32 %v284)
  %v287 = sub i32 %v3, 1
  %v288 = getelementptr [64 x [64 x i32]], ptr @spl.global.out, i32 0, i32 %v287
  %v291 = getelementptr [64 x i32], ptr %v288, i32 0, i32 %v287
  %v292 = load i32, ptr %v291
  %v293 = call i32 @write(i32 %v292)
  ret i32 0
partial.294:
  %v298 = getelementptr [64 x i32], ptr %v297, i32 0, i32 %merge2
  %v300 = add i32 %v299, %merge2
  store i32 %v300, ptr %v298
  %v302 = getelementptr [64 x i32], ptr %v301, i32 0, i32 %merge2
  %v303 = mul i32 %merge2, 13
  %v304 = add i32 %merge138, %v303
  %v305 = add i32 %v304, 0
  store i32 %v305, ptr %v302
  %v308 = getelementptr [64 x i32], ptr %v297, i32 0, i32 %v317
  %v310 = add i32 %v299, %v317
  store i32 %v310, ptr %v308
  %v312 = getelementptr [64 x i32], ptr %v301, i32 0, i32 %v317
  %v313 = mul i32 %v317, 13
  %v314 = add i32 %merge138, %v313
  %v315 = add i32 %v314, 0
  store i32 %v315, ptr %v312
  %v316 = add i32 %v317, 1
  br label %while.body.2
partial.295:
  %v319 = icmp slt i32 %merge2, %v3
  br i1 %v319, label %partial.296, label %while.end.3
partial.296:
  %v321 = getelementptr [64 x i32], ptr %v297, i32 0, i32 %merge2
  %v323 = add i32 %v299, %merge2
  store i32 %v323, ptr %v321
  %v325 = getelementptr [64 x i32], ptr %v301, i32 0, i32 %merge2
  %v326 = mul i32 %merge2, 13
  %v327 = add i32 %merge138, %v326
  %v328 = add i32 %v327, 0
  store i32 %v328, ptr %v325
  br label %while.end.3

}
