entry:
  call i32 @read()
  call i32 @read()
  icmp slt i32 0, 4096
  getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 0
  getelementptr i32, ptr %v152, i32 4096
  getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 0
  br label %while.body.0
while.body.0:
  phi i32 [ 0, %entry ], [ %v14, %while.body.0 ]
  phi ptr [ %v152, %entry ], [ %v154, %while.body.0 ]
  phi ptr [ %v157, %entry ], [ %v159, %while.body.0 ]
  store i32 %merge0, ptr %v153
  store i32 %merge0, ptr %v158
  add i32 %merge0, 1
  icmp slt i32 %v14, 4096
  getelementptr i32, ptr %v153, i64 1
  icmp ne ptr %v154, %v155
  getelementptr i32, ptr %v158, i64 1
  br i1 %v156, label %while.body.0, label %while.end.1
while.end.1:
  icmp slt i32 0, %v1
  icmp slt i32 0, %v3
  br i1 %v21, label %while.body.2, label %while.end.3
while.body.2:
  phi i32 [ 0, %while.end.1 ], [ %v40, %while.end.5 ]
  phi i32 [ 0, %while.end.1 ], [ %merge18, %while.end.5 ]
  br i1 %v24, label %while.body.4, label %while.end.5
while.body.4:
  icmp sge i32 %v3, 8
  br i1 %v56, label %simd.init.47, label %simd.short.52
while.end.5:
  phi i32 [ %merge17, %while.body.2 ], [ %v81, %partial.48 ], [ %v88, %simd.tail.53 ], [ %v96, %simd.short.52 ], [ %v105, %simd.short.98 ], [ %v114, %simd.short.107 ], [ %v123, %simd.short.116 ], [ %v132, %simd.short.125 ], [ %v141, %simd.short.134 ], [ %v150, %simd.short.143 ]
  add i32 %merge15, 1
  icmp slt i32 %v40, %v1
  br i1 %v43, label %while.body.2, label %while.end.3
while.end.3:
  phi i32 [ 0, %while.end.1 ], [ %merge18, %while.end.5 ]
  call i32 @write(i32 %merge8)
  ret i32 0
simd.short.52:
  getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 0
  load i32, ptr %v91
  getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 0
  load i32, ptr %v93
  mul i32 %v92, %v94
  add i32 %merge17, %v95
  add i32 0, 1
  icmp slt i32 1, %v3
  br i1 %v99, label %simd.short.98, label %while.end.5
simd.short.98:
  getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 1
  load i32, ptr %v100
  getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 1
  load i32, ptr %v102
  mul i32 %v101, %v103
  add i32 %v96, %v104
  add i32 1, 1
  icmp slt i32 2, %v3
  br i1 %v108, label %simd.short.107, label %while.end.5
simd.short.107:
  getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 2
  load i32, ptr %v109
  getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 2
  load i32, ptr %v111
  mul i32 %v110, %v112
  add i32 %v105, %v113
  add i32 2, 1
  icmp slt i32 3, %v3
  br i1 %v117, label %simd.short.116, label %while.end.5
simd.short.116:
  getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 3
  load i32, ptr %v118
  getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 3
  load i32, ptr %v120
  mul i32 %v119, %v121
  add i32 %v114, %v122
  add i32 3, 1
  icmp slt i32 4, %v3
  br i1 %v126, label %simd.short.125, label %while.end.5
simd.short.125:
  getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 4
  load i32, ptr %v127
  getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 4
  load i32, ptr %v129
  mul i32 %v128, %v130
  add i32 %v123, %v131
  add i32 4, 1
  icmp slt i32 5, %v3
  br i1 %v135, label %simd.short.134, label %while.end.5
simd.short.134:
  getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 5
  load i32, ptr %v136
  getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 5
  load i32, ptr %v138
  mul i32 %v137, %v139
  add i32 %v132, %v140
  add i32 5, 1
  icmp slt i32 6, %v3
  br i1 %v144, label %simd.short.143, label %while.end.5
simd.short.143:
  getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 6
  load i32, ptr %v145
  getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 6
  load i32, ptr %v147
  mul i32 %v146, %v148
  add i32 %v141, %v149
  add i32 6, 1
  br label %while.end.5
simd.init.47:
  br label %partial.46
partial.46:
  phi i32 [ 0, %simd.init.47 ], [ %v55, %partial.46 ]
  phi <8 x i32> [ <i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0>, %simd.init.47 ], [ %v54, %partial.46 ]
  getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 %v51
  getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 %v51
  load <8 x i32>, ptr %v57, align 4
  load <8 x i32>, ptr %v58, align 4
  mul <8 x i32> %v59, %v60
  add <8 x i32> %v50, %v61
  add i32 %v51, 8
  sub i32 %v3, %v55
  icmp sge i32 %v62, 8
  br i1 %v63, label %partial.46, label %partial.48
partial.48:
  extractelement <8 x i32> %v54, i32 0
  add i32 %merge17, %v66
  extractelement <8 x i32> %v54, i32 1
  add i32 %v67, %v68
  extractelement <8 x i32> %v54, i32 2
  add i32 %v69, %v70
  extractelement <8 x i32> %v54, i32 3
  add i32 %v71, %v72
  extractelement <8 x i32> %v54, i32 4
  add i32 %v73, %v74
  extractelement <8 x i32> %v54, i32 5
  add i32 %v75, %v76
  extractelement <8 x i32> %v54, i32 6
  add i32 %v77, %v78
  extractelement <8 x i32> %v54, i32 7
  add i32 %v79, %v80
  icmp slt i32 %v55, %v3
  br i1 %v82, label %simd.tail.53, label %while.end.5
simd.tail.53:
  phi i32 [ %v81, %partial.48 ], [ %v88, %simd.tail.53 ]
  phi i32 [ %v55, %partial.48 ], [ %v89, %simd.tail.53 ]
  getelementptr [4096 x i32], ptr @spl.global.left, i32 0, i32 %v65
  load i32, ptr %v83
  getelementptr [4096 x i32], ptr @spl.global.right, i32 0, i32 %v65
  load i32, ptr %v85
  mul i32 %v84, %v86
  add i32 %v64, %v87
  add i32 %v65, 1
  icmp slt i32 %v89, %v3
  br i1 %v90, label %simd.tail.53, label %while.end.5
