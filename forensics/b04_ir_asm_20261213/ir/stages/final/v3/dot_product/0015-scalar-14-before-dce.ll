entry:
  call i32 @read()
  call i32 @read()
  icmp slt i32 0, 4096
  getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 0
  getelementptr i32, ptr %v152, i32 4096
  getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 0
  br label %while.body.0
while.body.0:
  phi i32 [ 0, %entry ], [ %v14, %while.body.0 ]
  phi ptr [ %v152, %entry ], [ %v154, %while.body.0 ]
  phi ptr [ %v157, %entry ], [ %v159, %while.body.0 ]
  store i32 %merge0, ptr %v153
  store i32 %merge0, ptr %v158
  add i32 %merge0, 1
  icmp slt i32 %v14, 4096
  getelementptr i32, ptr %v153, i64 1
  icmp ne ptr %v154, %v155
  getelementptr i32, ptr %v158, i64 1
  br i1 %v156, label %while.body.0, label %while.end.1
while.end.1:
  icmp slt i32 0, %v1
  icmp slt i32 0, %v3
  br i1 %v21, label %guard.positive.162, label %while.end.3
while.end.3:
  phi i32 [ 0, %while.end.1 ], [ %v169, %while.end.5.guard.168 ], [ %v220, %while.end.5.guard.219 ], [ 0, %while.body.2.guard.283 ]
  call i32 @write(i32 %merge8)
  ret i32 0
guard.positive.162:
  icmp slt i32 0, %v3
  br i1 %v290, label %guard.dispatch.160, label %while.body.2.guard.283
guard.dispatch.160:
  icmp sge i32 %v3, 8
  br i1 %v161, label %while.body.2.guard.163, label %while.body.2.guard.214
while.body.2.guard.163:
  phi i32 [ 0, %guard.dispatch.160 ], [ %v170, %while.end.5.guard.168 ]
  phi i32 [ 0, %guard.dispatch.160 ], [ %v169, %while.end.5.guard.168 ]
  icmp sge i32 %v3, 8
  br label %partial.46.guard.173
while.end.5.guard.168:
  phi i32 [ %v201, %partial.48.guard.185 ], [ %v211, %simd.tail.53.guard.203 ]
  add i32 %v164, 1
  icmp slt i32 %v170, %v1
  br i1 %v171, label %while.body.2.guard.163, label %while.end.3
partial.46.guard.173:
  phi i32 [ 0, %while.body.2.guard.163 ], [ %v182, %partial.46.guard.173 ]
  phi <8 x i32> [ <i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0>, %while.body.2.guard.163 ], [ %v181, %partial.46.guard.173 ]
  getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 %v174
  getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 %v174
  load <8 x i32>, ptr %v176, align 4
  load <8 x i32>, ptr %v177, align 4
  mul <8 x i32> %v178, %v179
  add <8 x i32> %v175, %v180
  add i32 %v174, 8
  sub i32 %v3, %v182
  icmp sge i32 %v183, 8
  br i1 %v184, label %partial.46.guard.173, label %partial.48.guard.185
partial.48.guard.185:
  extractelement <8 x i32> %v181, i32 0
  add i32 %v165, %v186
  extractelement <8 x i32> %v181, i32 1
  add i32 %v187, %v188
  extractelement <8 x i32> %v181, i32 2
  add i32 %v189, %v190
  extractelement <8 x i32> %v181, i32 3
  add i32 %v191, %v192
  extractelement <8 x i32> %v181, i32 4
  add i32 %v193, %v194
  extractelement <8 x i32> %v181, i32 5
  add i32 %v195, %v196
  extractelement <8 x i32> %v181, i32 6
  add i32 %v197, %v198
  extractelement <8 x i32> %v181, i32 7
  add i32 %v199, %v200
  icmp slt i32 %v182, %v3
  br i1 %v202, label %simd.tail.53.guard.203, label %while.end.5.guard.168
simd.tail.53.guard.203:
  phi i32 [ %v201, %partial.48.guard.185 ], [ %v211, %simd.tail.53.guard.203 ]
  phi i32 [ %v182, %partial.48.guard.185 ], [ %v212, %simd.tail.53.guard.203 ]
  getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 %v205
  load i32, ptr %v206
  getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 %v205
  load i32, ptr %v208
  mul i32 %v207, %v209
  add i32 %v204, %v210
  add i32 %v205, 1
  icmp slt i32 %v212, %v3
  br i1 %v213, label %simd.tail.53.guard.203, label %while.end.5.guard.168
while.body.2.guard.214:
  phi i32 [ 0, %guard.dispatch.160 ], [ %v221, %while.end.5.guard.219 ]
  phi i32 [ 0, %guard.dispatch.160 ], [ %v220, %while.end.5.guard.219 ]
  icmp sge i32 %v3, 8
  load i32, ptr %v152
  load i32, ptr %v157
  mul i32 %v224, %v225
  add i32 %v216, %v226
  add i32 0, 1
  icmp slt i32 1, %v3
  br i1 %v229, label %simd.short.98.guard.230, label %while.end.5.guard.219
while.end.5.guard.219:
  phi i32 [ %v227, %while.body.2.guard.214 ], [ %v236, %simd.short.98.guard.230 ], [ %v245, %simd.short.107.guard.239 ], [ %v254, %simd.short.116.guard.248 ], [ %v263, %simd.short.125.guard.257 ], [ %v272, %simd.short.134.guard.266 ], [ %v281, %simd.short.143.guard.275 ]
  add i32 %v215, 1
  icmp slt i32 %v221, %v1
  br i1 %v222, label %while.body.2.guard.214, label %while.end.3
simd.short.98.guard.230:
  getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 1
  load i32, ptr %v231
  getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 1
  load i32, ptr %v233
  mul i32 %v232, %v234
  add i32 %v227, %v235
  add i32 1, 1
  icmp slt i32 2, %v3
  br i1 %v238, label %simd.short.107.guard.239, label %while.end.5.guard.219
simd.short.107.guard.239:
  getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 2
  load i32, ptr %v240
  getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 2
  load i32, ptr %v242
  mul i32 %v241, %v243
  add i32 %v236, %v244
  add i32 2, 1
  icmp slt i32 3, %v3
  br i1 %v247, label %simd.short.116.guard.248, label %while.end.5.guard.219
simd.short.116.guard.248:
  getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 3
  load i32, ptr %v249
  getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 3
  load i32, ptr %v251
  mul i32 %v250, %v252
  add i32 %v245, %v253
  add i32 3, 1
  icmp slt i32 4, %v3
  br i1 %v256, label %simd.short.125.guard.257, label %while.end.5.guard.219
simd.short.125.guard.257:
  getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 4
  load i32, ptr %v258
  getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 4
  load i32, ptr %v260
  mul i32 %v259, %v261
  add i32 %v254, %v262
  add i32 4, 1
  icmp slt i32 5, %v3
  br i1 %v265, label %simd.short.134.guard.266, label %while.end.5.guard.219
simd.short.134.guard.266:
  getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 5
  load i32, ptr %v267
  getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 5
  load i32, ptr %v269
  mul i32 %v268, %v270
  add i32 %v263, %v271
  add i32 5, 1
  icmp slt i32 6, %v3
  br i1 %v274, label %simd.short.143.guard.275, label %while.end.5.guard.219
simd.short.143.guard.275:
  getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 6
  load i32, ptr %v276
  getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 6
  load i32, ptr %v278
  mul i32 %v277, %v279
  add i32 %v272, %v280
  add i32 6, 1
  br label %while.end.5.guard.219
while.body.2.guard.283:
  phi i32 [ 0, %guard.positive.162 ], [ %v288, %while.body.2.guard.283 ]
  add i32 %v284, 1
  icmp slt i32 %v288, %v1
  br i1 %v289, label %while.body.2.guard.283, label %while.end.3
