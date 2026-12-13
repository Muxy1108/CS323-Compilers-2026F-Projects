declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.matrix = global [4 x [6 x i32]] zeroinitializer






define i32 @spl.fn.stride(i32 %arg0) {
entry:
  %v5 = icmp slt i32 0, %arg0
  %v7 = getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 1
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v13, %while.body.0 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v11, %while.body.0 ]
  %v9 = getelementptr [6 x i32], ptr %v7, i32 0, i32 %merge1
  %v10 = load i32, ptr %v9
  %v11 = add i32 %merge0, %v10
  %v13 = add i32 %merge1, 2
  %v16 = icmp slt i32 %v13, %arg0
  br i1 %v16, label %while.body.0, label %while.end.1
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %v11, %while.body.0 ]
  ret i32 %merge3

}

define i32 @spl.fn.affine_offset(i32 %arg0) {
entry:
  %v5 = icmp slt i32 0, %arg0
  %v21 = getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 2
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v28, %partial.18 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v31, %partial.18 ]
  %v33 = add i32 %merge1, 1
  %v34 = icmp slt i32 %v33, %arg0
  br i1 %v34, label %partial.18, label %partial.19
while.end.1:
  %merge3 = phi i32 [ 0, %entry ], [ %merge0, %partial.19 ], [ %v40, %partial.20 ]
  ret i32 %merge3
partial.18:
  %v23 = getelementptr [6 x i32], ptr %v21, i32 0, i32 %v33
  %v24 = load i32, ptr %v23
  %v25 = add i32 %merge0, %v24
  %v28 = add i32 %v33, 1
  %v29 = getelementptr [6 x i32], ptr %v21, i32 0, i32 %v28
  %v30 = load i32, ptr %v29
  %v31 = add i32 %v25, %v30
  br label %while.body.0
partial.19:
  %v35 = icmp slt i32 %merge1, %arg0
  br i1 %v35, label %partial.20, label %while.end.1
partial.20:
  %v38 = getelementptr [6 x i32], ptr %v21, i32 0, i32 %v33
  %v39 = load i32, ptr %v38
  %v40 = add i32 %merge0, %v39
  br label %while.end.1

}

define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v188 = getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 0, i32 0
  %v191 = getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 0, i32 1
  %v194 = getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 0, i32 2
  %v197 = getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 0, i32 3
  %v200 = getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 0, i32 4
  %v203 = getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 0, i32 5
  store i32 0, ptr %v188
  store i32 0, ptr %v191
  store i32 0, ptr %v194
  store i32 0, ptr %v197
  store i32 0, ptr %v200
  store i32 0, ptr %v203
  %v235 = getelementptr i32, ptr %v188, i64 6
  %v236 = getelementptr i32, ptr %v191, i64 6
  %v237 = getelementptr i32, ptr %v194, i64 6
  %v238 = getelementptr i32, ptr %v197, i64 6
  %v239 = getelementptr i32, ptr %v200, i64 6
  %v240 = getelementptr i32, ptr %v203, i64 6
  store i32 0, ptr %v235
  store i32 0, ptr %v236
  store i32 0, ptr %v237
  store i32 0, ptr %v238
  store i32 0, ptr %v239
  store i32 0, ptr %v240
  %v242 = getelementptr i32, ptr %v235, i64 6
  %v243 = getelementptr i32, ptr %v236, i64 6
  %v244 = getelementptr i32, ptr %v237, i64 6
  %v245 = getelementptr i32, ptr %v238, i64 6
  %v246 = getelementptr i32, ptr %v239, i64 6
  %v247 = getelementptr i32, ptr %v240, i64 6
  store i32 0, ptr %v242
  store i32 0, ptr %v243
  store i32 0, ptr %v244
  store i32 0, ptr %v245
  store i32 0, ptr %v246
  store i32 0, ptr %v247
  %v249 = getelementptr i32, ptr %v242, i64 6
  %v250 = getelementptr i32, ptr %v243, i64 6
  %v251 = getelementptr i32, ptr %v244, i64 6
  %v252 = getelementptr i32, ptr %v245, i64 6
  %v253 = getelementptr i32, ptr %v246, i64 6
  %v254 = getelementptr i32, ptr %v247, i64 6
  store i32 0, ptr %v249
  store i32 0, ptr %v250
  store i32 0, ptr %v251
  store i32 0, ptr %v252
  store i32 0, ptr %v253
  store i32 0, ptr %v254
  %v24 = icmp slt i32 0, %v1
  br i1 %v24, label %while.body.4, label %while.body.8
while.body.4:
  %merge4 = phi i32 [ 0, %entry ], [ %v326, %partial.262 ]
  %v327 = add i32 %merge4, 1
  %v328 = icmp slt i32 %v327, %v1
  br i1 %v328, label %partial.262, label %partial.263
while.body.8:
  %merge28 = phi i32 [ 0, %partial.263 ], [ 0, %partial.264 ], [ 0, %entry ], [ %v75, %while.body.8 ]
  %merge29 = phi i32 [ 0, %partial.263 ], [ 0, %partial.264 ], [ 0, %entry ], [ %v186, %while.body.8 ]
  %v207 = phi ptr [ %v188, %partial.263 ], [ %v188, %partial.264 ], [ %v188, %entry ], [ %v208, %while.body.8 ]
  %v210 = phi ptr [ %v191, %partial.263 ], [ %v191, %partial.264 ], [ %v191, %entry ], [ %v211, %while.body.8 ]
  %v213 = phi ptr [ %v194, %partial.263 ], [ %v194, %partial.264 ], [ %v194, %entry ], [ %v214, %while.body.8 ]
  %v216 = phi ptr [ %v197, %partial.263 ], [ %v197, %partial.264 ], [ %v197, %entry ], [ %v217, %while.body.8 ]
  %v219 = phi ptr [ %v200, %partial.263 ], [ %v200, %partial.264 ], [ %v200, %entry ], [ %v220, %while.body.8 ]
  %v222 = phi ptr [ %v203, %partial.263 ], [ %v203, %partial.264 ], [ %v203, %entry ], [ %v223, %while.body.8 ]
  %v160 = load i32, ptr %v207
  %v161 = add i32 %merge29, %v160
  %v165 = load i32, ptr %v210
  %v166 = add i32 %v161, %v165
  %v170 = load i32, ptr %v213
  %v171 = add i32 %v166, %v170
  %v175 = load i32, ptr %v216
  %v176 = add i32 %v171, %v175
  %v180 = load i32, ptr %v219
  %v181 = add i32 %v176, %v180
  %v185 = load i32, ptr %v222
  %v186 = add i32 %v181, %v185
  %v75 = add i32 %merge28, 1
  %v77 = icmp slt i32 %v75, 4
  %v208 = getelementptr i32, ptr %v207, i64 6
  %v211 = getelementptr i32, ptr %v210, i64 6
  %v214 = getelementptr i32, ptr %v213, i64 6
  %v217 = getelementptr i32, ptr %v216, i64 6
  %v220 = getelementptr i32, ptr %v219, i64 6
  %v223 = getelementptr i32, ptr %v222, i64 6
  br i1 %v77, label %while.body.8, label %while.end.9
while.end.9:
  %v79 = call i32 @write(i32 %v186)
  %v80 = getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 0
  %v81 = getelementptr [6 x i32], ptr %v80, i32 0, i32 0
  %v82 = load i32, ptr %v81
  %v83 = call i32 @write(i32 %v82)
  %v84 = getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 3
  %v85 = getelementptr [6 x i32], ptr %v84, i32 0, i32 5
  %v86 = load i32, ptr %v85
  %v87 = call i32 @write(i32 %v86)
  %v224 = getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 1
  %v225 = getelementptr [6 x i32], ptr %v224, i32 0, i32 0
  %v226 = load i32, ptr %v225
  %v227 = add i32 0, %v226
  %v228 = getelementptr [6 x i32], ptr %v224, i32 0, i32 2
  %v229 = load i32, ptr %v228
  %v230 = add i32 %v227, %v229
  %v231 = getelementptr [6 x i32], ptr %v224, i32 0, i32 4
  %v232 = load i32, ptr %v231
  %v233 = add i32 %v230, %v232
  %v89 = call i32 @write(i32 %v233)
  %v90 = call i32 @spl.fn.affine_offset.const.1(i32 3)
  %v91 = call i32 @write(i32 %v90)
  ret i32 0
partial.262:
  %v265 = ashr i32 %merge4, 31
  %v266 = and i32 %v265, 3
  %v267 = add i32 %merge4, %v266
  %v268 = and i32 %v267, -4
  %v269 = sub i32 %merge4, %v268
  %v270 = getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 %v269
  %v271 = getelementptr [6 x i32], ptr %v270, i32 0, i32 5
  %v272 = load i32, ptr %v271
  %v273 = add i32 %v272, %v3
  %v274 = add i32 %v273, 5
  store i32 %v274, ptr %v271
  %v275 = getelementptr [6 x i32], ptr %v270, i32 0, i32 4
  %v276 = load i32, ptr %v275
  %v277 = add i32 %v276, %v3
  %v278 = add i32 %v277, 4
  store i32 %v278, ptr %v275
  %v279 = getelementptr [6 x i32], ptr %v270, i32 0, i32 3
  %v280 = load i32, ptr %v279
  %v281 = add i32 %v280, %v3
  %v282 = add i32 %v281, 3
  store i32 %v282, ptr %v279
  %v283 = getelementptr [6 x i32], ptr %v270, i32 0, i32 2
  %v284 = load i32, ptr %v283
  %v285 = add i32 %v284, %v3
  %v286 = add i32 %v285, 2
  store i32 %v286, ptr %v283
  %v287 = getelementptr [6 x i32], ptr %v270, i32 0, i32 1
  %v288 = load i32, ptr %v287
  %v289 = add i32 %v288, %v3
  %v290 = add i32 %v289, 1
  store i32 %v290, ptr %v287
  %v291 = getelementptr [6 x i32], ptr %v270, i32 0, i32 0
  %v292 = load i32, ptr %v291
  %v293 = add i32 %v292, %v3
  %v294 = add i32 %v293, 0
  store i32 %v294, ptr %v291
  %v296 = ashr i32 %v327, 31
  %v297 = and i32 %v296, 3
  %v298 = add i32 %v327, %v297
  %v299 = and i32 %v298, -4
  %v300 = sub i32 %v327, %v299
  %v301 = getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 %v300
  %v302 = getelementptr [6 x i32], ptr %v301, i32 0, i32 5
  %v303 = load i32, ptr %v302
  %v304 = add i32 %v303, %v3
  %v305 = add i32 %v304, 5
  store i32 %v305, ptr %v302
  %v306 = getelementptr [6 x i32], ptr %v301, i32 0, i32 4
  %v307 = load i32, ptr %v306
  %v308 = add i32 %v307, %v3
  %v309 = add i32 %v308, 4
  store i32 %v309, ptr %v306
  %v310 = getelementptr [6 x i32], ptr %v301, i32 0, i32 3
  %v311 = load i32, ptr %v310
  %v312 = add i32 %v311, %v3
  %v313 = add i32 %v312, 3
  store i32 %v313, ptr %v310
  %v314 = getelementptr [6 x i32], ptr %v301, i32 0, i32 2
  %v315 = load i32, ptr %v314
  %v316 = add i32 %v315, %v3
  %v317 = add i32 %v316, 2
  store i32 %v317, ptr %v314
  %v318 = getelementptr [6 x i32], ptr %v301, i32 0, i32 1
  %v319 = load i32, ptr %v318
  %v320 = add i32 %v319, %v3
  %v321 = add i32 %v320, 1
  store i32 %v321, ptr %v318
  %v322 = getelementptr [6 x i32], ptr %v301, i32 0, i32 0
  %v323 = load i32, ptr %v322
  %v324 = add i32 %v323, %v3
  %v325 = add i32 %v324, 0
  store i32 %v325, ptr %v322
  %v326 = add i32 %v327, 1
  br label %while.body.4
partial.263:
  %v329 = icmp slt i32 %merge4, %v1
  br i1 %v329, label %partial.264, label %while.body.8
partial.264:
  %v330 = ashr i32 %merge4, 31
  %v331 = and i32 %v330, 3
  %v332 = add i32 %merge4, %v331
  %v333 = and i32 %v332, -4
  %v334 = sub i32 %merge4, %v333
  %v335 = getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 %v334
  %v336 = getelementptr [6 x i32], ptr %v335, i32 0, i32 5
  %v337 = load i32, ptr %v336
  %v338 = add i32 %v337, %v3
  %v339 = add i32 %v338, 5
  store i32 %v339, ptr %v336
  %v340 = getelementptr [6 x i32], ptr %v335, i32 0, i32 4
  %v341 = load i32, ptr %v340
  %v342 = add i32 %v341, %v3
  %v343 = add i32 %v342, 4
  store i32 %v343, ptr %v340
  %v344 = getelementptr [6 x i32], ptr %v335, i32 0, i32 3
  %v345 = load i32, ptr %v344
  %v346 = add i32 %v345, %v3
  %v347 = add i32 %v346, 3
  store i32 %v347, ptr %v344
  %v348 = getelementptr [6 x i32], ptr %v335, i32 0, i32 2
  %v349 = load i32, ptr %v348
  %v350 = add i32 %v349, %v3
  %v351 = add i32 %v350, 2
  store i32 %v351, ptr %v348
  %v352 = getelementptr [6 x i32], ptr %v335, i32 0, i32 1
  %v353 = load i32, ptr %v352
  %v354 = add i32 %v353, %v3
  %v355 = add i32 %v354, 1
  store i32 %v355, ptr %v352
  %v356 = getelementptr [6 x i32], ptr %v335, i32 0, i32 0
  %v357 = load i32, ptr %v356
  %v358 = add i32 %v357, %v3
  %v359 = add i32 %v358, 0
  store i32 %v359, ptr %v356
  br label %while.body.8

}

define i32 @spl.fn.stride.const.0(i32 %arg0) {
entry:
  %v7 = getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 1
  %v17 = getelementptr [6 x i32], ptr %v7, i32 0, i32 0
  %v18 = load i32, ptr %v17
  %v19 = add i32 0, %v18
  %v21 = getelementptr [6 x i32], ptr %v7, i32 0, i32 2
  %v22 = load i32, ptr %v21
  %v23 = add i32 %v19, %v22
  %v25 = getelementptr [6 x i32], ptr %v7, i32 0, i32 4
  %v26 = load i32, ptr %v25
  %v27 = add i32 %v23, %v26
  ret i32 %v27

}

define i32 @spl.fn.affine_offset.const.1(i32 %arg0) {
entry:
  %v21 = getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 2
  br label %while.body.0
while.body.0:
  %merge1 = phi i32 [ 0, %entry ], [ %v28, %partial.18 ]
  %merge0 = phi i32 [ 0, %entry ], [ %v31, %partial.18 ]
  %v33 = add i32 %merge1, 1
  %v34 = icmp slt i32 %v33, 3
  br i1 %v34, label %partial.18, label %partial.19
while.end.1:
  %merge3 = phi i32 [ %merge0, %partial.19 ], [ %v40, %partial.20 ]
  ret i32 %merge3
partial.18:
  %v23 = getelementptr [6 x i32], ptr %v21, i32 0, i32 %v33
  %v24 = load i32, ptr %v23
  %v25 = add i32 %merge0, %v24
  %v28 = add i32 %v33, 1
  %v29 = getelementptr [6 x i32], ptr %v21, i32 0, i32 %v28
  %v30 = load i32, ptr %v29
  %v31 = add i32 %v25, %v30
  br label %while.body.0
partial.19:
  %v35 = icmp slt i32 %merge1, 3
  br i1 %v35, label %partial.20, label %while.end.1
partial.20:
  %v38 = getelementptr [6 x i32], ptr %v21, i32 0, i32 %v33
  %v39 = load i32, ptr %v38
  %v40 = add i32 %merge0, %v39
  br label %while.end.1

}
