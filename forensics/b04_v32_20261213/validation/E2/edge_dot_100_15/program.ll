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
  br i1 %v21, label %guard.positive.162, label %while.end.3
while.end.3:
  %merge8 = phi i32 [ 0, %while.end.1 ], [ %v169, %while.end.5.guard.168 ], [ %v220, %while.end.5.guard.219 ], [ 0, %while.body.2.guard.271 ]
  %v45 = call i32 @write(i32 %merge8)
  ret i32 0
guard.positive.162:
  %v278 = icmp slt i32 0, %v3
  br i1 %v278, label %guard.dispatch.160, label %while.body.2.guard.271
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
  %v220 = phi i32 [ %v227, %while.body.2.guard.214 ], [ %v234, %simd.short.98.guard.230 ], [ %v241, %simd.short.107.guard.237 ], [ %v248, %simd.short.116.guard.244 ], [ %v255, %simd.short.125.guard.251 ], [ %v262, %simd.short.134.guard.258 ], [ %v269, %simd.short.143.guard.265 ]
  %v221 = add i32 %v215, 1
  %v222 = icmp slt i32 %v221, %v1
  br i1 %v222, label %while.body.2.guard.214, label %while.end.3
simd.short.98.guard.230:
  %v231 = load i32, ptr %v100
  %v232 = load i32, ptr %v102
  %v233 = mul i32 %v231, %v232
  %v234 = add i32 %v227, %v233
  %v236 = icmp slt i32 2, %v3
  br i1 %v236, label %simd.short.107.guard.237, label %while.end.5.guard.219
simd.short.107.guard.237:
  %v238 = load i32, ptr %v109
  %v239 = load i32, ptr %v111
  %v240 = mul i32 %v238, %v239
  %v241 = add i32 %v234, %v240
  %v243 = icmp slt i32 3, %v3
  br i1 %v243, label %simd.short.116.guard.244, label %while.end.5.guard.219
simd.short.116.guard.244:
  %v245 = load i32, ptr %v118
  %v246 = load i32, ptr %v120
  %v247 = mul i32 %v245, %v246
  %v248 = add i32 %v241, %v247
  %v250 = icmp slt i32 4, %v3
  br i1 %v250, label %simd.short.125.guard.251, label %while.end.5.guard.219
simd.short.125.guard.251:
  %v252 = load i32, ptr %v127
  %v253 = load i32, ptr %v129
  %v254 = mul i32 %v252, %v253
  %v255 = add i32 %v248, %v254
  %v257 = icmp slt i32 5, %v3
  br i1 %v257, label %simd.short.134.guard.258, label %while.end.5.guard.219
simd.short.134.guard.258:
  %v259 = load i32, ptr %v136
  %v260 = load i32, ptr %v138
  %v261 = mul i32 %v259, %v260
  %v262 = add i32 %v255, %v261
  %v264 = icmp slt i32 6, %v3
  br i1 %v264, label %simd.short.143.guard.265, label %while.end.5.guard.219
simd.short.143.guard.265:
  %v266 = load i32, ptr %v145
  %v267 = load i32, ptr %v147
  %v268 = mul i32 %v266, %v267
  %v269 = add i32 %v262, %v268
  br label %while.end.5.guard.219
while.body.2.guard.271:
  %v272 = phi i32 [ 0, %guard.positive.162 ], [ %v276, %while.body.2.guard.271 ]
  %v276 = add i32 %v272, 1
  %v277 = icmp slt i32 %v276, %v1
  br i1 %v277, label %while.body.2.guard.271, label %while.end.3

}
