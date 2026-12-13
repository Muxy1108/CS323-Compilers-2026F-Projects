declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.matrix = global [2 x [4 x i32]] zeroinitializer


define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v3 = call i32 @read()
  %v8 = icmp slt i32 0, %v1
  br i1 %v8, label %while.body.0, label %while.end.1
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v128, %partial.88 ]
  %merge13 = phi i32 [ 0, %entry ], [ %v127, %partial.88 ]
  %v129 = add i32 %merge0, 1
  %v130 = icmp slt i32 %v129, %v1
  br i1 %v130, label %partial.88, label %partial.89
while.end.1:
  %merge8 = phi i32 [ 0, %entry ], [ %merge13, %partial.89 ], [ %v149, %partial.90 ]
  %v44 = call i32 @write(i32 %merge8)
  %v45 = getelementptr [2 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 0
  %v46 = getelementptr [4 x i32], ptr %v45, i32 0, i32 0
  %v47 = load i32, ptr %v46
  %v48 = call i32 @write(i32 %v47)
  %v49 = getelementptr [2 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 1
  %v50 = getelementptr [4 x i32], ptr %v49, i32 0, i32 3
  %v51 = load i32, ptr %v50
  %v52 = call i32 @write(i32 %v51)
  ret i32 0
partial.88:
  %v91 = lshr i32 %merge0, 31
  %v92 = add i32 %merge0, %v91
  %v93 = and i32 %v92, -2
  %v94 = sub i32 %merge0, %v93
  %v95 = getelementptr [2 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 %v94
  %v96 = getelementptr [4 x i32], ptr %v95, i32 0, i32 0
  %v97 = add i32 %v3, %merge0
  %v98 = add i32 %v97, 0
  store i32 %v98, ptr %v96
  %v99 = add i32 %merge13, %v98
  %v100 = getelementptr [4 x i32], ptr %v95, i32 0, i32 1
  %v101 = add i32 %v97, 1
  store i32 %v101, ptr %v100
  %v102 = add i32 %v99, %v101
  %v103 = getelementptr [4 x i32], ptr %v95, i32 0, i32 2
  %v104 = add i32 %v97, 2
  store i32 %v104, ptr %v103
  %v105 = add i32 %v102, %v104
  %v106 = getelementptr [4 x i32], ptr %v95, i32 0, i32 3
  %v107 = add i32 %v97, 3
  store i32 %v107, ptr %v106
  %v108 = add i32 %v105, %v107
  %v110 = lshr i32 %v129, 31
  %v111 = add i32 %v129, %v110
  %v112 = and i32 %v111, -2
  %v113 = sub i32 %v129, %v112
  %v114 = getelementptr [2 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 %v113
  %v115 = getelementptr [4 x i32], ptr %v114, i32 0, i32 0
  %v116 = add i32 %v3, %v129
  %v117 = add i32 %v116, 0
  store i32 %v117, ptr %v115
  %v118 = add i32 %v108, %v117
  %v119 = getelementptr [4 x i32], ptr %v114, i32 0, i32 1
  %v120 = add i32 %v116, 1
  store i32 %v120, ptr %v119
  %v121 = add i32 %v118, %v120
  %v122 = getelementptr [4 x i32], ptr %v114, i32 0, i32 2
  %v123 = add i32 %v116, 2
  store i32 %v123, ptr %v122
  %v124 = add i32 %v121, %v123
  %v125 = getelementptr [4 x i32], ptr %v114, i32 0, i32 3
  %v126 = add i32 %v116, 3
  store i32 %v126, ptr %v125
  %v127 = add i32 %v124, %v126
  %v128 = add i32 %v129, 1
  br label %while.body.0
partial.89:
  %v131 = icmp slt i32 %merge0, %v1
  br i1 %v131, label %partial.90, label %while.end.1
partial.90:
  %v132 = lshr i32 %merge0, 31
  %v133 = add i32 %merge0, %v132
  %v134 = and i32 %v133, -2
  %v135 = sub i32 %merge0, %v134
  %v136 = getelementptr [2 x [4 x i32]], ptr @spl.global.matrix, i32 0, i32 %v135
  %v137 = getelementptr [4 x i32], ptr %v136, i32 0, i32 0
  %v138 = add i32 %v3, %merge0
  %v139 = add i32 %v138, 0
  store i32 %v139, ptr %v137
  %v140 = add i32 %merge13, %v139
  %v141 = getelementptr [4 x i32], ptr %v136, i32 0, i32 1
  %v142 = add i32 %v138, 1
  store i32 %v142, ptr %v141
  %v143 = add i32 %v140, %v142
  %v144 = getelementptr [4 x i32], ptr %v136, i32 0, i32 2
  %v145 = add i32 %v138, 2
  store i32 %v145, ptr %v144
  %v146 = add i32 %v143, %v145
  %v147 = getelementptr [4 x i32], ptr %v136, i32 0, i32 3
  %v148 = add i32 %v138, 3
  store i32 %v148, ptr %v147
  %v149 = add i32 %v146, %v148
  br label %while.end.1

}
