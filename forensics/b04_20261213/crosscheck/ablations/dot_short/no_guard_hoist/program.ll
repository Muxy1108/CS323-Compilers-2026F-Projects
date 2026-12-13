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
  %v24 = icmp slt i32 0, %v3
  br i1 %v21, label %while.body.2, label %while.end.3
while.body.2:
  %merge15 = phi i32 [ 0, %while.end.1 ], [ %v40, %while.end.5 ]
  %merge17 = phi i32 [ 0, %while.end.1 ], [ %merge18, %while.end.5 ]
  br i1 %v24, label %while.body.4, label %while.end.5
while.body.4:
  %v56 = icmp sge i32 %v3, 8
  br i1 %v56, label %simd.init.47, label %simd.short.52
while.end.5:
  %merge18 = phi i32 [ %merge17, %while.body.2 ], [ %v81, %partial.48 ], [ %v88, %simd.tail.53 ], [ %v96, %simd.short.52 ], [ %v105, %simd.short.98 ], [ %v114, %simd.short.107 ], [ %v123, %simd.short.116 ], [ %v132, %simd.short.125 ], [ %v141, %simd.short.134 ], [ %v150, %simd.short.143 ]
  %v40 = add i32 %merge15, 1
  %v43 = icmp slt i32 %v40, %v1
  br i1 %v43, label %while.body.2, label %while.end.3
while.end.3:
  %merge8 = phi i32 [ 0, %while.end.1 ], [ %merge18, %while.end.5 ]
  %v45 = call i32 @write(i32 %merge8)
  ret i32 0
simd.short.52:
  %v92 = load i32, ptr %v152
  %v94 = load i32, ptr %v157
  %v95 = mul i32 %v92, %v94
  %v96 = add i32 %merge17, %v95
  %v99 = icmp slt i32 1, %v3
  br i1 %v99, label %simd.short.98, label %while.end.5
simd.short.98:
  %v100 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 1
  %v101 = load i32, ptr %v100
  %v102 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 1
  %v103 = load i32, ptr %v102
  %v104 = mul i32 %v101, %v103
  %v105 = add i32 %v96, %v104
  %v108 = icmp slt i32 2, %v3
  br i1 %v108, label %simd.short.107, label %while.end.5
simd.short.107:
  %v109 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 2
  %v110 = load i32, ptr %v109
  %v111 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 2
  %v112 = load i32, ptr %v111
  %v113 = mul i32 %v110, %v112
  %v114 = add i32 %v105, %v113
  %v117 = icmp slt i32 3, %v3
  br i1 %v117, label %simd.short.116, label %while.end.5
simd.short.116:
  %v118 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 3
  %v119 = load i32, ptr %v118
  %v120 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 3
  %v121 = load i32, ptr %v120
  %v122 = mul i32 %v119, %v121
  %v123 = add i32 %v114, %v122
  %v126 = icmp slt i32 4, %v3
  br i1 %v126, label %simd.short.125, label %while.end.5
simd.short.125:
  %v127 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 4
  %v128 = load i32, ptr %v127
  %v129 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 4
  %v130 = load i32, ptr %v129
  %v131 = mul i32 %v128, %v130
  %v132 = add i32 %v123, %v131
  %v135 = icmp slt i32 5, %v3
  br i1 %v135, label %simd.short.134, label %while.end.5
simd.short.134:
  %v136 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 5
  %v137 = load i32, ptr %v136
  %v138 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 5
  %v139 = load i32, ptr %v138
  %v140 = mul i32 %v137, %v139
  %v141 = add i32 %v132, %v140
  %v144 = icmp slt i32 6, %v3
  br i1 %v144, label %simd.short.143, label %while.end.5
simd.short.143:
  %v145 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 6
  %v146 = load i32, ptr %v145
  %v147 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 6
  %v148 = load i32, ptr %v147
  %v149 = mul i32 %v146, %v148
  %v150 = add i32 %v141, %v149
  br label %while.end.5
simd.init.47:
  br label %partial.46
partial.46:
  %v51 = phi i32 [ 0, %simd.init.47 ], [ %v55, %partial.46 ]
  %v50 = phi <8 x i32> [ <i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0>, %simd.init.47 ], [ %v54, %partial.46 ]
  %v57 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 %v51
  %v58 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 %v51
  %v59 = load <8 x i32>, ptr %v57, align 4
  %v60 = load <8 x i32>, ptr %v58, align 4
  %v61 = mul <8 x i32> %v59, %v60
  %v54 = add <8 x i32> %v50, %v61
  %v55 = add i32 %v51, 8
  %v62 = sub i32 %v3, %v55
  %v63 = icmp sge i32 %v62, 8
  br i1 %v63, label %partial.46, label %partial.48
partial.48:
  %v66 = extractelement <8 x i32> %v54, i32 0
  %v67 = add i32 %merge17, %v66
  %v68 = extractelement <8 x i32> %v54, i32 1
  %v69 = add i32 %v67, %v68
  %v70 = extractelement <8 x i32> %v54, i32 2
  %v71 = add i32 %v69, %v70
  %v72 = extractelement <8 x i32> %v54, i32 3
  %v73 = add i32 %v71, %v72
  %v74 = extractelement <8 x i32> %v54, i32 4
  %v75 = add i32 %v73, %v74
  %v76 = extractelement <8 x i32> %v54, i32 5
  %v77 = add i32 %v75, %v76
  %v78 = extractelement <8 x i32> %v54, i32 6
  %v79 = add i32 %v77, %v78
  %v80 = extractelement <8 x i32> %v54, i32 7
  %v81 = add i32 %v79, %v80
  %v82 = icmp slt i32 %v55, %v3
  br i1 %v82, label %simd.tail.53, label %while.end.5
simd.tail.53:
  %v64 = phi i32 [ %v81, %partial.48 ], [ %v88, %simd.tail.53 ]
  %v65 = phi i32 [ %v55, %partial.48 ], [ %v89, %simd.tail.53 ]
  %v83 = getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 %v65
  %v84 = load i32, ptr %v83
  %v85 = getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 %v65
  %v86 = load i32, ptr %v85
  %v87 = mul i32 %v84, %v86
  %v88 = add i32 %v64, %v87
  %v89 = add i32 %v65, 1
  %v90 = icmp slt i32 %v89, %v3
  br i1 %v90, label %simd.tail.53, label %while.end.5

}
