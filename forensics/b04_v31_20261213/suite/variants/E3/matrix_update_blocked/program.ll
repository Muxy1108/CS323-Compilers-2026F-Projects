declare i32 @read()
declare i32 @write(i32)
declare i32 @__spl_pow(i32, i32)
declare ptr @llvm.stacksave.p0()
declare void @llvm.stackrestore.p0(ptr)

@spl.global.left = global [1024 x [1024 x i32]] zeroinitializer
@spl.global.right = global [1024 x [1024 x i32]] zeroinitializer
@spl.global.result = global [1024 x [1024 x i32]] zeroinitializer


define i32 @main0() {
entry:
  %v1 = call i32 @read()
  %v5 = icmp slt i32 0, %v1
  br i1 %v5, label %while.body.0, label %while.end.1
while.body.0:
  %merge21 = phi i32 [ 0, %entry ], [ %v24, %while.end.3 ]
  %v145 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.left, i32 0, i32 %merge21
  %v147 = mul i32 %merge21, 3
  br i1 %v5, label %while.body.2, label %while.end.3
while.body.2:
  %merge2 = phi i32 [ 0, %while.body.0 ], [ %v154, %partial.142 ]
  %v155 = add i32 %merge2, 1
  %v156 = icmp slt i32 %v155, %v1
  br i1 %v156, label %partial.142, label %partial.143
while.end.3:
  %v24 = add i32 %merge21, 1
  %v27 = icmp slt i32 %v24, %v1
  br i1 %v27, label %while.body.0, label %while.end.1
while.end.1:
  br i1 %v5, label %while.body.4, label %while.end.5
while.body.4:
  %merge22 = phi i32 [ 0, %while.end.1 ], [ %v49, %while.end.7 ]
  %v166 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.right, i32 0, i32 %merge22
  br i1 %v5, label %while.body.6, label %while.end.7
while.body.6:
  %merge9 = phi i32 [ 0, %while.body.4 ], [ %v175, %partial.163 ]
  %v176 = add i32 %merge9, 1
  %v177 = icmp slt i32 %v176, %v1
  br i1 %v177, label %partial.163, label %partial.164
while.end.7:
  %v49 = add i32 %merge22, 1
  %v52 = icmp slt i32 %v49, %v1
  br i1 %v52, label %while.body.4, label %while.end.5
while.end.5:
  br i1 %v5, label %while.body.8, label %while.end.9
while.body.8:
  %merge23 = phi i32 [ 0, %while.end.5 ], [ %v82, %while.end.11 ]
  br i1 %v5, label %while.body.10, label %while.end.11
while.body.10:
  %v115 = icmp sge i32 %v1, 16
  %v116 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.result, i32 0, i32 %merge23
  %v118 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.left, i32 0, i32 %merge23
  %v120 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.right, i32 0, i32 %merge23
  br i1 %v115, label %partial.110, label %simd.tail.112
while.end.11:
  %v82 = add i32 %merge23, 1
  %v85 = icmp slt i32 %v82, %v1
  br i1 %v85, label %while.body.8, label %while.end.9
while.end.9:
  %v86 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.result, i32 0, i32 0
  %v87 = getelementptr [1024 x i32], ptr %v86, i32 0, i32 0
  %v88 = load i32, ptr %v87
  %v89 = call i32 @write(i32 %v88)
  %v92 = sub i32 %v1, 1
  %v93 = getelementptr [1024 x i32], ptr %v86, i32 0, i32 %v92
  %v94 = load i32, ptr %v93
  %v95 = call i32 @write(i32 %v94)
  %v98 = getelementptr [1024 x [1024 x i32]], ptr @spl.global.result, i32 0, i32 %v92
  %v99 = getelementptr [1024 x i32], ptr %v98, i32 0, i32 0
  %v100 = load i32, ptr %v99
  %v101 = call i32 @write(i32 %v100)
  %v107 = getelementptr [1024 x i32], ptr %v98, i32 0, i32 %v92
  %v108 = load i32, ptr %v107
  %v109 = call i32 @write(i32 %v108)
  ret i32 0
partial.110:
  %v113 = phi i32 [ 0, %while.body.10 ], [ %v114, %partial.110 ]
  %v117 = getelementptr [1024 x i32], ptr %v116, i32 0, i32 %v113
  %v119 = getelementptr [1024 x i32], ptr %v118, i32 0, i32 %v113
  %v121 = getelementptr [1024 x i32], ptr %v120, i32 0, i32 %v113
  %v122 = load <8 x i32>, ptr %v119, align 4
  %v123 = load <8 x i32>, ptr %v121, align 4
  %v124 = mul <8 x i32> %v122, <i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3>
  %v125 = add <8 x i32> %v124, %v123
  store <8 x i32> %v125, ptr %v117, align 4
  %v114 = add i32 %v113, 8
  %v126 = sub i32 %v1, %v114
  %v127 = icmp sge i32 %v126, 8
  br i1 %v127, label %partial.110, label %simd.tail.111
simd.tail.111:
  %v128 = icmp slt i32 %v114, %v1
  br i1 %v128, label %simd.tail.112, label %while.end.11
simd.tail.112:
  %v129 = phi i32 [ 0, %while.body.10 ], [ %v114, %simd.tail.111 ], [ %v140, %simd.tail.112 ]
  %v131 = getelementptr [1024 x i32], ptr %v116, i32 0, i32 %v129
  %v133 = getelementptr [1024 x i32], ptr %v118, i32 0, i32 %v129
  %v134 = load i32, ptr %v133
  %v135 = mul i32 %v134, 3
  %v137 = getelementptr [1024 x i32], ptr %v120, i32 0, i32 %v129
  %v138 = load i32, ptr %v137
  %v139 = add i32 %v135, %v138
  store i32 %v139, ptr %v131
  %v140 = add i32 %v129, 1
  %v141 = icmp slt i32 %v140, %v1
  br i1 %v141, label %simd.tail.112, label %while.end.11
partial.142:
  %v146 = getelementptr [1024 x i32], ptr %v145, i32 0, i32 %merge2
  %v148 = add i32 %v147, %merge2
  store i32 %v148, ptr %v146
  %v151 = getelementptr [1024 x i32], ptr %v145, i32 0, i32 %v155
  %v153 = add i32 %v147, %v155
  store i32 %v153, ptr %v151
  %v154 = add i32 %v155, 1
  br label %while.body.2
partial.143:
  %v157 = icmp slt i32 %merge2, %v1
  br i1 %v157, label %partial.144, label %while.end.3
partial.144:
  %v159 = getelementptr [1024 x i32], ptr %v145, i32 0, i32 %merge2
  %v161 = add i32 %v147, %merge2
  store i32 %v161, ptr %v159
  br label %while.end.3
partial.163:
  %v167 = getelementptr [1024 x i32], ptr %v166, i32 0, i32 %merge9
  %v168 = mul i32 %merge9, 2
  %v169 = sub i32 %merge22, %v168
  store i32 %v169, ptr %v167
  %v172 = getelementptr [1024 x i32], ptr %v166, i32 0, i32 %v176
  %v173 = mul i32 %v176, 2
  %v174 = sub i32 %merge22, %v173
  store i32 %v174, ptr %v172
  %v175 = add i32 %v176, 1
  br label %while.body.6
partial.164:
  %v178 = icmp slt i32 %merge9, %v1
  br i1 %v178, label %partial.165, label %while.end.7
partial.165:
  %v180 = getelementptr [1024 x i32], ptr %v166, i32 0, i32 %merge9
  %v181 = mul i32 %merge9, 2
  %v182 = sub i32 %merge22, %v181
  store i32 %v182, ptr %v180
  br label %while.end.7

}
