declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.a = global [12300 x i32] zeroinitializer
@spl.global.b = global [4096 x i32] zeroinitializer
@spl.global.c = global [4096 x i32] zeroinitializer
@spl.global.d = global [4096 x i32] zeroinitializer
@spl.global.cube = global [4 x [8 x [4096 x i32]]] zeroinitializer


define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v163 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 0
  %v166 = getelementptr i32, ptr %v163, i32 4096
  %v168 = getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 0
  %v171 = getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 0
  %v174 = getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 0
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v23, %while.body.0 ]
  %v164 = phi ptr [ %v163, %entry ], [ %v165, %while.body.0 ]
  %v169 = phi ptr [ %v168, %entry ], [ %v170, %while.body.0 ]
  %v172 = phi ptr [ %v171, %entry ], [ %v173, %while.body.0 ]
  %v175 = phi ptr [ %v174, %entry ], [ %v176, %while.body.0 ]
  store i32 %merge0, ptr %v164
  %v19 = sub i32 %v3, %merge0
  store i32 %v19, ptr %v169
  %v23 = add i32 %merge0, 1
  store i32 %v23, ptr %v172
  %v28 = add i32 %v3, %merge0
  store i32 %v28, ptr %v175
  %v165 = getelementptr i32, ptr %v164, i64 1
  %v167 = icmp ne ptr %v165, %v166
  %v170 = getelementptr i32, ptr %v169, i64 1
  %v173 = getelementptr i32, ptr %v172, i64 1
  %v176 = getelementptr i32, ptr %v175, i64 1
  br i1 %v167, label %while.body.0, label %while.end.1
while.end.1:
  %v35 = icmp slt i32 0, %v1
  %v38 = icmp slt i32 1, %v3
  br i1 %v35, label %while.body.2, label %while.end.3
while.body.2:
  %merge25 = phi i32 [ 0, %while.end.1 ], [ %v77, %while.end.5 ]
  %merge26 = phi i32 [ 0, %while.end.1 ], [ %merge28, %while.end.5 ]
  %merge30 = phi i32 [ 1, %while.end.1 ], [ %merge32, %while.end.5 ]
  %merge34 = phi i32 [ 2, %while.end.1 ], [ %merge36, %while.end.5 ]
  %merge38 = phi i32 [ 3, %while.end.1 ], [ %merge40, %while.end.5 ]
  br i1 %v38, label %while.body.4, label %while.end.5
while.body.4:
  %merge6 = phi i32 [ 1, %while.body.2 ], [ %v138, %partial.94 ]
  %merge5 = phi i32 [ %merge26, %while.body.2 ], [ %v123, %partial.94 ]
  %merge7 = phi i32 [ %merge30, %while.body.2 ], [ %v129, %partial.94 ]
  %merge8 = phi i32 [ %merge34, %while.body.2 ], [ %v133, %partial.94 ]
  %merge9 = phi i32 [ %merge38, %while.body.2 ], [ %v137, %partial.94 ]
  %v139 = add i32 %merge6, 1
  %v140 = icmp slt i32 %v139, %v3
  br i1 %v140, label %partial.94, label %partial.95
while.end.5:
  %merge28 = phi i32 [ %merge26, %while.body.2 ], [ %merge5, %partial.95 ], [ %v147, %partial.96 ]
  %merge32 = phi i32 [ %merge30, %while.body.2 ], [ %merge7, %partial.95 ], [ %v153, %partial.96 ]
  %merge36 = phi i32 [ %merge34, %while.body.2 ], [ %merge8, %partial.95 ], [ %v157, %partial.96 ]
  %merge40 = phi i32 [ %merge38, %while.body.2 ], [ %merge9, %partial.95 ], [ %v161, %partial.96 ]
  %v77 = add i32 %merge25, 1
  %v80 = icmp slt i32 %v77, %v1
  br i1 %v80, label %while.body.2, label %while.end.3
while.end.3:
  %merge14 = phi i32 [ 0, %while.end.1 ], [ %merge28, %while.end.5 ]
  %merge15 = phi i32 [ 1, %while.end.1 ], [ %merge32, %while.end.5 ]
  %merge16 = phi i32 [ 2, %while.end.1 ], [ %merge36, %while.end.5 ]
  %merge17 = phi i32 [ 3, %while.end.1 ], [ %merge40, %while.end.5 ]
  %v83 = add i32 %merge14, %merge15
  %v85 = add i32 %v83, %merge16
  %v87 = add i32 %v85, %merge17
  %v88 = call i32 @write(i32 %v87)
  %v90 = sub i32 %v3, 1
  %v91 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v90
  %v92 = load i32, ptr %v91
  %v93 = call i32 @write(i32 %v92)
  ret i32 0
partial.94:
  %v97 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge6
  %v98 = load i32, ptr %v97
  %v99 = add i32 %merge5, %v98
  %v100 = getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 %merge6
  %v101 = load i32, ptr %v100
  %v102 = add i32 %v99, %v101
  %v103 = getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 %merge6
  %v104 = load i32, ptr %v103
  %v107 = mul i32 %v104, %v98
  %v108 = add i32 %merge7, %v107
  %v111 = mul i32 %v101, %merge6
  %v112 = add i32 %merge8, %v111
  %v113 = getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 %merge6
  %v114 = load i32, ptr %v113
  %v115 = add i32 %merge9, %v114
  %v116 = add i32 %v115, %merge25
  %v118 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v139
  %v119 = load i32, ptr %v118
  %v120 = add i32 %v102, %v119
  %v121 = getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 %v139
  %v122 = load i32, ptr %v121
  %v123 = add i32 %v120, %v122
  %v124 = getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 %v139
  %v125 = load i32, ptr %v124
  %v128 = mul i32 %v125, %v119
  %v129 = add i32 %v108, %v128
  %v132 = mul i32 %v122, %v139
  %v133 = add i32 %v112, %v132
  %v134 = getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 %v139
  %v135 = load i32, ptr %v134
  %v136 = add i32 %v116, %v135
  %v137 = add i32 %v136, %merge25
  %v138 = add i32 %v139, 1
  br label %while.body.4
partial.95:
  %v141 = icmp slt i32 %merge6, %v3
  br i1 %v141, label %partial.96, label %while.end.5
partial.96:
  %v142 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge6
  %v143 = load i32, ptr %v142
  %v144 = add i32 %merge5, %v143
  %v145 = getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 %merge6
  %v146 = load i32, ptr %v145
  %v147 = add i32 %v144, %v146
  %v148 = getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 %merge6
  %v149 = load i32, ptr %v148
  %v152 = mul i32 %v149, %v143
  %v153 = add i32 %merge7, %v152
  %v156 = mul i32 %v146, %merge6
  %v157 = add i32 %merge8, %v156
  %v158 = getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 %merge6
  %v159 = load i32, ptr %v158
  %v160 = add i32 %merge9, %v159
  %v161 = add i32 %v160, %merge25
  br label %while.end.5

}
