entry:
  alloca i32
  alloca i32
  alloca i32
  call i32 @read()
  icmp slt i32 0, %v1
  icmp slt i32 0, %v1
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  phi i32 [ 0, %entry ], [ %v24, %while.end.3 ]
  getelementptr [192 x [192 x i32]], ptr @spl.global.left, i32 0, i32 %merge54
  mul i32 %merge54, 10
  getelementptr [192 x [192 x i32]], ptr @spl.global.left, i32 0, i32 %merge54
  mul i32 %merge54, 10
  br i1 %v9, label %while.body.2, label %while.end.3
while.body.2:
  phi i32 [ 0, %while.body.0 ], [ %v302, %partial.290 ]
  add i32 %merge2, 1
  icmp slt i32 %v303, %v1
  br i1 %v304, label %partial.290, label %partial.291
while.end.3:
  add i32 %merge54, 1
  icmp slt i32 %v24, %v1
  br i1 %v27, label %while.body.0, label %while.end.1
while.end.1:
  icmp slt i32 0, %v1
  icmp slt i32 0, %v1
  br i1 %v30, label %while.body.4, label %while.end.5
while.body.4:
  phi i32 [ 0, %while.end.1 ], [ %v49, %while.end.7 ]
  getelementptr [192 x [192 x i32]], ptr @spl.global.right, i32 0, i32 %merge55
  getelementptr [192 x [192 x i32]], ptr @spl.global.right, i32 0, i32 %merge55
  br i1 %v34, label %while.body.6, label %while.end.7
while.body.6:
  phi i32 [ 0, %while.body.4 ], [ %v323, %partial.311 ]
  add i32 %merge9, 1
  icmp slt i32 %v324, %v1
  br i1 %v325, label %partial.311, label %partial.312
while.end.7:
  add i32 %merge55, 1
  icmp slt i32 %v49, %v1
  br i1 %v52, label %while.body.4, label %while.end.5
while.end.5:
  store i32 0, ptr %v54
  store i32 0, ptr %v55
  icmp slt i32 0, %v1
  br i1 %v60, label %matrix.i.8, label %matrix.i.exit.9
matrix.i.8:
  phi i32 [ 0, %while.end.5 ], [ %v61, %matrix.j.tile.exit.11 ]
  add i32 %v62, 4
  add i32 %v62, 4
  icmp slt i32 %v63, %v1
  select i1 %v64, i32 %v63, i32 %v1
  add i32 %v62, 1
  icmp slt i32 %v66, %v65
  select i1 %v67, i32 %v66, i32 %v62
  add i32 %v62, 2
  icmp slt i32 %v69, %v65
  select i1 %v70, i32 %v69, i32 %v62
  add i32 %v62, 3
  icmp slt i32 %v72, %v65
  select i1 %v73, i32 %v72, i32 %v62
  icmp slt i32 0, %v1
  br i1 %v75, label %matrix.j.tile.10, label %matrix.j.tile.exit.11
matrix.j.tile.10:
  phi i32 [ 0, %matrix.i.8 ], [ %v76, %matrix.scalar.j.exit.17 ]
  add i32 %v77, 32
  add i32 %v77, 32
  icmp slt i32 %v78, %v1
  select i1 %v79, i32 %v78, i32 %v1
  sub i32 %v80, %v77
  srem i32 %v81, 8
  sub i32 %v80, %v82
  store i32 %v77, ptr %v54
  icmp slt i32 %v77, %v83
  br i1 %v84, label %matrix.vector.j.12, label %matrix.vector.j.exit.13
matrix.vector.j.12:
  phi i32 [ %v77, %matrix.j.tile.10 ], [ %v85, %matrix.vector.4x8.k.exit.15 ]
  store i32 %v86, ptr %v54
  add i32 %v86, 8
  store i32 0, ptr %v55
  icmp slt i32 0, %v1
  br i1 %v87, label %matrix.vector.4x8.k.14, label %matrix.vector.4x8.k.exit.15
matrix.vector.4x8.k.14:
  phi i32 [ 0, %matrix.vector.j.12 ], [ %v88, %matrix.vector.4x8.k.14 ]
  phi <8 x i32> [ zeroinitializer, %matrix.vector.j.12 ], [ %v91, %matrix.vector.4x8.k.14 ]
  phi <8 x i32> [ zeroinitializer, %matrix.vector.j.12 ], [ %v93, %matrix.vector.4x8.k.14 ]
  phi <8 x i32> [ zeroinitializer, %matrix.vector.j.12 ], [ %v95, %matrix.vector.4x8.k.14 ]
  phi <8 x i32> [ zeroinitializer, %matrix.vector.j.12 ], [ %v97, %matrix.vector.4x8.k.14 ]
  store i32 %v89, ptr %v55
  getelementptr [192 x [192 x i32]], ptr @spl.global.right, i32 0, i32 %v89
  load i32, ptr %v54
  getelementptr [192 x i32], ptr %v99, i32 0, i32 %v100
  load <8 x i32>, ptr %v101, align 4
  getelementptr [192 x [192 x i32]], ptr @spl.global.left, i32 0, i32 %v62
  getelementptr [192 x i32], ptr %v104, i32 0, i32 %v89
  load i32, ptr %v106
  insertelement <8 x i32> poison, i32 %v107, i32 0
  shufflevector <8 x i32> %v108, <8 x i32> poison, <8 x i32> zeroinitializer
  mul <8 x i32> %v109, %v102
  add <8 x i32> %v90, %v110
  getelementptr [192 x [192 x i32]], ptr @spl.global.left, i32 0, i32 %v68
  getelementptr [192 x i32], ptr %v112, i32 0, i32 %v89
  load i32, ptr %v114
  insertelement <8 x i32> poison, i32 %v115, i32 0
  shufflevector <8 x i32> %v116, <8 x i32> poison, <8 x i32> zeroinitializer
  mul <8 x i32> %v117, %v102
  add <8 x i32> %v92, %v118
  getelementptr [192 x [192 x i32]], ptr @spl.global.left, i32 0, i32 %v71
  getelementptr [192 x i32], ptr %v120, i32 0, i32 %v89
  load i32, ptr %v122
  insertelement <8 x i32> poison, i32 %v123, i32 0
  shufflevector <8 x i32> %v124, <8 x i32> poison, <8 x i32> zeroinitializer
  mul <8 x i32> %v125, %v102
  add <8 x i32> %v94, %v126
  store i32 %v74, ptr %v53
  getelementptr [192 x [192 x i32]], ptr @spl.global.left, i32 0, i32 %v74
  getelementptr [192 x i32], ptr %v128, i32 0, i32 %v89
  load i32, ptr %v130
  insertelement <8 x i32> poison, i32 %v131, i32 0
  shufflevector <8 x i32> %v132, <8 x i32> poison, <8 x i32> zeroinitializer
  mul <8 x i32> %v133, %v102
  add <8 x i32> %v96, %v134
  add i32 %v89, 1
  icmp slt i32 %v88, %v1
  br i1 %v135, label %matrix.vector.4x8.k.14, label %matrix.vector.4x8.k.exit.15
matrix.vector.4x8.k.exit.15:
  phi i32 [ 0, %matrix.vector.j.12 ], [ %v88, %matrix.vector.4x8.k.14 ]
  phi <8 x i32> [ zeroinitializer, %matrix.vector.j.12 ], [ %v91, %matrix.vector.4x8.k.14 ]
  phi <8 x i32> [ zeroinitializer, %matrix.vector.j.12 ], [ %v93, %matrix.vector.4x8.k.14 ]
  phi <8 x i32> [ zeroinitializer, %matrix.vector.j.12 ], [ %v95, %matrix.vector.4x8.k.14 ]
  phi <8 x i32> [ zeroinitializer, %matrix.vector.j.12 ], [ %v97, %matrix.vector.4x8.k.14 ]
  store i32 %v136, ptr %v55
  getelementptr [192 x [192 x i32]], ptr @spl.global.product, i32 0, i32 %v62
  load i32, ptr %v54
  getelementptr [192 x i32], ptr %v142, i32 0, i32 %v143
  store <8 x i32> %v137, ptr %v144, align 4
  getelementptr [192 x [192 x i32]], ptr @spl.global.product, i32 0, i32 %v68
  getelementptr [192 x i32], ptr %v146, i32 0, i32 %v143
  store <8 x i32> %v138, ptr %v148, align 4
  getelementptr [192 x [192 x i32]], ptr @spl.global.product, i32 0, i32 %v71
  getelementptr [192 x i32], ptr %v150, i32 0, i32 %v143
  store <8 x i32> %v139, ptr %v152, align 4
  store i32 %v74, ptr %v53
  getelementptr [192 x [192 x i32]], ptr @spl.global.product, i32 0, i32 %v74
  getelementptr [192 x i32], ptr %v154, i32 0, i32 %v143
  store <8 x i32> %v140, ptr %v156, align 4
  icmp slt i32 %v85, %v83
  br i1 %v157, label %matrix.vector.j.12, label %matrix.vector.j.exit.13
matrix.vector.j.exit.13:
  phi i32 [ %v77, %matrix.j.tile.10 ], [ %v85, %matrix.vector.4x8.k.exit.15 ]
  store i32 %v83, ptr %v54
  icmp slt i32 %v83, %v80
  br i1 %v159, label %matrix.scalar.j.16, label %matrix.scalar.j.exit.17
matrix.scalar.j.16:
  phi i32 [ %v83, %matrix.vector.j.exit.13 ], [ %v160, %matrix.scalar.k.exit.25 ]
  store i32 %v161, ptr %v54
  add i32 %v161, 1
  store i32 %v62, ptr %v53
  store i32 0, ptr %v55
  icmp slt i32 0, %v1
  br i1 %v162, label %matrix.scalar.k.18, label %matrix.scalar.k.exit.19
matrix.scalar.k.18:
  phi i32 [ 0, %matrix.scalar.j.16 ], [ %v163, %matrix.scalar.k.18 ]
  phi i32 [ 0, %matrix.scalar.j.16 ], [ %v166, %matrix.scalar.k.18 ]
  store i32 %v164, ptr %v55
  load i32, ptr %v53
  getelementptr [192 x [192 x i32]], ptr @spl.global.left, i32 0, i32 %v167
  getelementptr [192 x i32], ptr %v168, i32 0, i32 %v164
  load i32, ptr %v170
  getelementptr [192 x [192 x i32]], ptr @spl.global.right, i32 0, i32 %v164
  load i32, ptr %v54
  getelementptr [192 x i32], ptr %v173, i32 0, i32 %v174
  load i32, ptr %v175, align 4
  mul i32 %v171, %v176
  add i32 %v165, %v177
  add i32 %v164, 1
  icmp slt i32 %v163, %v1
  br i1 %v178, label %matrix.scalar.k.18, label %matrix.scalar.k.exit.19
matrix.scalar.k.exit.19:
  phi i32 [ 0, %matrix.scalar.j.16 ], [ %v163, %matrix.scalar.k.18 ]
  phi i32 [ 0, %matrix.scalar.j.16 ], [ %v166, %matrix.scalar.k.18 ]
  load i32, ptr %v53
  getelementptr [192 x [192 x i32]], ptr @spl.global.product, i32 0, i32 %v181
  load i32, ptr %v54
  getelementptr [192 x i32], ptr %v182, i32 0, i32 %v183
  store i32 %v180, ptr %v184
  store i32 %v68, ptr %v53
  store i32 0, ptr %v55
  icmp slt i32 0, %v1
  br i1 %v185, label %matrix.scalar.k.20, label %matrix.scalar.k.exit.21
matrix.scalar.k.20:
  phi i32 [ 0, %matrix.scalar.k.exit.19 ], [ %v186, %matrix.scalar.k.20 ]
  phi i32 [ 0, %matrix.scalar.k.exit.19 ], [ %v189, %matrix.scalar.k.20 ]
  store i32 %v187, ptr %v55
  load i32, ptr %v53
  getelementptr [192 x [192 x i32]], ptr @spl.global.left, i32 0, i32 %v190
  getelementptr [192 x i32], ptr %v191, i32 0, i32 %v187
  load i32, ptr %v193
  getelementptr [192 x [192 x i32]], ptr @spl.global.right, i32 0, i32 %v187
  load i32, ptr %v54
  getelementptr [192 x i32], ptr %v196, i32 0, i32 %v197
  load i32, ptr %v198, align 4
  mul i32 %v194, %v199
  add i32 %v188, %v200
  add i32 %v187, 1
  icmp slt i32 %v186, %v1
  br i1 %v201, label %matrix.scalar.k.20, label %matrix.scalar.k.exit.21
matrix.scalar.k.exit.21:
  phi i32 [ 0, %matrix.scalar.k.exit.19 ], [ %v186, %matrix.scalar.k.20 ]
  phi i32 [ 0, %matrix.scalar.k.exit.19 ], [ %v189, %matrix.scalar.k.20 ]
  load i32, ptr %v53
  getelementptr [192 x [192 x i32]], ptr @spl.global.product, i32 0, i32 %v204
  load i32, ptr %v54
  getelementptr [192 x i32], ptr %v205, i32 0, i32 %v206
  store i32 %v203, ptr %v207
  store i32 %v71, ptr %v53
  store i32 0, ptr %v55
  icmp slt i32 0, %v1
  br i1 %v208, label %matrix.scalar.k.22, label %matrix.scalar.k.exit.23
matrix.scalar.k.22:
  phi i32 [ 0, %matrix.scalar.k.exit.21 ], [ %v209, %matrix.scalar.k.22 ]
  phi i32 [ 0, %matrix.scalar.k.exit.21 ], [ %v212, %matrix.scalar.k.22 ]
  store i32 %v210, ptr %v55
  load i32, ptr %v53
  getelementptr [192 x [192 x i32]], ptr @spl.global.left, i32 0, i32 %v213
  getelementptr [192 x i32], ptr %v214, i32 0, i32 %v210
  load i32, ptr %v216
  getelementptr [192 x [192 x i32]], ptr @spl.global.right, i32 0, i32 %v210
  load i32, ptr %v54
  getelementptr [192 x i32], ptr %v219, i32 0, i32 %v220
  load i32, ptr %v221, align 4
  mul i32 %v217, %v222
  add i32 %v211, %v223
  add i32 %v210, 1
  icmp slt i32 %v209, %v1
  br i1 %v224, label %matrix.scalar.k.22, label %matrix.scalar.k.exit.23
matrix.scalar.k.exit.23:
  phi i32 [ 0, %matrix.scalar.k.exit.21 ], [ %v209, %matrix.scalar.k.22 ]
  phi i32 [ 0, %matrix.scalar.k.exit.21 ], [ %v212, %matrix.scalar.k.22 ]
  load i32, ptr %v53
  getelementptr [192 x [192 x i32]], ptr @spl.global.product, i32 0, i32 %v227
  load i32, ptr %v54
  getelementptr [192 x i32], ptr %v228, i32 0, i32 %v229
  store i32 %v226, ptr %v230
  store i32 %v74, ptr %v53
  store i32 0, ptr %v55
  icmp slt i32 0, %v1
  br i1 %v231, label %matrix.scalar.k.24, label %matrix.scalar.k.exit.25
matrix.scalar.k.24:
  phi i32 [ 0, %matrix.scalar.k.exit.23 ], [ %v232, %matrix.scalar.k.24 ]
  phi i32 [ 0, %matrix.scalar.k.exit.23 ], [ %v235, %matrix.scalar.k.24 ]
  store i32 %v233, ptr %v55
  load i32, ptr %v53
  getelementptr [192 x [192 x i32]], ptr @spl.global.left, i32 0, i32 %v236
  getelementptr [192 x i32], ptr %v237, i32 0, i32 %v233
  load i32, ptr %v239
  getelementptr [192 x [192 x i32]], ptr @spl.global.right, i32 0, i32 %v233
  load i32, ptr %v54
  getelementptr [192 x i32], ptr %v242, i32 0, i32 %v243
  load i32, ptr %v244, align 4
  mul i32 %v240, %v245
  add i32 %v234, %v246
  add i32 %v233, 1
  icmp slt i32 %v232, %v1
  br i1 %v247, label %matrix.scalar.k.24, label %matrix.scalar.k.exit.25
matrix.scalar.k.exit.25:
  phi i32 [ 0, %matrix.scalar.k.exit.23 ], [ %v232, %matrix.scalar.k.24 ]
  phi i32 [ 0, %matrix.scalar.k.exit.23 ], [ %v235, %matrix.scalar.k.24 ]
  store i32 %v248, ptr %v55
  load i32, ptr %v53
  getelementptr [192 x [192 x i32]], ptr @spl.global.product, i32 0, i32 %v250
  load i32, ptr %v54
  getelementptr [192 x i32], ptr %v251, i32 0, i32 %v252
  store i32 %v249, ptr %v253
  icmp slt i32 %v160, %v80
  br i1 %v254, label %matrix.scalar.j.16, label %matrix.scalar.j.exit.17
matrix.scalar.j.exit.17:
  phi i32 [ %v83, %matrix.vector.j.exit.13 ], [ %v160, %matrix.scalar.k.exit.25 ]
  store i32 %v255, ptr %v54
  icmp slt i32 %v76, %v1
  br i1 %v256, label %matrix.j.tile.10, label %matrix.j.tile.exit.11
matrix.j.tile.exit.11:
  icmp slt i32 %v61, %v1
  br i1 %v257, label %matrix.i.8, label %matrix.i.exit.9
matrix.i.exit.9:
  store i32 %v1, ptr %v54
  store i32 %v1, ptr %v55
  getelementptr [192 x [192 x i32]], ptr @spl.global.product, i32 0, i32 0
  getelementptr [192 x i32], ptr %v258, i32 0, i32 1
  load i32, ptr %v259
  call i32 @write(i32 %v260)
  sub i32 %v1, 1
  getelementptr [192 x [192 x i32]], ptr @spl.global.product, i32 0, i32 %v263
  getelementptr [192 x i32], ptr %v264, i32 0, i32 0
  load i32, ptr %v265
  call i32 @write(i32 %v266)
  sub i32 %v1, 1
  getelementptr [192 x [192 x i32]], ptr @spl.global.product, i32 0, i32 %v269
  sub i32 %v1, 1
  getelementptr [192 x i32], ptr %v270, i32 0, i32 %v272
  load i32, ptr %v273
  call i32 @write(i32 %v274)
  icmp slt i32 0, 3000000
  br i1 %v278, label %while.body.26, label %while.end.27
while.body.26:
  phi i32 [ 0, %matrix.i.exit.9 ], [ %v340, %partial.332 ]
  phi i32 [ 0, %matrix.i.exit.9 ], [ %v339, %partial.332 ]
  add i32 %merge34, 1
  icmp slt i32 %v341, 3000000
  br i1 %v342, label %partial.332, label %partial.333
while.end.27:
  phi i32 [ 0, %matrix.i.exit.9 ], [ %merge33, %partial.333 ], [ %v345, %partial.334 ]
  call i32 @write(i32 %merge36)
  ret i32 0
partial.290:
  getelementptr [192 x i32], ptr %v293, i32 0, i32 %merge2
  add i32 %v295, %merge2
  store i32 %v296, ptr %v294
  add i32 %merge2, 1
  getelementptr [192 x i32], ptr %v298, i32 0, i32 %v297
  add i32 %v300, %v297
  store i32 %v301, ptr %v299
  add i32 %v297, 1
  br label %while.body.2
partial.291:
  icmp slt i32 %merge2, %v1
  br i1 %v305, label %partial.292, label %while.end.3
partial.292:
  getelementptr [192 x [192 x i32]], ptr @spl.global.left, i32 0, i32 %merge54
  getelementptr [192 x i32], ptr %v306, i32 0, i32 %merge2
  mul i32 %merge54, 10
  add i32 %v308, %merge2
  store i32 %v309, ptr %v307
  add i32 %merge2, 1
  br label %while.end.3
partial.311:
  getelementptr [192 x i32], ptr %v314, i32 0, i32 %merge9
  mul i32 %merge9, 2
  add i32 %merge55, %v316
  store i32 %v317, ptr %v315
  add i32 %merge9, 1
  getelementptr [192 x i32], ptr %v319, i32 0, i32 %v318
  mul i32 %v318, 2
  add i32 %merge55, %v321
  store i32 %v322, ptr %v320
  add i32 %v318, 1
  br label %while.body.6
partial.312:
  icmp slt i32 %merge9, %v1
  br i1 %v326, label %partial.313, label %while.end.7
partial.313:
  getelementptr [192 x [192 x i32]], ptr @spl.global.right, i32 0, i32 %merge55
  getelementptr [192 x i32], ptr %v327, i32 0, i32 %merge9
  mul i32 %merge9, 2
  add i32 %merge55, %v329
  store i32 %v330, ptr %v328
  add i32 %merge9, 1
  br label %while.end.7
partial.332:
  mul i32 %merge34, %v1
  add i32 %merge33, %v335
  add i32 %merge34, 1
  mul i32 %v337, %v1
  add i32 %v336, %v338
  add i32 %v337, 1
  br label %while.body.26
partial.333:
  icmp slt i32 %merge34, 3000000
  br i1 %v343, label %partial.334, label %while.end.27
partial.334:
  mul i32 %merge34, %v1
  add i32 %merge33, %v344
  add i32 %merge34, 1
  br label %while.end.27
