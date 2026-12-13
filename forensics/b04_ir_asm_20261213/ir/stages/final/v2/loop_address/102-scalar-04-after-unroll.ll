entry:
  call i32 @read()
  call i32 @read()
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 0, i32 0
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 0, i32 1
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 0, i32 2
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 0, i32 3
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 0, i32 4
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 0, i32 5
  br label %while.body.0
while.body.0:
  store i32 0, ptr %v188
  store i32 0, ptr %v191
  store i32 0, ptr %v194
  store i32 0, ptr %v197
  store i32 0, ptr %v200
  store i32 0, ptr %v203
  icmp slt i32 1, 4
  getelementptr i32, ptr %v188, i64 6
  getelementptr i32, ptr %v191, i64 6
  getelementptr i32, ptr %v194, i64 6
  getelementptr i32, ptr %v197, i64 6
  getelementptr i32, ptr %v200, i64 6
  getelementptr i32, ptr %v203, i64 6
  store i32 0, ptr %v235
  store i32 0, ptr %v236
  store i32 0, ptr %v237
  store i32 0, ptr %v238
  store i32 0, ptr %v239
  store i32 0, ptr %v240
  icmp slt i32 2, 4
  getelementptr i32, ptr %v235, i64 6
  getelementptr i32, ptr %v236, i64 6
  getelementptr i32, ptr %v237, i64 6
  getelementptr i32, ptr %v238, i64 6
  getelementptr i32, ptr %v239, i64 6
  getelementptr i32, ptr %v240, i64 6
  store i32 0, ptr %v242
  store i32 0, ptr %v243
  store i32 0, ptr %v244
  store i32 0, ptr %v245
  store i32 0, ptr %v246
  store i32 0, ptr %v247
  icmp slt i32 3, 4
  getelementptr i32, ptr %v242, i64 6
  getelementptr i32, ptr %v243, i64 6
  getelementptr i32, ptr %v244, i64 6
  getelementptr i32, ptr %v245, i64 6
  getelementptr i32, ptr %v246, i64 6
  getelementptr i32, ptr %v247, i64 6
  store i32 0, ptr %v249
  store i32 0, ptr %v250
  store i32 0, ptr %v251
  store i32 0, ptr %v252
  store i32 0, ptr %v253
  store i32 0, ptr %v254
  icmp slt i32 4, 4
  getelementptr i32, ptr %v249, i64 6
  getelementptr i32, ptr %v250, i64 6
  getelementptr i32, ptr %v251, i64 6
  getelementptr i32, ptr %v252, i64 6
  getelementptr i32, ptr %v253, i64 6
  getelementptr i32, ptr %v254, i64 6
  br label %while.end.1
while.end.1:
  icmp slt i32 0, %v1
  br i1 %v24, label %while.body.4, label %while.body.8
while.body.4:
  phi i32 [ 0, %while.end.1 ], [ %v326, %partial.262 ]
  add i32 %merge4, 1
  icmp slt i32 %v327, %v1
  br i1 %v328, label %partial.262, label %partial.263
while.body.8:
  phi i32 [ 0, %partial.263 ], [ 0, %partial.264 ], [ 0, %while.end.1 ], [ %v75, %while.body.8 ]
  phi i32 [ 0, %partial.263 ], [ 0, %partial.264 ], [ 0, %while.end.1 ], [ %v186, %while.body.8 ]
  phi ptr [ %v188, %partial.263 ], [ %v188, %partial.264 ], [ %v188, %while.end.1 ], [ %v208, %while.body.8 ]
  phi ptr [ %v191, %partial.263 ], [ %v191, %partial.264 ], [ %v191, %while.end.1 ], [ %v211, %while.body.8 ]
  phi ptr [ %v194, %partial.263 ], [ %v194, %partial.264 ], [ %v194, %while.end.1 ], [ %v214, %while.body.8 ]
  phi ptr [ %v197, %partial.263 ], [ %v197, %partial.264 ], [ %v197, %while.end.1 ], [ %v217, %while.body.8 ]
  phi ptr [ %v200, %partial.263 ], [ %v200, %partial.264 ], [ %v200, %while.end.1 ], [ %v220, %while.body.8 ]
  phi ptr [ %v203, %partial.263 ], [ %v203, %partial.264 ], [ %v203, %while.end.1 ], [ %v223, %while.body.8 ]
  load i32, ptr %v207
  add i32 %merge29, %v160
  load i32, ptr %v210
  add i32 %v161, %v165
  load i32, ptr %v213
  add i32 %v166, %v170
  load i32, ptr %v216
  add i32 %v171, %v175
  load i32, ptr %v219
  add i32 %v176, %v180
  load i32, ptr %v222
  add i32 %v181, %v185
  add i32 %merge28, 1
  icmp slt i32 %v75, 4
  getelementptr i32, ptr %v207, i64 6
  getelementptr i32, ptr %v210, i64 6
  getelementptr i32, ptr %v213, i64 6
  getelementptr i32, ptr %v216, i64 6
  getelementptr i32, ptr %v219, i64 6
  getelementptr i32, ptr %v222, i64 6
  br i1 %v77, label %while.body.8, label %while.end.9
while.end.9:
  call i32 @write(i32 %v186)
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 0
  getelementptr [6 x i32], ptr %v80, i32 0, i32 0
  load i32, ptr %v81
  call i32 @write(i32 %v82)
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 3
  getelementptr [6 x i32], ptr %v84, i32 0, i32 5
  load i32, ptr %v85
  call i32 @write(i32 %v86)
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 1
  getelementptr [6 x i32], ptr %v224, i32 0, i32 0
  load i32, ptr %v225
  add i32 0, %v226
  getelementptr [6 x i32], ptr %v224, i32 0, i32 2
  load i32, ptr %v228
  add i32 %v227, %v229
  getelementptr [6 x i32], ptr %v224, i32 0, i32 4
  load i32, ptr %v231
  add i32 %v230, %v232
  call i32 @write(i32 %v233)
  call i32 @spl.fn.affine_offset.const.1(i32 3)
  call i32 @write(i32 %v90)
  ret i32 0
partial.262:
  ashr i32 %merge4, 31
  and i32 %v265, 3
  add i32 %merge4, %v266
  and i32 %v267, -4
  sub i32 %merge4, %v268
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 %v269
  getelementptr [6 x i32], ptr %v270, i32 0, i32 5
  load i32, ptr %v271
  add i32 %v272, %v3
  add i32 %v273, 5
  store i32 %v274, ptr %v271
  getelementptr [6 x i32], ptr %v270, i32 0, i32 4
  load i32, ptr %v275
  add i32 %v276, %v3
  add i32 %v277, 4
  store i32 %v278, ptr %v275
  getelementptr [6 x i32], ptr %v270, i32 0, i32 3
  load i32, ptr %v279
  add i32 %v280, %v3
  add i32 %v281, 3
  store i32 %v282, ptr %v279
  getelementptr [6 x i32], ptr %v270, i32 0, i32 2
  load i32, ptr %v283
  add i32 %v284, %v3
  add i32 %v285, 2
  store i32 %v286, ptr %v283
  getelementptr [6 x i32], ptr %v270, i32 0, i32 1
  load i32, ptr %v287
  add i32 %v288, %v3
  add i32 %v289, 1
  store i32 %v290, ptr %v287
  getelementptr [6 x i32], ptr %v270, i32 0, i32 0
  load i32, ptr %v291
  add i32 %v292, %v3
  add i32 %v293, 0
  store i32 %v294, ptr %v291
  add i32 %merge4, 1
  ashr i32 %v295, 31
  and i32 %v296, 3
  add i32 %v295, %v297
  and i32 %v298, -4
  sub i32 %v295, %v299
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 %v300
  getelementptr [6 x i32], ptr %v301, i32 0, i32 5
  load i32, ptr %v302
  add i32 %v303, %v3
  add i32 %v304, 5
  store i32 %v305, ptr %v302
  getelementptr [6 x i32], ptr %v301, i32 0, i32 4
  load i32, ptr %v306
  add i32 %v307, %v3
  add i32 %v308, 4
  store i32 %v309, ptr %v306
  getelementptr [6 x i32], ptr %v301, i32 0, i32 3
  load i32, ptr %v310
  add i32 %v311, %v3
  add i32 %v312, 3
  store i32 %v313, ptr %v310
  getelementptr [6 x i32], ptr %v301, i32 0, i32 2
  load i32, ptr %v314
  add i32 %v315, %v3
  add i32 %v316, 2
  store i32 %v317, ptr %v314
  getelementptr [6 x i32], ptr %v301, i32 0, i32 1
  load i32, ptr %v318
  add i32 %v319, %v3
  add i32 %v320, 1
  store i32 %v321, ptr %v318
  getelementptr [6 x i32], ptr %v301, i32 0, i32 0
  load i32, ptr %v322
  add i32 %v323, %v3
  add i32 %v324, 0
  store i32 %v325, ptr %v322
  add i32 %v295, 1
  br label %while.body.4
partial.263:
  icmp slt i32 %merge4, %v1
  br i1 %v329, label %partial.264, label %while.body.8
partial.264:
  ashr i32 %merge4, 31
  and i32 %v330, 3
  add i32 %merge4, %v331
  and i32 %v332, -4
  sub i32 %merge4, %v333
  getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 %v334
  getelementptr [6 x i32], ptr %v335, i32 0, i32 5
  load i32, ptr %v336
  add i32 %v337, %v3
  add i32 %v338, 5
  store i32 %v339, ptr %v336
  getelementptr [6 x i32], ptr %v335, i32 0, i32 4
  load i32, ptr %v340
  add i32 %v341, %v3
  add i32 %v342, 4
  store i32 %v343, ptr %v340
  getelementptr [6 x i32], ptr %v335, i32 0, i32 3
  load i32, ptr %v344
  add i32 %v345, %v3
  add i32 %v346, 3
  store i32 %v347, ptr %v344
  getelementptr [6 x i32], ptr %v335, i32 0, i32 2
  load i32, ptr %v348
  add i32 %v349, %v3
  add i32 %v350, 2
  store i32 %v351, ptr %v348
  getelementptr [6 x i32], ptr %v335, i32 0, i32 1
  load i32, ptr %v352
  add i32 %v353, %v3
  add i32 %v354, 1
  store i32 %v355, ptr %v352
  getelementptr [6 x i32], ptr %v335, i32 0, i32 0
  load i32, ptr %v356
  add i32 %v357, %v3
  add i32 %v358, 0
  store i32 %v359, ptr %v356
  add i32 %merge4, 1
  br label %while.body.8
