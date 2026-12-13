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
  %v135 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 0
  %v138 = getelementptr i32, ptr %v135, i32 4096
  %v140 = getelementptr [4096 x i32], ptr @spl.global.b, i32 0, i32 0
  %v143 = getelementptr [4096 x i32], ptr @spl.global.c, i32 0, i32 0
  %v146 = getelementptr [4096 x i32], ptr @spl.global.d, i32 0, i32 0
  br label %while.body.0
while.body.0:
  %merge0 = phi i32 [ 0, %entry ], [ %v23, %while.body.0 ]
  %v136 = phi ptr [ %v135, %entry ], [ %v137, %while.body.0 ]
  %v141 = phi ptr [ %v140, %entry ], [ %v142, %while.body.0 ]
  %v144 = phi ptr [ %v143, %entry ], [ %v145, %while.body.0 ]
  %v147 = phi ptr [ %v146, %entry ], [ %v148, %while.body.0 ]
  store i32 %merge0, ptr %v136
  %v19 = sub i32 %v3, %merge0
  store i32 %v19, ptr %v141
  %v23 = add i32 %merge0, 1
  store i32 %v23, ptr %v144
  %v28 = add i32 %v3, %merge0
  store i32 %v28, ptr %v147
  %v137 = getelementptr i32, ptr %v136, i64 1
  %v139 = icmp ne ptr %v137, %v138
  %v142 = getelementptr i32, ptr %v141, i64 1
  %v145 = getelementptr i32, ptr %v144, i64 1
  %v148 = getelementptr i32, ptr %v147, i64 1
  br i1 %v139, label %while.body.0, label %while.end.1
while.end.1:
  %v35 = icmp slt i32 0, %v1
  %v38 = icmp slt i32 0, %v3
  br i1 %v35, label %while.body.2, label %while.end.3
while.body.2:
  %merge27 = phi i32 [ 0, %while.end.1 ], [ %v64, %while.end.7 ]
  %merge33 = phi i32 [ 0, %while.end.1 ], [ %merge32, %while.end.7 ]
  br i1 %v38, label %while.body.4, label %while.end.5
while.body.4:
  %merge5 = phi i32 [ 0, %while.body.2 ], [ %v128, %partial.120 ]
  %v129 = add i32 %merge5, 1
  %v130 = icmp slt i32 %v129, %v3
  br i1 %v130, label %partial.120, label %partial.121
while.end.5:
  br i1 %v38, label %while.body.6, label %while.end.7
while.body.6:
  %v89 = icmp sge i32 %v3, 8
  br i1 %v89, label %simd.init.82, label %partial.84
while.end.7:
  %merge32 = phi i32 [ %merge33, %while.end.5 ], [ %v112, %partial.83 ], [ %v117, %partial.84 ]
  %v64 = add i32 %merge27, 1
  %v67 = icmp slt i32 %v64, %v1
  br i1 %v67, label %while.body.2, label %while.end.3
while.end.3:
  %merge14 = phi i32 [ 0, %while.end.1 ], [ %merge32, %while.end.7 ]
  %v70 = add i32 %merge14, 1
  %v72 = add i32 %v70, 2
  %v74 = add i32 %v72, 3
  %v75 = call i32 @write(i32 %v74)
  %v77 = sub i32 %v3, 1
  %v78 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v77
  %v79 = load i32, ptr %v78
  %v80 = call i32 @write(i32 %v79)
  ret i32 0
simd.init.82:
  br label %partial.81
partial.81:
  %v86 = phi i32 [ 0, %simd.init.82 ], [ %v88, %partial.81 ]
  %v85 = phi <8 x i32> [ <i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0>, %simd.init.82 ], [ %v87, %partial.81 ]
  %v90 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v86
  %v91 = load <8 x i32>, ptr %v90, align 4
  %v92 = mul <8 x i32> %v91, <i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3, i32 3>
  %v87 = add <8 x i32> %v85, %v92
  %v88 = add i32 %v86, 8
  %v93 = sub i32 %v3, %v88
  %v94 = icmp sge i32 %v93, 8
  br i1 %v94, label %partial.81, label %partial.83
partial.83:
  %v97 = extractelement <8 x i32> %v87, i32 0
  %v98 = add i32 %merge33, %v97
  %v99 = extractelement <8 x i32> %v87, i32 1
  %v100 = add i32 %v98, %v99
  %v101 = extractelement <8 x i32> %v87, i32 2
  %v102 = add i32 %v100, %v101
  %v103 = extractelement <8 x i32> %v87, i32 3
  %v104 = add i32 %v102, %v103
  %v105 = extractelement <8 x i32> %v87, i32 4
  %v106 = add i32 %v104, %v105
  %v107 = extractelement <8 x i32> %v87, i32 5
  %v108 = add i32 %v106, %v107
  %v109 = extractelement <8 x i32> %v87, i32 6
  %v110 = add i32 %v108, %v109
  %v111 = extractelement <8 x i32> %v87, i32 7
  %v112 = add i32 %v110, %v111
  %v113 = icmp slt i32 %v88, %v3
  br i1 %v113, label %partial.84, label %while.end.7
partial.84:
  %v95 = phi i32 [ %merge33, %while.body.6 ], [ %v112, %partial.83 ], [ %v117, %partial.84 ]
  %v96 = phi i32 [ 0, %while.body.6 ], [ %v88, %partial.83 ], [ %v118, %partial.84 ]
  %v114 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v96
  %v115 = load i32, ptr %v114
  %v116 = mul i32 %v115, 3
  %v117 = add i32 %v95, %v116
  %v118 = add i32 %v96, 1
  %v119 = icmp slt i32 %v118, %v3
  br i1 %v119, label %partial.84, label %while.end.7
partial.120:
  %v123 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge5
  %v124 = add i32 %merge5, %merge27
  store i32 %v124, ptr %v123
  %v126 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %v129
  %v127 = add i32 %v129, %merge27
  store i32 %v127, ptr %v126
  %v128 = add i32 %v129, 1
  br label %while.body.4
partial.121:
  %v131 = icmp slt i32 %merge5, %v3
  br i1 %v131, label %partial.122, label %while.end.5
partial.122:
  %v132 = getelementptr [12300 x i32], ptr @spl.global.a, i32 0, i32 %merge5
  %v133 = add i32 %merge5, %merge27
  store i32 %v133, ptr %v132
  br label %while.end.5

}
