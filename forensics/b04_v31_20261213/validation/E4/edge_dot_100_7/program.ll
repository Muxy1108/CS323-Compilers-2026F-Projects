declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.left = global [4096 x i32] zeroinitializer
@spl.global.right = global [4096 x i32] zeroinitializer


define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v224 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 0
  %v227 = getelementptr i32, ptr %v224, i32 4096
  %v229 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 0
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v14, %while.body.0 ]
  %v225 = phi ptr [ %v224, %entry ], [ %v226, %while.body.0 ]
  %v230 = phi ptr [ %v229, %entry ], [ %v231, %while.body.0 ]
  store i32 %merge0, ptr %v225
  store i32 %merge0, ptr %v230
  %v14 = add i32 %merge0, 1
  %v226 = getelementptr i32, ptr %v225, i64 1
  %v228 = icmp ne ptr %v226, %v227
  %v231 = getelementptr i32, ptr %v230, i64 1
  br i1 %v228, label %while.body.0, label %while.end.1
while.end.1:
  %v21 = icmp slt i32 0, %v1
  %v100 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 1
  %v102 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 1
  %v109 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 2
  %v111 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 2
  %v118 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 3
  %v120 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 3
  %v127 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 4
  %v129 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 4
  %v136 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 5
  %v138 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 5
  %v145 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 6
  %v147 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 6
  %v154 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 7
  %v156 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 7
  %v163 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 8
  %v165 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 8
  %v172 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 9
  %v174 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 9
  %v181 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 10
  %v183 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 10
  %v190 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 11
  %v192 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 11
  %v199 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 12
  %v201 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 12
  %v208 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 13
  %v210 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 13
  %v217 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 14
  %v219 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 14
  br i1 %v21, label %guard.positive.234, label %while.end.3
while.end.3:
  %merge8 = phi i32 [ 0, %while.end.1 ], [ %v241, %while.end.5.guard.240 ], [ %v292, %while.end.5.guard.291 ], [ 0, %while.body.2.guard.399 ]
  %v45 = call i32 @write(i32 %merge8)
  ret i32 0
guard.positive.234:
  %v406 = icmp slt i32 0, %v3
  br i1 %v406, label %guard.dispatch.232, label %while.body.2.guard.399
guard.dispatch.232:
  %v233 = icmp sge i32 %v3, 16
  %v296 = load i32, ptr %v224
  %v297 = load i32, ptr %v229
  %v301 = icmp slt i32 1, %v3
  %v298 = mul i32 %v296, %v297
  br i1 %v233, label %while.body.2.guard.235, label %while.body.2.guard.286
while.body.2.guard.235:
  %v236 = phi i32 [ 0, %guard.dispatch.232 ], [ %v242, %while.end.5.guard.240 ]
  %v237 = phi i32 [ 0, %guard.dispatch.232 ], [ %v241, %while.end.5.guard.240 ]
  br label %partial.46.guard.245
while.end.5.guard.240:
  %v241 = phi i32 [ %v273, %partial.48.guard.257 ], [ %v283, %simd.tail.53.guard.275 ]
  %v242 = add i32 %v236, 1
  %v243 = icmp slt i32 %v242, %v1
  br i1 %v243, label %while.body.2.guard.235, label %while.end.3
partial.46.guard.245:
  %v246 = phi i32 [ 0, %while.body.2.guard.235 ], [ %v254, %partial.46.guard.245 ]
  %v247 = phi <8 x i32> [ <i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0>, %while.body.2.guard.235 ], [ %v253, %partial.46.guard.245 ]
  %v248 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 %v246
  %v249 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 %v246
  %v250 = load <8 x i32>, ptr %v248, align 4
  %v251 = load <8 x i32>, ptr %v249, align 4
  %v252 = mul <8 x i32> %v250, %v251
  %v253 = add <8 x i32> %v247, %v252
  %v254 = add i32 %v246, 8
  %v255 = sub i32 %v3, %v254
  %v256 = icmp sge i32 %v255, 8
  br i1 %v256, label %partial.46.guard.245, label %partial.48.guard.257
partial.48.guard.257:
  %v258 = extractelement <8 x i32> %v253, i32 0
  %v259 = add i32 %v237, %v258
  %v260 = extractelement <8 x i32> %v253, i32 1
  %v261 = add i32 %v259, %v260
  %v262 = extractelement <8 x i32> %v253, i32 2
  %v263 = add i32 %v261, %v262
  %v264 = extractelement <8 x i32> %v253, i32 3
  %v265 = add i32 %v263, %v264
  %v266 = extractelement <8 x i32> %v253, i32 4
  %v267 = add i32 %v265, %v266
  %v268 = extractelement <8 x i32> %v253, i32 5
  %v269 = add i32 %v267, %v268
  %v270 = extractelement <8 x i32> %v253, i32 6
  %v271 = add i32 %v269, %v270
  %v272 = extractelement <8 x i32> %v253, i32 7
  %v273 = add i32 %v271, %v272
  %v274 = icmp slt i32 %v254, %v3
  br i1 %v274, label %simd.tail.53.guard.275, label %while.end.5.guard.240
simd.tail.53.guard.275:
  %v276 = phi i32 [ %v273, %partial.48.guard.257 ], [ %v283, %simd.tail.53.guard.275 ]
  %v277 = phi i32 [ %v254, %partial.48.guard.257 ], [ %v284, %simd.tail.53.guard.275 ]
  %v278 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 %v277
  %v279 = load i32, ptr %v278
  %v280 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 %v277
  %v281 = load i32, ptr %v280
  %v282 = mul i32 %v279, %v281
  %v283 = add i32 %v276, %v282
  %v284 = add i32 %v277, 1
  %v285 = icmp slt i32 %v284, %v3
  br i1 %v285, label %simd.tail.53.guard.275, label %while.end.5.guard.240
while.body.2.guard.286:
  %v287 = phi i32 [ 0, %guard.dispatch.232 ], [ %v293, %while.end.5.guard.291 ]
  %v288 = phi i32 [ 0, %guard.dispatch.232 ], [ %v292, %while.end.5.guard.291 ]
  %v299 = add i32 %v288, %v298
  br i1 %v301, label %simd.short.98.guard.302, label %while.end.5.guard.291
while.end.5.guard.291:
  %v292 = phi i32 [ %v299, %while.body.2.guard.286 ], [ %v306, %simd.short.98.guard.302 ], [ %v313, %simd.short.107.guard.309 ], [ %v320, %simd.short.116.guard.316 ], [ %v327, %simd.short.125.guard.323 ], [ %v334, %simd.short.134.guard.330 ], [ %v341, %simd.short.143.guard.337 ], [ %v348, %simd.short.152.guard.344 ], [ %v355, %simd.short.161.guard.351 ], [ %v362, %simd.short.170.guard.358 ], [ %v369, %simd.short.179.guard.365 ], [ %v376, %simd.short.188.guard.372 ], [ %v383, %simd.short.197.guard.379 ], [ %v390, %simd.short.206.guard.386 ], [ %v397, %simd.short.215.guard.393 ]
  %v293 = add i32 %v287, 1
  %v294 = icmp slt i32 %v293, %v1
  br i1 %v294, label %while.body.2.guard.286, label %while.end.3
simd.short.98.guard.302:
  %v303 = load i32, ptr %v100
  %v304 = load i32, ptr %v102
  %v305 = mul i32 %v303, %v304
  %v306 = add i32 %v299, %v305
  %v308 = icmp slt i32 2, %v3
  br i1 %v308, label %simd.short.107.guard.309, label %while.end.5.guard.291
simd.short.107.guard.309:
  %v310 = load i32, ptr %v109
  %v311 = load i32, ptr %v111
  %v312 = mul i32 %v310, %v311
  %v313 = add i32 %v306, %v312
  %v315 = icmp slt i32 3, %v3
  br i1 %v315, label %simd.short.116.guard.316, label %while.end.5.guard.291
simd.short.116.guard.316:
  %v317 = load i32, ptr %v118
  %v318 = load i32, ptr %v120
  %v319 = mul i32 %v317, %v318
  %v320 = add i32 %v313, %v319
  %v322 = icmp slt i32 4, %v3
  br i1 %v322, label %simd.short.125.guard.323, label %while.end.5.guard.291
simd.short.125.guard.323:
  %v324 = load i32, ptr %v127
  %v325 = load i32, ptr %v129
  %v326 = mul i32 %v324, %v325
  %v327 = add i32 %v320, %v326
  %v329 = icmp slt i32 5, %v3
  br i1 %v329, label %simd.short.134.guard.330, label %while.end.5.guard.291
simd.short.134.guard.330:
  %v331 = load i32, ptr %v136
  %v332 = load i32, ptr %v138
  %v333 = mul i32 %v331, %v332
  %v334 = add i32 %v327, %v333
  %v336 = icmp slt i32 6, %v3
  br i1 %v336, label %simd.short.143.guard.337, label %while.end.5.guard.291
simd.short.143.guard.337:
  %v338 = load i32, ptr %v145
  %v339 = load i32, ptr %v147
  %v340 = mul i32 %v338, %v339
  %v341 = add i32 %v334, %v340
  %v343 = icmp slt i32 7, %v3
  br i1 %v343, label %simd.short.152.guard.344, label %while.end.5.guard.291
simd.short.152.guard.344:
  %v345 = load i32, ptr %v154
  %v346 = load i32, ptr %v156
  %v347 = mul i32 %v345, %v346
  %v348 = add i32 %v341, %v347
  %v350 = icmp slt i32 8, %v3
  br i1 %v350, label %simd.short.161.guard.351, label %while.end.5.guard.291
simd.short.161.guard.351:
  %v352 = load i32, ptr %v163
  %v353 = load i32, ptr %v165
  %v354 = mul i32 %v352, %v353
  %v355 = add i32 %v348, %v354
  %v357 = icmp slt i32 9, %v3
  br i1 %v357, label %simd.short.170.guard.358, label %while.end.5.guard.291
simd.short.170.guard.358:
  %v359 = load i32, ptr %v172
  %v360 = load i32, ptr %v174
  %v361 = mul i32 %v359, %v360
  %v362 = add i32 %v355, %v361
  %v364 = icmp slt i32 10, %v3
  br i1 %v364, label %simd.short.179.guard.365, label %while.end.5.guard.291
simd.short.179.guard.365:
  %v366 = load i32, ptr %v181
  %v367 = load i32, ptr %v183
  %v368 = mul i32 %v366, %v367
  %v369 = add i32 %v362, %v368
  %v371 = icmp slt i32 11, %v3
  br i1 %v371, label %simd.short.188.guard.372, label %while.end.5.guard.291
simd.short.188.guard.372:
  %v373 = load i32, ptr %v190
  %v374 = load i32, ptr %v192
  %v375 = mul i32 %v373, %v374
  %v376 = add i32 %v369, %v375
  %v378 = icmp slt i32 12, %v3
  br i1 %v378, label %simd.short.197.guard.379, label %while.end.5.guard.291
simd.short.197.guard.379:
  %v380 = load i32, ptr %v199
  %v381 = load i32, ptr %v201
  %v382 = mul i32 %v380, %v381
  %v383 = add i32 %v376, %v382
  %v385 = icmp slt i32 13, %v3
  br i1 %v385, label %simd.short.206.guard.386, label %while.end.5.guard.291
simd.short.206.guard.386:
  %v387 = load i32, ptr %v208
  %v388 = load i32, ptr %v210
  %v389 = mul i32 %v387, %v388
  %v390 = add i32 %v383, %v389
  %v392 = icmp slt i32 14, %v3
  br i1 %v392, label %simd.short.215.guard.393, label %while.end.5.guard.291
simd.short.215.guard.393:
  %v394 = load i32, ptr %v217
  %v395 = load i32, ptr %v219
  %v396 = mul i32 %v394, %v395
  %v397 = add i32 %v390, %v396
  br label %while.end.5.guard.291
while.body.2.guard.399:
  %v400 = phi i32 [ 0, %guard.positive.234 ], [ %v404, %while.body.2.guard.399 ]
  %v404 = add i32 %v400, 1
  %v405 = icmp slt i32 %v404, %v1
  br i1 %v405, label %while.body.2.guard.399, label %while.end.3

}
