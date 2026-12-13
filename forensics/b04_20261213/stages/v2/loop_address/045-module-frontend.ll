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
  br label %while.body.0
while.body.0:
  %merge26 = phi i32 [ 0, %entry ], [ %v19, %while.end.3 ]
  %v189 = phi ptr [ %v188, %entry ], [ %v190, %while.end.3 ]
  %v192 = phi ptr [ %v191, %entry ], [ %v193, %while.end.3 ]
  %v195 = phi ptr [ %v194, %entry ], [ %v196, %while.end.3 ]
  %v198 = phi ptr [ %v197, %entry ], [ %v199, %while.end.3 ]
  %v201 = phi ptr [ %v200, %entry ], [ %v202, %while.end.3 ]
  %v204 = phi ptr [ %v203, %entry ], [ %v205, %while.end.3 ]
  br label %while.body.2
while.body.2:
  store i32 0, ptr %v189
  store i32 0, ptr %v192
  store i32 0, ptr %v195
  store i32 0, ptr %v198
  store i32 0, ptr %v201
  store i32 0, ptr %v204
  br label %while.end.3
while.end.3:
  %v19 = add i32 %merge26, 1
  %v21 = icmp slt i32 %v19, 4
  %v190 = getelementptr i32, ptr %v189, i64 6
  %v193 = getelementptr i32, ptr %v192, i64 6
  %v196 = getelementptr i32, ptr %v195, i64 6
  %v199 = getelementptr i32, ptr %v198, i64 6
  %v202 = getelementptr i32, ptr %v201, i64 6
  %v205 = getelementptr i32, ptr %v204, i64 6
  br i1 %v21, label %while.body.0, label %while.end.1
while.end.1:
  %v24 = icmp slt i32 0, %v1
  br i1 %v24, label %while.body.4, label %while.end.5
while.body.4:
  %merge4 = phi i32 [ 0, %while.end.1 ], [ %v53, %while.end.7 ]
  %v27 = ashr i32 %merge4, 31
  %v28 = and i32 %v27, 3
  %v29 = add i32 %merge4, %v28
  %v30 = and i32 %v29, -4
  %v31 = sub i32 %merge4, %v30
  br label %while.body.6
while.body.6:
  %v110 = getelementptr [4 x [6 x i32]], ptr @spl.global.matrix, i32 0, i32 %v31
  %v111 = getelementptr [6 x i32], ptr %v110, i32 0, i32 5
  %v114 = load i32, ptr %v111
  %v115 = add i32 %v114, %v3
  %v116 = add i32 %v115, 5
  store i32 %v116, ptr %v111
  %v119 = getelementptr [6 x i32], ptr %v110, i32 0, i32 4
  %v122 = load i32, ptr %v119
  %v123 = add i32 %v122, %v3
  %v124 = add i32 %v123, 4
  store i32 %v124, ptr %v119
  %v127 = getelementptr [6 x i32], ptr %v110, i32 0, i32 3
  %v130 = load i32, ptr %v127
  %v131 = add i32 %v130, %v3
  %v132 = add i32 %v131, 3
  store i32 %v132, ptr %v127
  %v135 = getelementptr [6 x i32], ptr %v110, i32 0, i32 2
  %v138 = load i32, ptr %v135
  %v139 = add i32 %v138, %v3
  %v140 = add i32 %v139, 2
  store i32 %v140, ptr %v135
  %v143 = getelementptr [6 x i32], ptr %v110, i32 0, i32 1
  %v146 = load i32, ptr %v143
  %v147 = add i32 %v146, %v3
  %v148 = add i32 %v147, 1
  store i32 %v148, ptr %v143
  %v151 = getelementptr [6 x i32], ptr %v110, i32 0, i32 0
  %v154 = load i32, ptr %v151
  %v155 = add i32 %v154, %v3
  %v156 = add i32 %v155, 0
  store i32 %v156, ptr %v151
  br label %while.end.7
while.end.7:
  %v53 = add i32 %merge4, 1
  %v56 = icmp slt i32 %v53, %v1
  br i1 %v56, label %while.body.4, label %while.end.5
while.end.5:
  br label %while.body.8
while.body.8:
  %merge28 = phi i32 [ 0, %while.end.5 ], [ %v75, %while.end.11 ]
  %merge29 = phi i32 [ 0, %while.end.5 ], [ %v186, %while.end.11 ]
  %v207 = phi ptr [ %v188, %while.end.5 ], [ %v208, %while.end.11 ]
  %v210 = phi ptr [ %v191, %while.end.5 ], [ %v211, %while.end.11 ]
  %v213 = phi ptr [ %v194, %while.end.5 ], [ %v214, %while.end.11 ]
  %v216 = phi ptr [ %v197, %while.end.5 ], [ %v217, %while.end.11 ]
  %v219 = phi ptr [ %v200, %while.end.5 ], [ %v220, %while.end.11 ]
  %v222 = phi ptr [ %v203, %while.end.5 ], [ %v223, %while.end.11 ]
  br label %while.body.10
while.body.10:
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
  br label %while.end.11
while.end.11:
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
  %v88 = call i32 @spl.fn.stride(i32 6)
  %v89 = call i32 @write(i32 %v88)
  %v90 = call i32 @spl.fn.affine_offset(i32 3)
  %v91 = call i32 @write(i32 %v90)
  ret i32 0
}
