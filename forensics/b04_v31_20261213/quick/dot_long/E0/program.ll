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
  %v152 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 0
  %v155 = getelementptr i32, ptr %v152, i32 4096
  %v157 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 0
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v14, %while.body.0 ]
  %v153 = phi ptr [ %v152, %entry ], [ %v154, %while.body.0 ]
  %v158 = phi ptr [ %v157, %entry ], [ %v159, %while.body.0 ]
  store i32 %merge0, ptr %v153
  store i32 %merge0, ptr %v158
  %v14 = add i32 %merge0, 1
  %v154 = getelementptr i32, ptr %v153, i64 1
  %v156 = icmp ne ptr %v154, %v155
  %v159 = getelementptr i32, ptr %v158, i64 1
  br i1 %v156, label %while.body.0, label %while.end.1
while.end.1:
  %v21 = icmp slt i32 0, %v1
  br i1 %v21, label %guard.positive.162, label %while.end.3
while.end.3:
  %merge8 = phi i32 [ 0, %while.end.1 ], [ %v169, %while.end.5.guard.168 ], [ %v220, %while.end.5.guard.219 ], [ 0, %while.body.2.guard.283 ]
  %v45 = call i32 @write(i32 %merge8)
  ret i32 0
guard.positive.162:
  %v290 = icmp slt i32 0, %v3
  br i1 %v290, label %guard.dispatch.160, label %while.body.2.guard.283
guard.dispatch.160:
  %v161 = icmp sge i32 %v3, 8
  %v224 = load i32, ptr %v152
  %v225 = load i32, ptr %v157
  %v229 = icmp slt i32 1, %v3
  %v226 = mul i32 %v224, %v225
  br i1 %v161, label %while.body.2.guard.163, label %while.body.2.guard.214
while.body.2.guard.163:
  %v164 = phi i32 [ 0, %guard.dispatch.160 ], [ %v170, %while.end.5.guard.168 ]
  %v165 = phi i32 [ 0, %guard.dispatch.160 ], [ %v169, %while.end.5.guard.168 ]
  br label %partial.46.guard.173
while.end.5.guard.168:
  %v169 = phi i32 [ %v201, %partial.48.guard.185 ], [ %v211, %simd.tail.53.guard.203 ]
  %v170 = add i32 %v164, 1
  %v171 = icmp slt i32 %v170, %v1
  br i1 %v171, label %while.body.2.guard.163, label %while.end.3
partial.46.guard.173:
  %v174 = phi i32 [ 0, %while.body.2.guard.163 ], [ %v182, %partial.46.guard.173 ]
  %v175 = phi <8 x i32> [ <i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0>, %while.body.2.guard.163 ], [ %v181, %partial.46.guard.173 ]
  %v176 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 %v174
  %v177 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 %v174
  %v178 = load <8 x i32>, ptr %v176, align 4
  %v179 = load <8 x i32>, ptr %v177, align 4
  %v180 = mul <8 x i32> %v178, %v179
  %v181 = add <8 x i32> %v175, %v180
  %v182 = add i32 %v174, 8
  %v183 = sub i32 %v3, %v182
  %v184 = icmp sge i32 %v183, 8
  br i1 %v184, label %partial.46.guard.173, label %partial.48.guard.185
partial.48.guard.185:
  %v186 = extractelement <8 x i32> %v181, i32 0
  %v187 = add i32 %v165, %v186
  %v188 = extractelement <8 x i32> %v181, i32 1
  %v189 = add i32 %v187, %v188
  %v190 = extractelement <8 x i32> %v181, i32 2
  %v191 = add i32 %v189, %v190
  %v192 = extractelement <8 x i32> %v181, i32 3
  %v193 = add i32 %v191, %v192
  %v194 = extractelement <8 x i32> %v181, i32 4
  %v195 = add i32 %v193, %v194
  %v196 = extractelement <8 x i32> %v181, i32 5
  %v197 = add i32 %v195, %v196
  %v198 = extractelement <8 x i32> %v181, i32 6
  %v199 = add i32 %v197, %v198
  %v200 = extractelement <8 x i32> %v181, i32 7
  %v201 = add i32 %v199, %v200
  %v202 = icmp slt i32 %v182, %v3
  br i1 %v202, label %simd.tail.53.guard.203, label %while.end.5.guard.168
simd.tail.53.guard.203:
  %v204 = phi i32 [ %v201, %partial.48.guard.185 ], [ %v211, %simd.tail.53.guard.203 ]
  %v205 = phi i32 [ %v182, %partial.48.guard.185 ], [ %v212, %simd.tail.53.guard.203 ]
  %v206 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 %v205
  %v207 = load i32, ptr %v206
  %v208 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 %v205
  %v209 = load i32, ptr %v208
  %v210 = mul i32 %v207, %v209
  %v211 = add i32 %v204, %v210
  %v212 = add i32 %v205, 1
  %v213 = icmp slt i32 %v212, %v3
  br i1 %v213, label %simd.tail.53.guard.203, label %while.end.5.guard.168
while.body.2.guard.214:
  %v215 = phi i32 [ 0, %guard.dispatch.160 ], [ %v221, %while.end.5.guard.219 ]
  %v216 = phi i32 [ 0, %guard.dispatch.160 ], [ %v220, %while.end.5.guard.219 ]
  %v227 = add i32 %v216, %v226
  br i1 %v229, label %simd.short.98.guard.230, label %while.end.5.guard.219
while.end.5.guard.219:
  %v220 = phi i32 [ %v227, %while.body.2.guard.214 ], [ %v236, %simd.short.98.guard.230 ], [ %v245, %simd.short.107.guard.239 ], [ %v254, %simd.short.116.guard.248 ], [ %v263, %simd.short.125.guard.257 ], [ %v272, %simd.short.134.guard.266 ], [ %v281, %simd.short.143.guard.275 ]
  %v221 = add i32 %v215, 1
  %v222 = icmp slt i32 %v221, %v1
  br i1 %v222, label %while.body.2.guard.214, label %while.end.3
simd.short.98.guard.230:
  %v231 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 1
  %v232 = load i32, ptr %v231
  %v233 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 1
  %v234 = load i32, ptr %v233
  %v235 = mul i32 %v232, %v234
  %v236 = add i32 %v227, %v235
  %v238 = icmp slt i32 2, %v3
  br i1 %v238, label %simd.short.107.guard.239, label %while.end.5.guard.219
simd.short.107.guard.239:
  %v240 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 2
  %v241 = load i32, ptr %v240
  %v242 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 2
  %v243 = load i32, ptr %v242
  %v244 = mul i32 %v241, %v243
  %v245 = add i32 %v236, %v244
  %v247 = icmp slt i32 3, %v3
  br i1 %v247, label %simd.short.116.guard.248, label %while.end.5.guard.219
simd.short.116.guard.248:
  %v249 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 3
  %v250 = load i32, ptr %v249
  %v251 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 3
  %v252 = load i32, ptr %v251
  %v253 = mul i32 %v250, %v252
  %v254 = add i32 %v245, %v253
  %v256 = icmp slt i32 4, %v3
  br i1 %v256, label %simd.short.125.guard.257, label %while.end.5.guard.219
simd.short.125.guard.257:
  %v258 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 4
  %v259 = load i32, ptr %v258
  %v260 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 4
  %v261 = load i32, ptr %v260
  %v262 = mul i32 %v259, %v261
  %v263 = add i32 %v254, %v262
  %v265 = icmp slt i32 5, %v3
  br i1 %v265, label %simd.short.134.guard.266, label %while.end.5.guard.219
simd.short.134.guard.266:
  %v267 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 5
  %v268 = load i32, ptr %v267
  %v269 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 5
  %v270 = load i32, ptr %v269
  %v271 = mul i32 %v268, %v270
  %v272 = add i32 %v263, %v271
  %v274 = icmp slt i32 6, %v3
  br i1 %v274, label %simd.short.143.guard.275, label %while.end.5.guard.219
simd.short.143.guard.275:
  %v276 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 6
  %v277 = load i32, ptr %v276
  %v278 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 6
  %v279 = load i32, ptr %v278
  %v280 = mul i32 %v277, %v279
  %v281 = add i32 %v272, %v280
  br label %while.end.5.guard.219
while.body.2.guard.283:
  %v284 = phi i32 [ 0, %guard.positive.162 ], [ %v288, %while.body.2.guard.283 ]
  %v288 = add i32 %v284, 1
  %v289 = icmp slt i32 %v288, %v1
  br i1 %v289, label %while.body.2.guard.283, label %while.end.3

}
